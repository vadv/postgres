\echo Use "ALTER EXTENSION mchar UPDATE TO '2.2.3'" to load this file. \quit

CREATE FUNCTION mchar_regexeq(mchar, text)
RETURNS bool
LANGUAGE SQL IMMUTABLE STRICT PARALLEL UNSAFE
RETURN mchar_regexeq($1, $2::mchar);

CREATE FUNCTION mchar_regexne(mchar, text)
RETURNS bool
LANGUAGE SQL IMMUTABLE STRICT PARALLEL UNSAFE
RETURN mchar_regexne($1, $2::mchar);

CREATE OPERATOR ~ (
	LEFTARG     = mchar,
	RIGHTARG    = text,
	PROCEDURE   = mchar_regexeq,
	RESTRICT    = regexeqsel,
	JOIN        = regexeqjoinsel,
	NEGATOR     = '!~'
);

CREATE OPERATOR !~ (
	LEFTARG     = mchar,
	RIGHTARG    = text,
	PROCEDURE   = mchar_regexne,
	RESTRICT    = regexnesel,
	JOIN        = regexnejoinsel,
	NEGATOR     = '~'
);

CREATE FUNCTION mvarchar_regexeq(mvarchar, text)
RETURNS bool
LANGUAGE SQL IMMUTABLE STRICT PARALLEL UNSAFE
RETURN mvarchar_regexeq($1, $2::mvarchar);

CREATE FUNCTION mvarchar_regexne(mvarchar, text)
RETURNS bool
LANGUAGE SQL IMMUTABLE STRICT PARALLEL UNSAFE
RETURN mvarchar_regexne($1, $2::mvarchar);

CREATE OPERATOR ~ (
	LEFTARG     = mvarchar,
	RIGHTARG    = text,
	PROCEDURE   = mvarchar_regexeq,
	RESTRICT    = regexeqsel,
	JOIN        = regexeqjoinsel,
	NEGATOR     = '!~'
);

CREATE OPERATOR !~ (
	LEFTARG     = mvarchar,
	RIGHTARG    = text,
	PROCEDURE   = mvarchar_regexne,
	RESTRICT    = regexnesel,
	JOIN        = regexnejoinsel,
	NEGATOR     = '~'
);
