Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533595;
	b=dxTp7trkBT21wmETMEugQjBuXM/5wCP3sQIHM0NTyt2nKeyG/ghIg5Lr74BcPUA1JdgA
	 o7/39RjkxrXpVRdkbSBnscq1IlY2L6ibIKueAJaS2h8EQKA+FLmpIY6kyFQI8KLYq0ZN6
	 73A+wx8/HR11vyQbVoLFiWm8RIcpVGTimw1nF3fyl/8Ciy2Lzb+ibkTjjKIgfLlch7ifW
	 Fc1dIfMBnlantfLvkqCWcFGT+AYganoidrZy8pYEHoH4U5QKIgvknbZLJxczJO49uifS9
	 9j2xVvvUp7bLwRD7sn9GbxbVTvrH0XUJj28kRAmJ76oygDO+D0CDxzSikdIzI4JQ6mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533595;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cY+k9dv8nYmfmhANtn0tdBS+ECjsJg2eeJyaf4ZlFE0=;
	b=Z0OWgo9Zgtx/9oEW7R2LxvP2sCSWlTnUpAIRf8CH9w4V2ObHfBjqA2nrJ3IUio+i1pby
	 YmVTjLGrXIpjNbqe/995KdQyltElMTHIXKhiUoLyoKn1zWJi4t/J/APo+np1iVxdv4EmT
	 o7QzlJbFH0H6Tk8wJalYUzSv9v47LuRPO5uCdGYR75naWPhvR4WeZ9QPp7DfV1naBQDCE
	 C0469caOzGoNjJJq9U5MeZinynU1/0nRpT6zkHmGwLIpfOwHWzsDBonczy3oLjR2tk8Qb
	 4n+eAyz6k3jdAMON7FeRRCYAt30t0OS4CeCQBISbFQOhbI3PNOu4MBLOimoXbJgZiaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="Bj/E+ch6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010022.outbound.protection.outlook.com [52.101.229.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43EB606BBBA;
	Thu, 17 Dec 2026 18:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43EB606BBBA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Bj/E+ch6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TBLqLiKQwZ8ToYW9ADI7ZLKKA5/gHwocYwgm8l5TldScRWfT+VgvXeg1XcCMCoKC+Gku6AVM24fLdZkSDWfY1V/QNRPVSxhLCaroS1NCXcv6BKZ/gzNbBpbzd55C9OHOs7Fxa4l1GYp15Jeh6b5Y/3d2PVUQXXjlMwQ0TAsj7zI6xDyErdawMhCT/L3HlCXZ9QmakCfXjyXhD4rOYNHulrlUKTMMJX4U9Nn56z05CxSKlgGkbz+07P0MJ0wWFUrtw9gBOdmb3mLa2ABRpYiJwr+gDpHRoxxgFdFerZ2CxDo29Nw25VZTK3SABVzM6oNrdhfGb9/bvNxNL3yj7FyCMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cY+k9dv8nYmfmhANtn0tdBS+ECjsJg2eeJyaf4ZlFE0=;
 b=b5Dk/dspJXN8W3HC/gB5s3RMmqoNXTiqpPfDgVLjilod4WyeV73KSho7cUIn56e1qvtjXhMYuIs29fifn51BDZog1m0GzCc6qBT8a3IcgaLWEe7Kq0yazpw+Xi0jbyPx59aztwaFDET1ugTNsVvnuHiGFdjlCSVPU73b938n/4OnL+gKMf/G2gYr+lP3HCmUzB2XXfnf9d3oFIySZKNdxA8dtXxTsvtHv9qUycm82sx1+nDum1UqOqjM5xfaAI7F6saXP9fXLwT8jUlSS5SAebjw+0HIL5l6wIdK0DeSPSX8IBvDw5axPoKdoVk2tIyN4gHDF0OV8ZlllaU4UjAoig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cY+k9dv8nYmfmhANtn0tdBS+ECjsJg2eeJyaf4ZlFE0=;
 b=Bj/E+ch6rPAxY2f8zRW6Jhi4OBef3fQlNEkfmUop1kAjfc8/0m8g3uFEO7SBpknFePX533lUvRZSNrwRG34sZtbdVu259rGmFmtdrHTfTZpuU9uK1Bpe4nPKILhyk6vbX6BCa3ATiVXGYay5ZP/6jUUmeN5SWt0Jk8GNeqyAjrQ=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS3PR01MB8651.jpnprd01.prod.outlook.com (2603:1096:604:19b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:53:12 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 18:53:12 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: geert renesas <geert+renesas@glider.be>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: "linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Rob Herring
	<robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, wsa+renesas
	<wsa+renesas@sang-engineering.com>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
Subject: RE: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
Thread-Topic: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
Thread-Index: AQHdhNmWwThmR6zntEaJu2vqgnz5cLdOxO+ogBKIyICAAFd+oA==
Date: Thu, 17 Dec 2026 18:53:12 +0000
Message-ID:
 <TYYPR01MB6603DB092AC8942C2192E2D8865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
 <sashiko-outbox-251754@kernel.org>
 <CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=ttLaaM2+gPD2d-jw@mail.gmail.com>
 <7d82402e-1b29-4155-9bc8-22334b3a3b7b@app.fastmail.com>
In-Reply-To: <7d82402e-1b29-4155-9bc8-22334b3a3b7b@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS3PR01MB8651:EE_
x-ms-office365-filtering-correlation-id: 4c3422ac-7ee5-44a6-c9e3-08df5c6f0010
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|4143699003|11063799006|261009223027099003|3023799007|38070700021|18002099003|22082099003|261021121427099003|261022105027099003|261022113327099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 Z3Jq3fPyvyMazj/O++j+7Bm24op2E010C02LkKq0d+kbkOTQB/tHDdrcN0v8xm8yrujK36+7cAjw5EHEJgOE+6S1za7NBooPWG90md8tUn7nexgobAnUy9LcwlIb4UdVvc2FoDFWUAT+zkHd2lcZoJ/3iQf3F3Fy7JY76Big8g8S+cyBBzjEyaMboUkTgKYYm/R6Y+lb50yWa3GQJSDfDYEKWaqkGTOC0emE+b7c3+Vh/YoxqCdF0mfDlFYq1pjFlzo3QMWgryxf77JBfLBo0TCNdscPDMapKKguUlQFj4iwll5XYJTHHEIKBgFZUa48HdX6EHve5uv/TasBHTmxtFGFlCz7EjTyOnAPr76krqgW2yaqjCTo4bnRBWzX8rdmlOWkNbjimnrNavlEQXbEgvx4kSoDkF2Seq5B9JeJ6JvWVrq/sSrumS1bGUM7RPMi+WmEbEw+k0lZIQ70wuw1hr7aSDrr35GzY2iFVV3JcOXRjNymGkAiU0kecm4QjghGqpv3uyYlkRxEh++YuLsbVqWhXFezBxO9kdJtrCtoVAt+KBK5LDad+zG6q6ssh5UGkh3XwH2fdH88IYQGGIXaPGJwQ9x/kgd+0kdumT7vHrXZfTx32tudW4szdjSHGJ4DGhxoJjfEAkWN0xy/UqQCRsMpXCZ996S1YXHGSPYT9WmyxbQcxNldloTa2jumrAmmkh4XMhXc0ME5vRtZL26BDj1w5zeXYzuNl7U348P54qA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261022113327099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MnVteFZldVNLbWJGRTcvVGppZjY4WGR1OFdGV01CVmcrdXB2ZGtvVkVyeWZK?=
 =?utf-8?B?OG9DR29NTUFHeGx3SDllRnBjaDRtdHZTeHVlekdqeTFHQXhEa2hka1V2QzRp?=
 =?utf-8?B?aTBOOWNOVXVaVTMwMGgxK0d3MCsyT296c3h0Q0FEY2ZDYUVoNkszbzZGWCty?=
 =?utf-8?B?eXltQWpyeXkwbUZCYnJrTlpmT1NnbytEOTdTeUsvRklPUnpwb1luOVU4UGpE?=
 =?utf-8?B?S3ZSVVpvNW9vVnRhOEtzYVpOVWV6TFBIWlBlMTRnanhydFYvWVJaSXNSV1RN?=
 =?utf-8?B?ZUN2cXNyRjE0bUVsTWcyWUt2S0NMeEIrNnY2bmQ3N2g1VG5NcDgzc3I3c0sx?=
 =?utf-8?B?bXRMOEhaWjkwazlCNHM1eFdxRXcrQy84b1ZGL2x3ekswK0Nzc0dNY29NUmhH?=
 =?utf-8?B?U2dBdWM4MC9tdk5nek1WK0ErLzdsN3lnVUk1bEgzNXQ3SW1pbDZDeFY3VVEr?=
 =?utf-8?B?Tkd5SURqTy9HbTJHVllPd3Y4aGFHS2s0V0RMcmQvam1SWGZsMWZSNEZGeFFo?=
 =?utf-8?B?L3VialNJVWh5V210SGhNdmVIZEJGSGFDNFhNWk55dnlYNjZ3amJST3B5a2Y4?=
 =?utf-8?B?UjRuMlNnQmkrMTFxNlhPV2NOTWRiTysvd3NmWDFST0tGcGtZSmx5S3haam5i?=
 =?utf-8?B?ZlFMZnBlc2xnaTZ5RTh4MTR6WGM1M1dkRnNFcjRyc2ExZVRTYmtodXVVcWNT?=
 =?utf-8?B?OGRDdjRHeHRvSUxHQWtsSFhUMHA3QUh6eHUyUjdMbU16SmExMlI0N00xSGt2?=
 =?utf-8?B?YTNMbERSOGdLK3JwbmpIT3V2MmlRMGtFTlJFdTFLTUswUlpVSnlmeUY4b3Jo?=
 =?utf-8?B?ajk3TW9ybHdheU5KNUZuOFVLcXVuVXVOUVc5MFJ5NXlGcjcwVXB4QjRuVW1p?=
 =?utf-8?B?d1RZdXc1cGFHU1JjQ0FIOGhTdjFkNzB6SlJuV3MzbXVCQnFHL0FZTVBvbjZt?=
 =?utf-8?B?U01FdmJ3WUR1bGpPZjNLYTluT203ZXd1MTdWdC9NN3I2eG9lek9EN25hazQy?=
 =?utf-8?B?VUd2b0JBVTluaWNtWlgrb2lmK0duandnUUR3M2JTSnFLelRRUTJwTkNmZjMv?=
 =?utf-8?B?QUhBdUkwcjdWVUdibEFQczZhNVR5eGpGcU91Nk16eE53SlZzNHd1MFpnZlky?=
 =?utf-8?B?NkVSMHFsUDFMTm81c0t1bnRPaVp2Q1JnSUVaTFhzTXVDZEFEMEg2c3E3OVMr?=
 =?utf-8?B?L2JLREdtRFppR1JqOGs1QTFOTVI5QU54b1lmMW5kdVZRVitGWEs2UkdFYlUw?=
 =?utf-8?B?cUh3ZE1jdmo3azFTbTRhcmJnL3NDVDhQRTNCQnNQV2NLTC9SeEpSc0ZtMy9x?=
 =?utf-8?B?eGVTU050bXl5VE9OVk9FVnlhK2VtME1rTW0wQXBsbnhIOEtoNk4xSmI0YUc4?=
 =?utf-8?B?N1EreWN2SHJPd3l3aFlOL2YrdUppeC9hQXdLb0F6SGl1MG9raTk2V2VQUWd5?=
 =?utf-8?B?eUprbXNJcGZSdktHbWJ2K2IzTlVDWHF6MzJ1RklKTmtLMXRXemVxcUhac2Zr?=
 =?utf-8?B?SEd2V2tQWWpzZlNWMXUwZnI0d1FuUTN4Z3hqNlV4cXcyVnlabzNXcm9nclpZ?=
 =?utf-8?B?ZFh5NWlNWTVFbjBiTkdJYVd3akZ5a29VOUNNYi90R3k1WmM0K2FhcnVrWlla?=
 =?utf-8?B?SjJQM1JLTzg0UHhza0Zqam84S0JxV3Vsa053bGxwWWtSUjBNMmJSSE9HZGJi?=
 =?utf-8?B?UWI5UFpRd1I5eTZJclp1NnNhU0hsRDBKMTNyN25vVlJTZnMxa0VPT1NMVWRT?=
 =?utf-8?B?ZW56Z1JxdWZ1eXhGVGVzY3RUM1ZDcnNkYUhsdjF1VkFHK2FBeDBSM3hkTUVV?=
 =?utf-8?B?L2NON3I3MkRYK21MOTdCdE9FZ1FRdWMxaWEvQnpmUFVBMGVSa29SQWdaNkFX?=
 =?utf-8?B?dTRjbFU3QnV6OXpmb2Z6MGRmcURNSGc4YllXa3Y5U3p2emE2bHI5TTBtaUJV?=
 =?utf-8?B?RFg4SW1oSDYzeWIzVFBxUHh3S2c5OEliMUwxOEd0TkJJdHVkZmtyZDAyWksv?=
 =?utf-8?B?cTVkSDU1d1lHay9SYzRWUGQ2UkNwQUdrajE0T2pSZE82M3pjdzJmbUs1NE04?=
 =?utf-8?B?NngwdkZ5YjFKL3QxVFhXdUNXdkpsQVJBeHdYRy8rbDkvdXRHRmJDVkJmK2NE?=
 =?utf-8?B?c0dNc0llVElUc21uU2NKUzFTenFWeDdLNnpvU0ZDN09NMC9MQlQ1M0JzV1pZ?=
 =?utf-8?B?aHJDeFVFN2xFaGxPakhmT0N1NEdUUFNzOFlJc1N6Z0VhSTlyTkF5Lzh1T3ZZ?=
 =?utf-8?B?cENoOUorbVJKS1phcnlWVzFyOFN1ZktiR1dqS1MxdnhrWDBsNHlsR1d6RlpB?=
 =?utf-8?B?enVtclJhcW9obS9OOUdzVkEzbnVzTmlUWXlxVmRzci9RdVJHL3JXdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c3422ac-7ee5-44a6-c9e3-08df5c6f0010
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 18:53:12.1609
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Xm3Irna/C741NbnCuZPCMwDoUFCv5isrAPmyc4DeF56vyA/shWy5BH5LaCfl1VTj8HE1m9AKYrsyxAJLwTuNz5M72hkJ1+UhZGudZc4Vrvw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8651

SGkgR2VlcnQsDQoNClRoYW5rcyBmb3IgdGhlIGZlZWRiYWNrLg0KDQo+IC0tLS0tT3JpZ2luYWwg
TWVzc2FnZS0tLS0tDQo+IEZyb206IEdlZXJ0IFV5dHRlcmhvZXZlbiA8Z2VlcnQrcmVuZXNhc0Bn
bGlkZXIuYmU+DQo+IFNlbnQ6IDE3IERlY2VtYmVyIDIwMjYgMTM6MzcNCj4gU3ViamVjdDogUmU6
IFtQQVRDSCAxLzJdIGR0LWJpbmRpbmdzOiBzZXJpYWw6IHJlbmVzYXMscnNjaTogRG9jdW1lbnQg
UlovVDJOIHN1cHBvcnQNCj4gDQo+IEhpIEJpanUsDQo+IA0KPiBPbiBTYXQsIERlYyA1LCAyMDI2
LCBhdCAxOTozNCwgQmlqdSBEYXMgd3JvdGU6DQo+ID4gT24gU2F0LCBEZWMgNSwgMjAyNiBhdCA1
OjEw4oCvUE0gPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+IHdyb3RlOg0KPiA+PiBUaGFuayB5b3Ug
Zm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlh
bA0KPiA+PiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gPj4gLSBbTWVkaXVtXSBkdC1iaW5kaW5nczog
c2VyaWFsOiBSWi9UMk4gY29tcGF0aWJsZSByYXRpb25hbGUgY29udHJhZGljdHMNCj4gPj4gICBS
Wi9UMkggc2NoZW1hDQo+ID4+IC0tDQo+ID4+DQo+ID4+IGNvbW1pdCA2NzI2Njg4Y2ZmMDFiNzU5
YjYzYTA3ZGM2NjcxZWViNjkzZmI0MzNmDQo+ID4+IEF1dGhvcjogQmlqdSBEYXMgPGJpanUuZGFz
Lmp6QGJwLnJlbmVzYXMuY29tPg0KPiA+Pg0KPiA+PiBkdC1iaW5kaW5nczogc2VyaWFsOiByZW5l
c2FzLHJzY2k6IERvY3VtZW50IFJaL1QyTiBzdXBwb3J0DQo+ID4+DQo+ID4+IFRoaXMgY29tbWl0
IGFkZHMgdGhlIHJlbmVzYXMscjlhMDdnMDc2LXJzY2kgY29tcGF0aWJsZSBzdHJpbmcgZm9yIHRo
ZQ0KPiA+PiBSZW5lc2FzIFJaL1QyTiBTb0MgdG8gdGhlIFJTQ0kgc2VyaWFsIGJpbmRpbmcgYW5k
IGFwcGxpZXMgdGhlDQo+ID4+IGV4aXN0aW5nIFJaL1QySCBwcm9wZXJ0eSBjb25zdHJhaW50cyB0
byBpdC4NCj4gPj4NCj4gPj4gPiBkaWZmIC0tZ2l0DQo+ID4+ID4gYS9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3Mvc2VyaWFsL3JlbmVzYXMscnNjaS55YW1sDQo+ID4+ID4gYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc2VyaWFsL3JlbmVzYXMscnNjaS55YW1sDQo+
ID4+ID4gaW5kZXggODVlYmIzMDU2MDY2Zi4uNGZjOWE3YjBhOWU4OSAxMDA2NDQNCj4gPj4gPiAt
LS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc2VyaWFsL3JlbmVzYXMscnNj
aS55YW1sDQo+ID4+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Nl
cmlhbC9yZW5lc2FzLHJzY2kueWFtbA0KPiA+PiA+IEBAIC0xNCw2ICsxNCw3IEBAIHByb3BlcnRp
ZXM6DQo+ID4+ID4gICAgY29tcGF0aWJsZToNCj4gPj4gPiAgICAgIG9uZU9mOg0KPiA+PiA+ICAg
ICAgICAtIGVudW06DQo+ID4+ID4gKyAgICAgICAgICAtIHJlbmVzYXMscjlhMDdnMDc2LXJzY2kg
IyBSWi9UMk4NCj4gPj4gPiAgICAgICAgICAgIC0gcmVuZXNhcyxyOWEwOGcwNDYtcnNjaSAjIFJa
L0czTA0KPiA+PiA+ICAgICAgICAgICAgLSByZW5lc2FzLHI5YTA5ZzA0Ny1yc2NpICMgUlovRzNF
DQo+ID4+ID4gICAgICAgICAgICAtIHJlbmVzYXMscjlhMDlnMDc3LXJzY2kgIyBSWi9UMkggQEAg
LTEwMiw3ICsxMDMsOSBAQA0KPiA+PiA+IGFsbE9mOg0KPiA+PiA+ICAgICAgICBwcm9wZXJ0aWVz
Og0KPiA+PiA+ICAgICAgICAgIGNvbXBhdGlibGU6DQo+ID4+ID4gICAgICAgICAgICBjb250YWlu
czoNCj4gPj4gPiAtICAgICAgICAgICAgY29uc3Q6IHJlbmVzYXMscjlhMDlnMDc3LXJzY2kNCj4g
Pj4gPiArICAgICAgICAgICAgZW51bToNCj4gPj4gPiArICAgICAgICAgICAgICAtIHJlbmVzYXMs
cjlhMDdnMDc2LXJzY2kNCj4gPj4gPiArICAgICAgICAgICAgICAtIHJlbmVzYXMscjlhMDlnMDc3
LXJzY2kNCj4gPj4gPiAgICAgIHRoZW46DQo+ID4+ID4gICAgICAgIHByb3BlcnRpZXM6DQo+ID4+
ID4gICAgICAgICAgaW50ZXJydXB0czoNCj4gPj4NCj4gPj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+
ID4+IFNob3VsZCByZW5lc2FzLHI5YTA3ZzA3Ni1yc2NpIGRlY2xhcmUgcmVuZXNhcyxyOWEwOWcw
NzctcnNjaSBhcyBhDQo+ID4+IGZhbGxiYWNrIGNvbXBhdGlibGUgbGlrZSByZW5lc2FzLHI5YTA5
ZzA4Ny1yc2NpIChSWi9OMkgpLCBvciBhcmUNCj4gPj4gUlovVDJOJ3MgY2xvY2sgZGlmZmVyZW5j
ZXMgbWlzc2luZyBmcm9tIHRoZSBzY2hlbWE/DQo+ID4+DQo+ID4+IFRoZSBjb21taXQgbWVzc2Fn
ZSBqdXN0aWZpZXMgYSBzdGFuZGFsb25lIGNvbXBhdGlibGUgYnkgY2xhaW1pbmcgU0NLDQo+ID4+
IG9uDQo+IA0KPiBJIGJlbGlldmUgU0NLIHNob3VsZCBiZSBQQ0xLU0NJbj8NCg0KWWVzLCBpdCBp
cyBQQ0xLU0NJbi4NCg0KPiANCj4gPj4gUlovVDJOIGlzIGZlZCBieSBhIENQRyBtdXggcmF0aGVy
IHRoYW4gYSBmaXhlZCBidXMgY2xvY2sgYXMgb24gUlovVDJILg0KPiA+PiBJbiBmYWN0LCBSWi9U
MkggYWxyZWFkeSBkZWZpbmVzIG9wZXJhdGlvbiwgYnVzLCBhbmQgb3B0aW9uYWwgZXh0ZXJuYWwN
Cj4gPj4gc2NrLA0KPiANCj4gLi4uIHRvIGF2b2lkIGNvbmZ1c2lvbiB3aXRoIHRoZSBleHRlcm5h
bCBjbG9jayBpbnB1dCBTQ0tuPw0KPiANCj4gPj4gd2l0aCByOWEwOWcwNzctY3BnLmMgZHJpdmlu
ZyBzY2kwZmNrIGZyb20gQ0xLX1NDSTBBU1lOQyBhbmQgYnVzIGZyb20gUENMS00uDQo+ID4+DQo+
ID4+IE1lYW53aGlsZSwgdGhpcyBhbGxPZiBibG9jayBhcHBsaWVzIHRoZSBleGFjdCBzYW1lIGlu
dGVycnVwdHMsDQo+ID4+IGNsb2NrcywgY2xvY2stbmFtZXMsIGFuZCByZXNldHMgY29uc3RyYWlu
dHMgdG8gUlovVDJOIGFzIHRvIFJaL1QySC4NCj4gPj4gVGhlIGZvbGxvdy11cCBjb21taXQgInNl
cmlhbDogc2gtc2NpOiBBZGQgc3VwcG9ydCBmb3IgUlovVDJOIFJTQ0kiDQo+ID4+IGFsc28gYmlu
ZHMgcmVuZXNhcyxyOWEwN2cwNzYtcnNjaSBkaXJlY3RseSB0byBvZl9yc2NpX3J6dDJoX2RhdGEg
d2l0aCBubyBjbG9jayBjaGFuZ2VzLg0KPiA+Pg0KPiA+PiBCZWNhdXNlIERldmljZXRyZWUgYmlu
ZGluZ3MgZGVmaW5lIGEgcGVybWFuZW50IEFCSSwgb21pdHRpbmcgYQ0KPiA+PiBmYWxsYmFjayBi
cmVha3MgY29tcGF0aWJpbGl0eSB3aXRoIGV4aXN0aW5nIFJaL1QySCBkcml2ZXJzIGlmIG9ubHkN
Cj4gPj4gdGhlIHVwc3RyZWFtIENQRyBtdXggZGlmZmVycy4gIElmIFJaL1QyTiBpbnN0ZWFkIGhh
cyBkaXN0aW5jdCBSU0NJDQo+ID4+IGNsb2NrIGlucHV0cyBvciBJUCBkaWZmZXJlbmNlcywgdGhl
IHNjaGVtYSBzaG91bGQgY29uc3RyYWluIHRoZW0gYW5kIHRoZSBjaGFuZ2Vsb2cgZXhwbGFpbg0K
PiB3aHkuDQo+ID4NCj4gPiBSWi9UMkggaGFyZHdhcmUgbWFudWFsIGRvZXMgbm90IG1lbnRpb24g
YWJvdXQgRXh0ZXJuYWwgY2xrIGNvbm5lY3RlZCB0byBDUEcuDQo+ID4NCj4gPiBGcm9tIHRoZSBj
bGsgZnJlcXVlbmN5IGRyaXZlciBuZWVkcyB0byBkaXN0aW5ndWlzaCBFeHRlcm5hbCBzZXJpYWwg
Y2xrDQo+ID4gZm9yIFJaL1QyTiBhbmQgcHJvZ3JhbSB0aGUgIHNlcmlhbCByZWdpc3Rlci4gQ3Vy
cmVudGx5IHRoZSBkcml2ZXIgZG9lcw0KPiA+IG5vdCBzdXBwb3J0IGV4dGVybmFsIGNsb2NrIGFz
IHdlIGRvbid0IGhhdmUgYSBib2FyZCB3aXRoIGV4dGVybmFsDQo+ID4gc2VyaWFsIGNsayB0byB2
YWxpZGF0ZSB0aGUgIGZlYXR1cmUuDQo+IA0KPiBTQ0swIGlzIGF2YWlsYWJsZSBvbiBQMDlfMiwg
YW5kIFNDSzEgYmVjb21lcyBhdmFpbGFibGUgb24gUDA0XzQgaWYgeW91IGRpc2FibGUgZU1NQyBh
bmQgTkFORA0KPiBmaXJzdCAoU1c3LTcgYW5kIFNXNy04KSwgc28geW91IGNhbiBmZWVkIGFuIGV4
dGVybmFsIGNsb2NrIHRvIHRoZXNlIGNsb2NrIGlucHV0cz8NCg0KT2suIE5vdGVkLg0KDQpDaGVl
cnMsDQpCaWp1DQo=
