import HintRelay
import Testing

@Test func trimsProjectKeys() {
    #expect(HintRelayProject(projectKey: " example \n")?.projectKey == "example")
}

@Test func rejectsBlankProjectKeys() {
    #expect(HintRelayProject(projectKey: " \n\t") == nil)
}
