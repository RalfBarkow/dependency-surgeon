Class {
	#name : #DmxDitaBndOverride,
	#superclass : #Object,
	#category : #'DMX-Tools'
}

{ #category : #'as yet unclassified' }
DmxDitaBndOverride class >> compatBndContents [
	"Return the contents of dmx-dita-0.2.1-compat.bnd as a single String."

	^ String
		streamContents: [ :s | 
			s
				nextPutAll: 'Bundle-SymbolicName: systems.dmx.dita';
				cr;
				nextPutAll: '# Only loosen SLF4J; keep everything else as-is';
				cr;
				cr;
				nextPutAll: 'Import-Package: \';
				cr;
				nextPutAll: '  org.slf4j;version="[1.7,3)", \';
				cr;
				nextPutAll: '  org.slf4j.event;version="[1.7,3)", \';
				cr;
				nextPutAll: '  *';
				cr ]
]

{ #category : #contents }
DmxDitaBndOverride class >> compatContents [
	"The exact contents of the bnd override file we want."

	^ String
		streamContents: [ :s | 
			s
				nextPutAll: 'Bundle-SymbolicName: systems.dmx.dita';
				cr;
				nextPutAll: '# DMX 5.3.5 compat wrapper for SLF4J';
				cr;
				cr;
				nextPutAll: 'Import-Package: \';
				cr;
				nextPutAll: '  org.slf4j;version="[1.7,3)", \';
				cr;
				nextPutAll: '  org.slf4j.event;version="[1.7,3)", \';
				cr;
				nextPutAll: '  *';
				cr ]
]

{ #category : #constants }
DmxDitaBndOverride class >> compatFileName [
	^ 'dmx-dita-0.2.1-compat.bnd'
]

{ #category : #'as yet unclassified' }
DmxDitaBndOverride class >> gtPreviewIn: aView [
	<gtView>
	^ aView text
		title: 'dmx-dita-0.2.1-compat.bnd';
		text: self compatBndContents
]

{ #category : #'bnd-tools' }
DmxDitaBndOverride class >> wrapDownloadedJar [
    "Optional convenience: run `bnd wrap` in the dmx-dita dir.
    Expects:
      - dmx-dita-0.2.1.jar present in that folder
      - `bnd` available on PATH."

    | dir compatFile jar out process |
    dir := DmxCodebaseLocator dmxDitaDir.
    compatFile := self writeCompatBnd.
    jar := dir / 'dmx-dita-0.2.1.jar'.
    out := dir / 'dmx-dita-0.2.1-dmx535.jar'.

    process := OSSubprocess new.
    process
        command: 'bnd';
        arguments: #(
            'wrap'
            '-p' 
            'dmx-dita-0.2.1-compat.bnd'
            '-o' 
            'dmx-dita-0.2.1-dmx535.jar'
            'dmx-dita-0.2.1.jar');
        workingDirectory: dir.
    process runAndWait.

    ^ out
]

{ #category : #filesystem }
DmxDitaBndOverride class >> writeCompatBnd [
	"Write the compat .bnd file into the real dmx-dita folder.
     Returns the FileReference to the written file."

	| dir file |
	dir := DmxCodebaseLocator dmxDitaDir.
	dir ensureCreateDirectory.

	file := dir / self compatFileName.
	file writeStreamDo: [ :stream | stream nextPutAll: self compatContents ].

	^ file
]

{ #category : #'as yet unclassified' }
DmxDitaBndOverride class >> writeCompatBndInWorkingDirectory [
	"Convenience: write into the current working directory."

	^ self writeCompatBndTo: FileSystem workingDirectory
]

{ #category : #'as yet unclassified' }
DmxDitaBndOverride class >> writeCompatBndTo: aDirectoryReference [
	"Write dmx-dita-0.2.1-compat.bnd into the given directory."

	| file |
	file := aDirectoryReference / 'dmx-dita-0.2.1-compat.bnd'.
	file writeStreamDo: [ :str | str nextPutAll: self compatBndContents ].

	^ file
]
