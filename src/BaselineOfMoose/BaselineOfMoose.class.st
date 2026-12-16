"
rce: 22987863
"
Class {
	#name : 'BaselineOfMoose',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfMoose',
	#package : 'BaselineOfMoose'
}

{ #category : 'baselines' }
BaselineOfMoose >> baseline: spec [

	<baseline>
	spec for: #common do: [
		spec postLoadDoIt: #installMooseConfigurations.
		
		self flag: #todo. "When possible, remove this dependency so that only MooseIDE brings Famix."
		spec baseline: 'Famix' with: [ spec repository: 'github://moosetechnology/Famix:development' ].

		self mooseIDE: spec.

		spec package: 'Moose-Configuration' with: [ spec requires: #('Famix' 'MooseIDE' ) ] ]
]

{ #category : 'actions' }
BaselineOfMoose >> installMooseConfigurations [

	Smalltalk at: #MooseConfiguration ifPresent: [ :mooseConfiguration | mooseConfiguration registerToIceberg ]
]

{ #category : 'dependencies' }
BaselineOfMoose >> mooseIDE: spec [

	spec baseline: 'MooseIDE' with: [ spec repository: 'github://moosetechnology/MooseIDE:development' ]
]
