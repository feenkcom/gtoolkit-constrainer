examples
constraintWithIgnoredMethods
	<gtExample>
	<return: #GtSampleConstraintWithIgnoredMethods>
	| aConstraint |
	aConstraint := GtSampleConstraintWithIgnoredMethods new.
	self
		assert: (aConstraint ignoredCases collect: [ :each | each key ]) asArray
		equals: {GtSampleConstraintWithIgnoredMethods >> #ignoredMethodA}.
	^ aConstraint