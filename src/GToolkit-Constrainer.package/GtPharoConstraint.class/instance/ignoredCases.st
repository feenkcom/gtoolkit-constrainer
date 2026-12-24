accessing
ignoredCases
	^ ((Pragma allNamed: #gtIgnoreConstraint:)
		select: [ :each | each arguments anyOne = self class name ]
		thenCollect: [ :each | each method -> 'gtIgnoreConstraint: pragma' ]) asArray