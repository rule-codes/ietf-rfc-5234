import ASCII
import Byte

extension IETF.RFC.`5234` {

    public enum CoreRules {}
}

extension IETF.RFC.`5234`.CoreRules {

    public static let alpha = IETF.RFC.`5234`.Rule(
        name: "ALPHA",
        element: .alternation([
            .terminal(.byteRange(ASCII.Code.A.byte, ASCII.Code.Z.byte)),
            .terminal(.byteRange(ASCII.Code.a.byte, ASCII.Code.z.byte)),
        ])
    )

    public static let digit = IETF.RFC.`5234`.Rule(
        name: "DIGIT",
        element: .terminal(.byteRange(ASCII.Code.`0`.byte, ASCII.Code.`9`.byte))
    )

    public static let hexdig = IETF.RFC.`5234`.Rule(
        name: "HEXDIG",
        element: .alternation([
            .terminal(.byteRange(ASCII.Code.`0`.byte, ASCII.Code.`9`.byte)),
            .terminal(.string("A")),
            .terminal(.string("B")),
            .terminal(.string("C")),
            .terminal(.string("D")),
            .terminal(.string("E")),
            .terminal(.string("F")),
        ])
    )

    public static let bit = IETF.RFC.`5234`.Rule(
        name: "BIT",
        element: .alternation([
            .terminal(.byte(ASCII.Code.`0`.byte)),
            .terminal(.byte(ASCII.Code.`1`.byte)),
        ])
    )
}

extension IETF.RFC.`5234`.CoreRules {

    public static let sp = IETF.RFC.`5234`.Rule(
        name: "SP",
        element: .terminal(.byte(ASCII.Code.sp.byte))
    )

    public static let htab = IETF.RFC.`5234`.Rule(
        name: "HTAB",
        element: .terminal(.byte(ASCII.Code.htab.byte))
    )

    public static let cr = IETF.RFC.`5234`.Rule(
        name: "CR",
        element: .terminal(.byte(ASCII.Code.cr.byte))
    )

    public static let lf = IETF.RFC.`5234`.Rule(
        name: "LF",
        element: .terminal(.byte(ASCII.Code.lf.byte))
    )

    public static let crlf = IETF.RFC.`5234`.Rule(
        name: "CRLF",
        element: .sequence([
            .terminal(.byte(ASCII.Code.cr.byte)),
            .terminal(.byte(ASCII.Code.lf.byte)),
        ])
    )

    public static let wsp = IETF.RFC.`5234`.Rule(
        name: "WSP",
        element: .alternation([
            .terminal(.byte(ASCII.Code.sp.byte)),
            .terminal(.byte(ASCII.Code.htab.byte)),
        ])
    )
}

extension IETF.RFC.`5234`.CoreRules {

    public static let dquote = IETF.RFC.`5234`.Rule(
        name: "DQUOTE",
        element: .terminal(.byte(ASCII.Code.quotationMark.byte))
    )
}

extension IETF.RFC.`5234`.CoreRules {

    public static let vchar = IETF.RFC.`5234`.Rule(
        name: "VCHAR",
        element: .terminal(.byteRange(ASCII.Code.exclamationPoint.byte, ASCII.Code.tilde.byte))
    )

    public static let char = IETF.RFC.`5234`.Rule(
        name: "CHAR",
        element: .terminal(.byteRange(ASCII.Code.soh.byte, ASCII.Code.del.byte))
    )

    public static let ctl = IETF.RFC.`5234`.Rule(
        name: "CTL",
        element: .alternation([
            .terminal(.byteRange(ASCII.Code.nul.byte, ASCII.Code.us.byte)),
            .terminal(.byte(ASCII.Code.del.byte)),
        ])
    )

    public static let octet = IETF.RFC.`5234`.Rule(
        name: "OCTET",
        element: .terminal(.byteRange(Byte(bitPattern: 0x00), Byte(bitPattern: 0xFF)))
    )
}

extension IETF.RFC.`5234`.CoreRules {

    public static let all: [String: IETF.RFC.`5234`.Rule] = [
        "ALPHA": alpha,
        "DIGIT": digit,
        "HEXDIG": hexdig,
        "BIT": bit,
        "SP": sp,
        "HTAB": htab,
        "CR": cr,
        "LF": lf,
        "CRLF": crlf,
        "WSP": wsp,
        "DQUOTE": dquote,
        "VCHAR": vchar,
        "CHAR": char,
        "CTL": ctl,
        "OCTET": octet,
    ]
}
