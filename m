Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533722;
	b=pgfVyFoIfbQWoCaXv1NvLaAHFu2DXecbaPuJl2N283OTxLm27pQWHrVrpQ0dLpqwpI8Q
	 rm5PJNG3XgK6jtlsQKhuYMzsbQMmfJPOY98CXZMFeRb7eJra8O7+E8jVHIiekNNVvdcFq
	 3XZIjW3z83+P/JUzpJ0nDf9J92r7XKCLdFR10YMr4eMcn8TTImoX3Sv+XkaB6GXw1soq+
	 JcgoQHsEVNbkg2L6GzLThh829M7dE0MAzE/Jw/q+iG9KclUKR6dbZS7n8Ubxp2fALOyTY
	 KKSJPAThBGZGwgE5fMaeZddApOHOXzswauB15VToUDVi5EbEiGiCJqkFx9Xd7l9BzRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533722;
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
	bh=6cczo/kOuKaWvCV9o1VJM/yxPDhb3NkMxkETd+frUNU=;
	b=fXD1YwqaJ88NKoyoIb2MjjOW98wne7HGF4tSzgt+LEQZ9jSfPYgTE27zsCSscvvaamgP
	 ArundqWEXdqdokVhsriYK5cFJLkkvu8icq/l0l8FJ7kvqKX2UD3+r79OH2RCbUfthxLj/
	 i+l7+gwBQIgHQQt/Qj6IkRGPREMLqhPXoqelLHpeVnUs7PP9PozRjY9F2QZ9x5BozcKmC
	 UHToXPWH9lXUDXzgaS1YtQDyaKw48jDNdpGUoScAfr0ZrgC8GIZyHXWSIduLAnKTZnJSE
	 lO5xUSq/CS8Imm3kJBhVdE6kKb7SzJomSLDUH6yW6Jot1/N+lW/etZftrrmjS0zBryQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DuXmz94t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.42
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010042.outbound.protection.outlook.com [52.101.229.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0800606A31D;
	Thu, 17 Dec 2026 18:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0800606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DuXmz94t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NU2zRxRLwQtNmwi23A0SqjlvmltykD9JZy4uoXGWvU6Upfe8Lxi9h/GNTlO8fEbTWB+8YnTeqbxn8/sqvSsEEJg5fsDGG/MMuqqxqQh4KtTHLQcO9QochcerP27tA4Jy92DyVonOZrsJ9derx7goCGEJ87OnHzLQEhNCh2j/UHAOf94yoVGFA2sJkshVPGO6U7swsjUdCkDs7E/REWSNIggTk+DRE9ylSz0MgbWyCarQMyd0lvdy+zfFfeiVLHLOdoEYFjfFaF0/ogtDMkrIIPqpzHliwo2bYnoxxa4YFdcH7M6jAklx5a7wHBKNqf2ihoiwfrINCK9fotHCB1VrOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6cczo/kOuKaWvCV9o1VJM/yxPDhb3NkMxkETd+frUNU=;
 b=opPIL1benqP6M12jRij7+4oEtivNtA2w4GNnd3CYvjgm8hSfKpU9LFnG/a7MOkfKRikps/zomVMDlofons/nJ1YT6RZJfqfmxdUwYMpS3tjU05jICFLSbkT86/aAvAO/GjZ6IL/dBSWV5g6U4AbNg2POvA0L6UIeM5Jzd0qJw5xtfL4LRpXial9AeHNhldfYnG/rFG1LssZLMMUCXBaVRYXXFirm73cTI/tpk9rRx6FnNiabLEF4s+3MAKFSQ/lxzpjihHLqvdzaLG4g12rzD8kRwAPv0Ix6ogREvC9TVDnF67dZQFM1ZFC1OUDcaxZxZfziJvcC83qJWaKPUzHBSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6cczo/kOuKaWvCV9o1VJM/yxPDhb3NkMxkETd+frUNU=;
 b=DuXmz94t8tUBdkcmDMjMreO4K3C6HPtfjcW0q94HIaAVCIZYCO+ZktTzRZGzI5HKqEcGdt9QlZM0AA1XGt4sZXZt0Tp6uxRjZf3Tt3cQJ00W0QclgfIZeOQOXlaqOw4tGTUDsKY4ThhBIDpoHw7vKGY5UuQt1d2HzABTl9w5I60=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY4PR01MB14651.jpnprd01.prod.outlook.com (2603:1096:405:23c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:55:18 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 18:55:18 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: geert renesas <geert+renesas@glider.be>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, "magnus.damm" <magnus.damm@gmail.com>,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: RE: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
Thread-Topic: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
Thread-Index: AQHdhNmWwThmR6zntEaJu2vqgnz5cLdhovOAgAADMFA=
Date: Thu, 17 Dec 2026 18:55:18 +0000
Message-ID:
 <TYYPR01MB6603A9FD4DE9B373035B9F4D865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
 <e1c10d98-2828-4fee-a48b-51984023c4b9@app.fastmail.com>
In-Reply-To: <e1c10d98-2828-4fee-a48b-51984023c4b9@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY4PR01MB14651:EE_
x-ms-office365-filtering-correlation-id: b6e56968-57eb-4574-aa35-08df5c6f4b40
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|261028144727099003|10067099003|261022105027099003|261009223027099003|261021135927099003|261026121527099003|261026140227099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info:
 kItqjuhMNaycWifMemmQXwDZ77iX63aA9VMOEKyewpB5cazuWeqMRdZxCUa2VR3LBDt0unAVqfF8/RIc/Y7eFzOYafVPnuen8sRBrk4Na3PmGTD+PO5SeIJeN2vnYyV1/deBcjpLKK/h/0flDOsuausHEiQUIxD4LW3Jg44HtkW8j5R9f40SSFVP//YwwMJLDDhk36RxA9A523bAelOAH8BQv0vxQzmVuX2LjbLqNnUf0F1b3KZvndB7SqN3CBZ/KLyNlTSKy0qlmtcKaVHiWBx2XNtYvzKc4nW+weE1neb7v3KCDMgOgsXHBh4IJJH5M8xD3MSh6Osc1NZNgNIih436scsnmm7NYyd4L9On0qu9XcvqhU6jQCZzAQcg+eAjNne/iaaSgjEpPUa4axc0S08WmVAYNssqC+uF9ShQGxkkUQ313HgtGcGVp+rblUa44bvSgXiBkq6yAPl62Nn8d1jpyXk/gHL+sV4ATysgFmL1sU/gAkFumMu+Eaw0K4KjU/1keWaIqKXsRg0bJQ5oN8ESzTGWmVGMv09dlBNlcMqKy52ks0/a017f966esfYGfynsyXiMHelti4zLRpmh2TVtV/lu4y+aQhCWNefT5IuMkoFrgo9Y2hFK0a1am1tGrgyGp4H4a0Lx6kPB1CJzAnMvZ4szUu2dtBCVt3L4YDQX6pvLoJws+c/fHh1GMgaOCuYRT4gxXcSaSDX/2IUuNvnlBIbgkeJC1novVcgkMFM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(261028144727099003)(10067099003)(261022105027099003)(261009223027099003)(261021135927099003)(261026121527099003)(261026140227099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?LOnB8JoxSvjFudDnOZE4LSAeJQXHhdMgnn621QCX3/mrZOyz+aRBk0bh3JbF?=
 =?us-ascii?Q?iqBT4Z8quW9QyDS1zUEJwDTjaz+Dz6qNMJN5lfyTv7B6eV+h4x8X9dPwdkQa?=
 =?us-ascii?Q?8EhaHE4ZXsl4FnipVS/jKG0ioa4Ws2+9kAgYp0JsZ5WcxaURIfPTn/ioegwz?=
 =?us-ascii?Q?IVVStEcbBVQ+nTwqMWciJbWvbWMAeDYfEiKsRjtKTHKTGgiV+Xvt66MGTMcf?=
 =?us-ascii?Q?tjsSKlKpCExUHNXCLiW3COgbJnEf53UxpHrc/42HDQFEiKJ0ySBDf3it3cHJ?=
 =?us-ascii?Q?SULdKSRQvXsnpTbomE6HNsNMkVSNeuj1/cPUF0h7Jn3gofee7CSrjeEpxAXV?=
 =?us-ascii?Q?M3rMoXEIf/eUCC4MgohnaJmusCjUrO4njelXQJvsrEJ+1mwH6QtGD3Mkmd3t?=
 =?us-ascii?Q?SY3f2vSyibCzVvUp4UoYOmJtu3iiCTfoJhwN6PBwwzZx42KpGfW+hmA+RVdG?=
 =?us-ascii?Q?A5WkGW/scdbVLcQfzFS+k6nfe3pBpVEUJZrnOUMEAWV80Uj9f5an6wGUNfFV?=
 =?us-ascii?Q?/bwnN2qme12x6ENK19978HNq2HnbBjilwgVc8O8GhhOkJcMZsaNycrBcMuEQ?=
 =?us-ascii?Q?mG8SeGKZY2QEK6O73tiD9N0/7g3F1AAbyN0EYnximJ6XUucAEVXM29N+RWw8?=
 =?us-ascii?Q?nyoibBYItktqkVvZ1IKaDobHdFdlJC1rjdqiMmfcjD6VIQkpDK7KZZsvkQds?=
 =?us-ascii?Q?+FeO945dRbLzUjaPiyvura7xknr9q8mS1e6eTOka6b9E74YWGSrPgTSV6Va8?=
 =?us-ascii?Q?He0XuamJ2V0QfkMspN22S1TCwsoZeqrFXzawc2LC4WOWfuoSO22ueeLrGQxi?=
 =?us-ascii?Q?gRUbrd6iCy7m4+5bdHrQ7TlxVog3ueQDhmIz+zl+jfn4vuWpQAysxZl2tz64?=
 =?us-ascii?Q?9m30ZNqlCPCJVRaerfFfZwkNXk9JCsX/xKgC3Ge6IXHyRHrGHIxORAshiGyw?=
 =?us-ascii?Q?suB9bofS1YLIXtMxIKbnKF1jAGNHxmqBUn4qVubEf5a5rQg3AOTE9YJBQh+r?=
 =?us-ascii?Q?yUtiUq+aCIMKrB7DOvzHH0FXiJhfe6JKeWURuIJJe0VqdEOgqH9Ygos8pW/O?=
 =?us-ascii?Q?VSPtaShUsXD4m8Ae6u8v7kJETEQUCzb/DzJMieFPiaVmYRc3oyIqDf6FbWQB?=
 =?us-ascii?Q?ZuQfBqo1cltvMOSwtWmyYZxpyP/uCl+Ow1z7hL2cphrjstJcziJdRsis5hPx?=
 =?us-ascii?Q?32TKTU9ieHxiVR5YzUKplzOyhMJjlvXsdZNug4+jUBzTMNc3wJXPo2oxYxVI?=
 =?us-ascii?Q?iDHg8ab5R7nXRN5wJD8ZEYXjcKtSeN6KCJmG/XxTzMiaI4CM3t7Od5y4qm6L?=
 =?us-ascii?Q?JpNQlV+dau4ZxqvkiyirUWn9J2zekpyqX54lC3HnMcOI5boahJgwVZnkoXG8?=
 =?us-ascii?Q?YV5ibdtA2N/qbxqmWQ4DTdyyXM/50X9aW7LGYAan8A6YluAW4XUiFLkQv8Xz?=
 =?us-ascii?Q?X0doSZS4bEfT/2wBNairNZzhzPwwNhoeyNnszZJKIK7o+/J3AOgMPVrDXygr?=
 =?us-ascii?Q?VEjr4+rCNeoGtvuToc4AyheE8sjDtxhvG16yiUuNmfJU1URmE+51OrBJNmaQ?=
 =?us-ascii?Q?VUq6mIbqZrYGjyDZ1GyKUX+OhROOAXUORXJTZ3k7c53Tv0uAF04cLJwLc0eF?=
 =?us-ascii?Q?Qo+UurHfLICmrJCzAUGf1K7S5NDqR7hJwpH3X/t7EPpFhilA1j0J3BOnPqjH?=
 =?us-ascii?Q?mmGIBbVJGpMCmimhqJcLPEBaPhF14hsLRcWw/BWIp99EReeC0VfVIxrpV9hp?=
 =?us-ascii?Q?Mo9RZ0phTA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b6e56968-57eb-4574-aa35-08df5c6f4b40
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 18:55:18.3335
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4hrKLqyA6K98F/cOCMF1x5C7PD5jHLajui9P7wQc5BuktF8s5OTwqs4stAuXm/OGslT8zvESiMqdae1DxPWorOmT/D0dxDKoRIeaxUZ6xWE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14651

Hi Geert,

Thanks for the feedback.

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 17 December 2026 18:42
> Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T=
2N support
>=20
> Hi Biju,
>=20
> On Sat, Dec 5, 2026, at 17:56, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > Document the serial communication interface (RSCI) found on the
> > Renesas RZ/T2N (R9A07G076) SoC.
>=20
> Thanks for your patch!
>=20
> > The RSCI IP on RZ/T2N is similar to that on RZ/T2H (R9A09G077), but
> > its serial clock (SCK) is not a fixed bus clock. It is fed by a CPG
> > mux that
>=20
> s/SCK/PCLKSCIn/

Will fix it.

>=20
> > selects between the PLL1/PLL4 dividers and an external clock input.
> > Since
>=20
> The RZ/T2H serial clock is also fed by a mux, but that mux lacks the exte=
rnal clock input
> (SCIEXTCLK), and only selects among PLL1/PLL4 dividers (4 dividers instea=
d of 3).  On both SoCs,
> the mux is part of the CPG, i.e. external to the SCI.
>=20
> > the clock topology and the resulting clock handling differ from
> > RZ/T2H, add a separate compatible instead of reusing the RZ/T2H one.
>=20
> Comparing the SCI chapters of RZ/T2N and RZ/T2H, I see no differences in =
the SCI block itself.
> Hence I think you should list renesas,r9a09g077-rsci as a fallback...

Ok will use fallback.

>=20
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> > index 85ebb3056066..4fc9a7b0a9e8 100644
> > --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > @@ -14,6 +14,7 @@ properties:
> >    compatible:
> >      oneOf:
> >        - enum:
> > +          - renesas,r9a07g076-rsci # RZ/T2N
>=20
> ... hence  this compatible value should be added to the RZ/N2H and RZ/T2H=
 block below...

Agreed.

>=20
> >            - renesas,r9a08g046-rsci # RZ/G3L
> >            - renesas,r9a09g047-rsci # RZ/G3E
> >            - renesas,r9a09g077-rsci # RZ/T2H
>=20
>=20
> > @@ -102,7 +103,9 @@ allOf:
> >        properties:
> >          compatible:
> >            contains:
> > -            const: renesas,r9a09g077-rsci
> > +            enum:
> > +              - renesas,r9a07g076-rsci
> > +              - renesas,r9a09g077-rsci
>=20
> ... and this part can be dropped.

Will send v2, fixing all those above.

Cheers,
Biju
