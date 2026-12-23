examples
failureMessageListsIssues
	<gtExample>
	<return: #String>
	| message |
	message := GtConstrainerHudsonReporter new
			failureMessageFor: GtSampleConstraintWithIssues new
			issues: #('first issue' 'second issue').
	self
		assert: message
		equals: 'first issue' , (String with: Character lf) , 'second issue'.
	^ message