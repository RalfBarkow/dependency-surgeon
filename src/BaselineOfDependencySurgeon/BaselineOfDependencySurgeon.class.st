Class {
	#name : #BaselineOfDependencySurgeon,
	#superclass : #BaselineOf,
	#category : #BaselineOfDependencySurgeon
}

{ #category : #baseline }
BaselineOfDependencySurgeon >> baseline: spec [
	<baseline>
		^ spec for: #common do: [
			spec package: 'DependencySurgeon'
		]
]
