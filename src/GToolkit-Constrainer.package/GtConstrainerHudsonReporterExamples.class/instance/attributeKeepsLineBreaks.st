examples
attributeKeepsLineBreaks
	<gtExample>
	<return: #String>
	| attribute |
	attribute := GtConstrainerHudsonReporter new
			encodeAttribute: 'a "b"' , (String with: Character lf) , 'c'.
	self assert: attribute equals: 'a &quot;b&quot;&#10;c'.
	^ attribute