Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715957;
	b=GmyjAAHouZcWWiVRoh2W8KVpBo3lBrPRKrovDh0pSd0cOGnyKbq9In0Q/6tQTPzK2OSZ
	 8mtwQHIrR2lGGJyk23Yj2vAQPjnTMTRFLM104+qoaVyC/bYUfrrUYPWmZ79HWflLH/X05
	 C1UDLahvdxAuJqnwMKqt1ajpOOjqkgZQi0S6nlGaZ5tZIM0GWyZuyAhE/pP++kEfxhh8q
	 qhPCfez5N8r+8/hsfeTsdcoXA4HLv+0jr/wMJv2ObXYGiS295PY6IvmkrO/aSBOoz1nEZ
	 Ri1mpodPmgwrp+uFLY+I7NLsyZifkh9yiiC47zuUw4qHonu/GlJftOMf7yUpjvEz4IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715957;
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
	bh=tCRqyaJR+/dr611v8bn5vGG56P7erYBpsQ1gZetPHI4=;
	b=JJZtyTUEaJEDLU29P784Y5CwXdoM/5gWqvmQqDMP4fXtDSDCwaoIgKitE4QBcAjU5BqR
	 FxxZm0hcGYy9Fv1MXhxzRrVRZVFpUJQ+O6XPmBDKvkje5jlwiw71SPfHYTUSrWmdFVGqo
	 qnF+HYTtkIuTFV6WJ1ihyW5UMlf5FLpvNb4slkGi9Qhk4mXbrKhYv+5ktpJPbI3WaWJKZ
	 q9OKYa5B+3yuJP9dBuTEJggCDp0edTQuntikDo7vTsejJRkCZWIlzGDxMsuwZjD5tN9Ze
	 1ijJu77hpmKsuL5RsDta3M1FBpAabtVrSGuh6OC+pLJg5Od0Tm5KdbaWDXhiEu2EUnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QbyXlaEt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.3
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011003.outbound.protection.outlook.com [52.101.125.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CF6606A32D;
	Tue,  8 Dec 2026 07:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QbyXlaEt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tFTFEReo6pmoHvaDeg/VuIJVJDnNBID6KkQy0aaZbQaxNAhO43uP0Mo/Ip95L/Aki48PzfXHcYivQof6biCbjnrirk43vUgX6AuOWtdD0vZrxuXPVukGNdh6XB5Ui5hz79WUqETEDIeOvCan2vozaMRjLKgcNo8qbt08kK+L2iywu76Lbvq9EeDL9BlspvpLE3Mi1lS09QVfZ4euxY8xuDTXJyn7RbA/Z2/ieZn8jFY70X6H+ZHCSFNve7XL/l0lWmXoMtxJ5i/UNWd3to/blx4lS4Ke2avZjxcAaXxzFCz6zwyKzEzMXYd+Ov1W/EhX6NsoujX7f28fsnsRkBUifg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tCRqyaJR+/dr611v8bn5vGG56P7erYBpsQ1gZetPHI4=;
 b=lg++Nml2y49McWebgqoGII7iQv4fFYBnFDbyg9ALdbxjW9WK9HmNfhgNE7C20OztWyo39uINPpvidf3Af1cxb5XkfV3CQFr0fVnoTAZxh/6iMFUvkwASMcHcO8UdH3m4pBUSEfDk9Ay2bgEgU0SBIev70L3UFeYzbIACPRQXfJIEZleMGH+MMKjd5yfiae+uOMymokzDHeqw2CSTPAIxakjennvWiYIj5Zd1BWVkts9aJXMtZPR2c7+Ff2312MRzYyZdjfnP0Yjl34cVkvOYjVhTjus/IdY7Pj8SHZZCTVuGXEEttHsBYWhpAW54ZQ4+whVMdd5ediU8DcU72b6yLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tCRqyaJR+/dr611v8bn5vGG56P7erYBpsQ1gZetPHI4=;
 b=QbyXlaEt2T3Q0VD7tNkueeNzOGNXlm5OSNtTTOKgP7O6qFDGgtpjbSqiR4gzM29t5fhOm8EOdSIqsQtRuMK2lKNaCZGy/PZ3n3kmw2J9Is/XVodNKSKmM+44Y3OBUcQbCyuaY1jJ8LBQZGTHU1bTW/lIOBKqGoicADjuIGvdEOs=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB14271.jpnprd01.prod.outlook.com (2603:1096:604:35f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 07:45:53 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 07:45:50 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Conor Dooley <conor@kernel.org>, "biju.das.au" <biju.das.au@gmail.com>
CC: Geert Uytterhoeven <geert+renesas@glider.be>, "magnus.damm"
	<magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Stephen Boyd
	<sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	<jbrunet+clk@baylibre.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-clk@vger.kernel.org"
	<linux-clk@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-serial@vger.kernel.org"
	<linux-serial@vger.kernel.org>
Subject: RE: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N
 support
Thread-Topic: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
Thread-Index: AQHdhnlCrSUr0yryfEeO/ZLUdDK7DrdR7lsAgADUQ7A=
Date: Tue, 8 Dec 2026 07:45:50 +0000
Message-ID:
 <TYYPR01MB66039DD64517E220E80CDC7586562@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
 <20261207-grip-gown-f1465dfaf883@spud>
In-Reply-To: <20261207-grip-gown-f1465dfaf883@spud>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB14271:EE_
x-ms-office365-filtering-correlation-id: 4226ddda-4c00-45a3-0e50-08df54ff47c6
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 fQ+b9S943KDlRpXqqWyf5/1PehicZXxtHTjb2vXBx8OPkkyuciibQBWHWfCuU43dkxsL/2P6Y69hTG1vj4sVoI4oZYwat4LTz8z8Xg8eTKToQ5FMGXRSe/chX2O1Zrmw2k58AnDi3XoN+Vn8bLMz3XChkgoiiyrYAjz1L+lOfo/77C05Tun4X1D+woLbua8xn+TcLYcMVWvQfTSJLPsfk7ZbfWs3BBZYslCyltnh3sB7LQhdIQpsiKreQnAMmFG0CjdIB3DNxA1vHHoLgcAEXw4/pOihwP1D05fI45JdHajGpHQ14CgxBVUfZkLaeStxAL+oPzVBXPLDn7ImRxU2GrXw/x+aIv3pCSruRjQguVmc57IYFOYLHlG2wHwV/WCgRaHd7NdtkyS5IrbxxVbS09hqJH+Pxs6zHOo+hbbwriThwppifw6IjFMbi+jIr3LjC2RILJNYwh+ExZCz2l22ckzZYN6++ZHKrEKH0Og1kzyrnl21Gtw0ViB/VObQwc9rmBDoaGOFpOu1Wo1krue0Kc5c75NmIJPtnIebraa3zSAtmMc6Z/QrzmXjuxPxXw2Vwtwcfh9cgPHo+GVPnHf24qYWcfw61OVwOp4oor1a2RNEchVogMvii0xJUSH1KWyJYFGjeP+YCFU9hYklL/IeXL4PrME22ACvYb6f4XdF+Ky2q2MDUBTuhNLeLwtlYBBUXY3TYjCVHtqDA6X4frbrJTDo32Tq3e2PCbPWUxBHMjc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?VEO+EOHnK/VNXDgo89tkCtBdNIWREWWFweGZf1Mam/us30o8zhEvB5oTdEiM?=
 =?us-ascii?Q?Rd0y9CVHM7FJpV8v3ModgETX6jCn2lopQ603h3YyY57XCxxrmjWtrTHVQih6?=
 =?us-ascii?Q?JFPmxHQzdYzb8CEFzAsbh5UNvu64oHuuTZURvK9Xmiiwa3TiNt9+sQawmmTM?=
 =?us-ascii?Q?AQOAUyqIC7JnLnhaKIZJt7h06LwiJSXZvRo7bGOZw/qsYyKCcu0SPK4AHu+7?=
 =?us-ascii?Q?I1ttmOjNNqu1vAynJ9sTcKuz1ZAsbBVTzV0O9pODfTivIR2xQMPRk+OEQK8F?=
 =?us-ascii?Q?TPAiepaa9lixhAck612RnytpITchEuy1uc1mlbwbvfjVKuW8hGVAcOJgAoJr?=
 =?us-ascii?Q?coIFktKvWLqzxtpvBcEcuXJgyQvSsCrKcgMb4yKwZvcqFxbT5LTUgi8nfLUS?=
 =?us-ascii?Q?vy6EI8LqkMaT3XUfyAgDXLf3R9nx84BFx3NS+ceTbtRE8wUidqhFR3CzU3Fh?=
 =?us-ascii?Q?Wl9iQct0JBIx+FZdNYvD90+YEUdN9ak38ktqWyC0hC2MrY9uOQA7M+V1767T?=
 =?us-ascii?Q?iEZ7YhpDdJ/D+gSXtVXfEDOjNt2NgnQ8mJ+z8tryVAv+NOFz4Cyktv7xC+Lv?=
 =?us-ascii?Q?dxx1OWGluyfUW6Tosy0dC7WmhF9dti745GWomc0DI1pvUZCoYIlOd0ZXbB+R?=
 =?us-ascii?Q?RzSyauHbPadqgc3MRgYt6I8Sv5CyekDHqYU/0J7AvYXIge8dJ7AB+HsugXwP?=
 =?us-ascii?Q?nmwp8VsI/YfMcv2sbPmwOYTj52CAyNk/GJCvn+jzvdXDYRf7FSlLOup1yg5h?=
 =?us-ascii?Q?T0zaCekr/KfYHQOQPZzHNXJRthP6+HLuixNRHEngPctL9Tb3FLTO7cAq8Jfg?=
 =?us-ascii?Q?ihnab+NHxd91sKb7xB/DTs3xKEa3aigIlFuvU6+9uNrEvQeY5/NXzxyq2qO0?=
 =?us-ascii?Q?u8LJT0hHZ9odBqsy6umxPwUs1/2jEOMQtXJm1XxcQO30G9p114XtArnZfrbt?=
 =?us-ascii?Q?WiU0C5TLCKnQwSBCWME42pnW2nB6dBTm8OWhUkZle5PxZ1Ey4saEE27a8Kr6?=
 =?us-ascii?Q?ceUpLVv3JRa+wlP8qLfvAUpWTGmMVJNNb2ZzSNzZytAFE043sR0YMOHtCdr6?=
 =?us-ascii?Q?euIOCSQif0x4BdLRbpJPdqSsFkCi9+V5uMx38xR/Ppdif6vFgdglv1m4mzOc?=
 =?us-ascii?Q?42n8I8IRpR/tu2Ry5jjFjZxbo15CDqe2Eirj/vGM095/TG8svUyUPRKrXPhx?=
 =?us-ascii?Q?1fOeqCAE2OCiWjLoQ4TjF2jEMt+PzUga2reiNS/NPGwrcEs6Po/eACMjq+GW?=
 =?us-ascii?Q?y+I7S8qGiWf4igXgMsbTQuuzrP/WHcs/27/GxI/utk+jxF4qQIgYvVqVDVBg?=
 =?us-ascii?Q?ZYwKua/tUOuzNybHpftkmrmsBF5eBiwYKOkjTcf7q3yNwyoM2pgzWss5zlHt?=
 =?us-ascii?Q?ToYl0tqCagvErqVOtszE5wdA5xgHYU6iZWm/3HMJbWN9JBkiXieM7PLZbzvK?=
 =?us-ascii?Q?l4zG24b09lLSBHW3uqxXpR0DixBoWb0Yb7fqHOUb4CVlkykS0mvOLC69jBTI?=
 =?us-ascii?Q?qxhlBZ8kuptrJ0FnsUuUS89Pio48vz0TUlnV3Bbf+4Auo3HyHM0iZqlFbW3Y?=
 =?us-ascii?Q?Zu7mcker6qpV0QkrrG84Hn66WD51grANkZfK5oAaJR3KXeNTM37vkAY5zC+T?=
 =?us-ascii?Q?xO8kDrLrZFyrdfHtrL0juvStRKf//sOYRdhEE0oEHBkqy+J+HH4Wde5qKayk?=
 =?us-ascii?Q?BJkMXRw4kPz4VZMtexS+4E5nSBjAMpDyn/PgDuXRz4k1qmPdSHISWUEK+46I?=
 =?us-ascii?Q?rwbDL/sZIA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 4226ddda-4c00-45a3-0e50-08df54ff47c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:45:50.7010
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ts8qznL+uBzt9SZ0Q5wF5xJqIubg2Y+/NC2h0keZ6ay5G5Umi4U3p7fRYvwiHRed6DoDKOeAP9RccD59loJnDGVC1ikifKTGCmw68hRUf8w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB14271

Hi Conor,

Thanks for the feedback.

> -----Original Message-----
> From: Conor Dooley <conor@kernel.org>
> Sent: 07 December 2026 19:04
> Subject: Re: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document R=
Z/T2N support
>=20
> On Mon, Dec 07, 2026 at 06:31:58PM +0000, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
> > binding.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> > ---
> >  .../bindings/clock/renesas,cpg-mssr.yaml           | 30 ++++++++++++++=
+++++++-
> >  .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24
> > +++++++++++++++++
> >  2 files changed, 53 insertions(+), 1 deletion(-)
> >
> > diff --git
> > a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > index 655154534c0f..1db1d1c70229 100644
> > --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > @@ -52,6 +52,7 @@ properties:
> >        - renesas,r8a779f0-cpg-mssr # R-Car S4-8
> >        - renesas,r8a779g0-cpg-mssr # R-Car V4H
> >        - renesas,r8a779h0-cpg-mssr # R-Car V4M
> > +      - renesas,r9a07g076-cpg-mssr # RZ/T2N
> >        - renesas,r9a09g077-cpg-mssr # RZ/T2H
> >        - renesas,r9a09g087-cpg-mssr # RZ/N2H
> >
> > @@ -75,6 +76,7 @@ properties:
> >          - extal     # All
> >          - extalr    # Most R-Car Gen3 and RZ/G2
> >          - usb_extal # Most R-Car Gen2 and RZ/G1
> > +        - sciextclk # RZ/T2N
> >
> >    '#clock-cells':
> >      description: |
> > @@ -108,6 +110,21 @@ required:
> >    - '#power-domain-cells'
> >
> >  allOf:
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: renesas,r9a07g076-cpg-mssr
> > +    then:
> > +      properties:
> > +        reg:
> > +          minItems: 2
> > +        clocks:
> > +          minItems: 2
> > +        clock-names:
> > +          items:
> > +            - const: extal
> > +            - const: sciextclk
> >    - if:
> >        properties:
> >          compatible:
> > @@ -119,10 +136,21 @@ allOf:
> >        properties:
> >          reg:
> >            minItems: 2
> > +        clocks:
> > +          maxItems: 1
>=20
> I think you should call this one out in the commit message at the very le=
ast. Otherwise,
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

OK, will add the below in commit message:

Unlike RZ/T2H and RZ/N2H, which take a single external clock               =
                                                                           =
                       (extal), RZ/T2N has two clock inputs: extal and scie=
xtclk. Add the                                                             =
                                                      =20
sciextclk clock name and a new conditional block requiring two             =
                                                                           =
                               =20
registers, two clocks and the extal/sciextclk clock-names for              =
                                                                           =
                               =20
renesas,r9a07g076-cpg-mssr.

Cheers,
Biju
