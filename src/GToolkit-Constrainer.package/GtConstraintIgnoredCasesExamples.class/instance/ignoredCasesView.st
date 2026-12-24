examples
ignoredCasesView
	<gtExample>
	| aView |
	aView := self constraintWithIgnoredMethods gtIgnoredCasesFor: GtPhlowView empty.
	self assert: aView title equals: 'Ignored'.
	^ aView