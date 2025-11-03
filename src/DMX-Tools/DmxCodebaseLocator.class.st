Class {
	#name : #DmxCodebaseLocator,
	#superclass : #Object,
	#category : #'DMX-Tools'
}

{ #category : #accessing }
DmxCodebaseLocator class >> dmxDitaDir [
	"Return the FileReference for modules-external/dmx-dita under the
     detected dmx-platform root."

	^ self dmxPlatformRoot / 'modules-external' / 'dmx-dita'
]

{ #category : #locating }
DmxCodebaseLocator class >> dmxPlatformRoot [
    | override start candidate |
    override := self dmxPlatformRootOverride.
    override ifNotNil: [ ^ override ].

    start := self workspaceRoot.
    candidate := start / 'dmx-platform'.
    (candidate exists and: [ candidate isDirectory ])
        ifTrue: [ ^ candidate ].

    ^ (start allChildren
        detect: [ :each |
            each isDirectory and: [ each basename = 'dmx-platform' ] ]
        ifNone: [
            self error: 'Could not find a dmx-platform directory below ' , start fullName ])
]

{ #category : #locating }
DmxCodebaseLocator class >> dmxPlatformRootOverride [
	^ Smalltalk globals
		at: #DmxCodebaseLocatorDmxPlatformRootOverride
		ifAbsent: [ nil ]
]

{ #category : #locating }
DmxCodebaseLocator class >> dmxPlatformRootOverride: aFileReference [
    "Manually set the dmx-platform root for this image."
    Smalltalk globals
        at: #DmxCodebaseLocatorDmxPlatformRootOverride
        put: aFileReference asFileReference
]

{ #category : #locating }
DmxCodebaseLocator class >> workspaceGitRepository [
    ^ IceRepository registry
        detect: [ :repo |
            (repo name = 'workspace')
                or: [ repo location basename = 'workspace' ] ]
        ifNone: [
            self error: 'No git repository named/based in workspace is registered in Iceberg.']
]

{ #category : #locating }
DmxCodebaseLocator class >> workspaceRoot [
    ^ self workspaceGitRepository location asFileReference
]
