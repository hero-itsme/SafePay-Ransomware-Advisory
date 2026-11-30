/*
    SafePay ransomware - ransom note detection
    Source: ransomware.live (https://www.ransomware.live/yara/safepay/safepay.yar)
    Included in ON2IT CTI Advisory ON2IT-CTI-2026-1129-SA001
*/

rule SafePay_Ransomnote
{
    meta:
        author = "ransomware.live"
        family = "ransomware.safepay"
        description = "Detects SafePay ransomware ransom note"
        date = "2026-05-04"
        severity = 7
        score = 70
        reference = "ON2IT-CTI-2026-1129-SA001"

    strings:
        $s1 = "SafePay" ascii nocase
        $s2 = "SAFEPAY" ascii
        $s3 = "safepay.onion" ascii nocase

    condition:
        any of them
}
