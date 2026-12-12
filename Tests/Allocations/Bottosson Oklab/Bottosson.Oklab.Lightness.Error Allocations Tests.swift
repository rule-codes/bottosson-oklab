#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bottosson
    import Bottosson_Oklab
    import Testing

    extension Allocations {
        static let lightnessError: Bottosson.Oklab.Lightness.Error = {
            do throws(Bottosson.Oklab.Lightness.Error) {
                _ = try Bottosson.Oklab.Lightness(2)
                preconditionFailure()
            } catch {
                return error
            }
        }()

        @Test
        func `Bottosson.Oklab.Lightness.Error.description makes at most one allocation`() {
            Self.record("Bottosson.Oklab.Lightness.Error.description", expected: 1) {
                Benchmark.consume(Self.lightnessError.description)
            }
        }
    }
#endif
