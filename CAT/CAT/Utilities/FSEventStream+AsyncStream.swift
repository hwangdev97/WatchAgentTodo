import CoreServices
import Foundation

nonisolated func fileEventStream(
    paths: [String],
    latency: CFTimeInterval = 0.3
) -> AsyncStream<Set<String>> {
    AsyncStream { continuation in
        let info = Unmanaged.passRetained(ContinuationBox(continuation))

        var context = FSEventStreamContext(
            version: 0,
            info: info.toOpaque(),
            retain: nil,
            release: nil,
            copyDescription: nil
        )

        let callback: FSEventStreamCallback = {
            _, info, numEvents, eventPaths, _, _ in
            guard let info else { return }
            let box = Unmanaged<ContinuationBox>.fromOpaque(info)
                .takeUnretainedValue()

            let paths = Unmanaged<CFArray>.fromOpaque(eventPaths)
                .takeUnretainedValue() as! [String]

            let changedPaths = Set(paths.prefix(numEvents))
            box.continuation.yield(changedPaths)
        }

        guard
            let stream = FSEventStreamCreate(
                nil,
                callback,
                &context,
                paths as CFArray,
                UInt64(kFSEventStreamEventIdSinceNow),
                latency,
                UInt32(
                    kFSEventStreamCreateFlagFileEvents
                        | kFSEventStreamCreateFlagUseCFTypes
                        | kFSEventStreamCreateFlagNoDefer)
            )
        else {
            info.release()
            continuation.finish()
            return
        }

        let queue = DispatchQueue(
            label: "com.cat.fsevents", qos: .utility)
        FSEventStreamSetDispatchQueue(stream, queue)
        FSEventStreamStart(stream)

        continuation.onTermination = { @Sendable _ in
            FSEventStreamStop(stream)
            FSEventStreamInvalidate(stream)
            FSEventStreamRelease(stream)
            info.release()
        }
    }
}

private final class ContinuationBox: @unchecked Sendable {
    let continuation: AsyncStream<Set<String>>.Continuation

    init(_ continuation: AsyncStream<Set<String>>.Continuation) {
        self.continuation = continuation
    }
}
