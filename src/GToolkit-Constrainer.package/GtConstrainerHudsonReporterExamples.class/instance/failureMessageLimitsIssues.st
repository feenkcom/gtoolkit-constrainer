examples
failureMessageLimitsIssues
	<gtExample>
	<return: #String>
	| reporter message |
	reporter := GtConstrainerHudsonReporter new.
	message := reporter
			failureMessageFor: GtSampleConstraintWithIssues new
			issues: (1 to: reporter maxIssuesInFailureMessage + 3) asArray.
	self assert: message lines size equals: reporter maxIssuesInFailureMessage + 1.
	self assert: message lines last equals: '... and 3 more'.
	^ message