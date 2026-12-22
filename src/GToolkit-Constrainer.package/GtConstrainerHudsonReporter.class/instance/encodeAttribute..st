printing
encodeAttribute: aString
	"XML parsers turn literal line breaks in attribute values into spaces"

	^ (self encode: aString)
		copyReplaceAll: (String with: Character lf)
		with: '&#10;'