Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587502;
	b=OzyyumpsGrF3eBXyoT7uTUhwqwdrD7z1QMVBwi7ohY6Rff8QTaZw0NeEFjp8HiZzGa35
	 IDT3ebeJqg252fnqTP8H9aH79MQR+QCtnDL15fmFniPRvC5HP5qt4tCRmZni86y5se9Va
	 iSxHmoawO385bM/lRb+nz+sQ4qEudalzxn7FanvbJC706ZXZTWau/oRFrMxC4Z5dhQVuL
	 t1Dj6qYTuYmghIXNe4anr9G0Vq0XWGnujATPzDXYN8hxHv1uNT7042EnfQeT6ZAwX6XTP
	 U2qTIF4MwRej/CDpQHMFmHAFm4SixKPiFvfvItX6j3miN5NZ4CZo/yDjg3TWOxfgLHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587502;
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
	bh=vQ337aMl3uCs9Ixn9WJ9LPn8jL/43ZdzihebjmaH6VY=;
	b=CVS50SSXrTBp7xln1zxABF3FCbX9P49v5/eeqz1tbuboMfnQPCcY+r8G5JAHDZ6G270q
	 4p7ZuJKFnqwu4aU5A+a5wAKpj/np54q9Yn9K2V/vkoME1MzmXGm7vR9L75+7nUNrgieFY
	 VwbKZ5iaY76205rArnFYlS4iIigvWi/yUy9TERa4QlB8pC3a9D48yx8FOWGLPpzI/ns5q
	 Br2fKq5tw9fWQJ2m8yEcRbUvRXs/mguxRCD+Gnho1vcAj0MXZmGHxt9bXbBW3cBQVboOZ
	 dWrhOtjednmoyn/P3tp0oSFYlRFFE9K24+lY0aVCqDb35CmqgIdsGL0vsV1+0bAk2cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=V+kOeDu+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.63
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010063.outbound.protection.outlook.com [52.101.229.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2B7606A32D;
	Fri, 18 Dec 2026 09:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=V+kOeDu+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dh+sbQVaBq8mnfIrrs9X3sqqTiyK+KaLeRp3uuV/lAnaqomsvFyJUPbi0G+MDQD0UvN95mX0XDQ+45pmhbiJLiKlnr7gP3fY/cy8Zo62W2UqlEnt1iB4BCTGUu4Kj/WhXzl7yUF1y3WLe0lHZblb9/GCgysoJlnhBYN8OBCpjPFqV9kNZuERACpPWFgBOb0FecdNsDUbEXh262QHjukeduk9u3inQoyEI5zPDyAnbeFnuAJUc7KSapw9F3CwKk/edFcUW8y+1zWYFSxluvVOLzJ4pGcGjMWfr8mX112om0Qjet6ESVplmUpJaqyzDlrPga5dykE3wiOKcSvSjvzuwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vQ337aMl3uCs9Ixn9WJ9LPn8jL/43ZdzihebjmaH6VY=;
 b=VARCFqTNidOiNoRe/Lv6OI/IqUpED+xC6ZRbbDjV6rQYsNcu0VdjhiNL5P8eAjfR6gdiFWXXmJtc/uwzP6KCMXoVru7hxY0UPS0pftfBKIj/IBCsBawXE0WCwkdof7IjQEDiSrbz5jU+qP7JSSJsN4msbZ8MXwWcd1Oasb70dqLocVDkWbmh0Scqhn8KSL9MsyK5F1LXPNJTYerLHbHCQhsamNsjHS30dtB2vM4cW9/skjFYbnI91pKx90MTHcT59Vp5dxHg42PRFbVYMoz2FBxizRoCsRsKS2F4efq3sYIDUCQ94mGFgAiaHL5OcHXi/0+8F2wNTT0tQPy/GZca1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vQ337aMl3uCs9Ixn9WJ9LPn8jL/43ZdzihebjmaH6VY=;
 b=V+kOeDu+Ho+YKhwKiT2EIy5bzmQOG5dU+w81TGERUPCr6VqeIRRDjac0C5Kg3URdji6wsDXC+xOs5nS1d1x0s+ByK6deHK70jrJk4sFvQen1JsZYZ3RkFXyMwHoh/IbGk3nAzEq+6bglBNLeoEGQn0tiMTJgzqVWS6Lt4jG/1s0=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYRPR01MB12461.jpnprd01.prod.outlook.com (2603:1096:405:102::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:51:39 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 09:51:39 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: geert renesas <geert+renesas@glider.be>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>, "magnus.damm"
	<magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Stephen Boyd
	<sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	<jbrunet+clk@baylibre.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: RE: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N
 support
Thread-Topic: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
Thread-Index: AQHdhnlCrSUr0yryfEeO/ZLUdDK7DrdhqYWAgADy0IA=
Date: Fri, 18 Dec 2026 09:51:39 +0000
Message-ID:
 <TYYPR01MB6603C3F40AB73A49319AA8A0865C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
 <cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fastmail.com>
In-Reply-To: <cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYRPR01MB12461:EE_
x-ms-office365-filtering-correlation-id: 0ccb36be-503b-4c54-3715-08df5cec8345
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|56012099006|4143699003|11063799006|261009223027099003|38070700021|22082099003|18002099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021135927099003|10067099003;
x-microsoft-antispam-message-info:
 0Sac0NdpgisaXP/xH3fSuPTs2+SD8BW3/TYE2V3y4JRUCbtNNeUEpXvILWnBjPPHY9ojtoupo2EYme6jcl/r2HUUVEC+W80LF9v2DdYxcFDIUDjR6I50G9GjRukUVKvSXwwMegL/mWqi2Rc7VJ/mrmCjEY7Zitza8LfBZFsvnuUoeDEiYTbS3If+G1iJXhdK6UwS3eAoQRW1yM2id4bXkKtaWLwv/TlN9uBIfbU6ITCjGLsbCTyEtgCLv8SLNxgIH0K8ZaKM89tBmv1VQcZ0wgqIg4zYdSnDSvBDzU++u8QfsqE6e+bdBEAh82qelWHnqW1JLpKVzdm7aR8njzar/Luz2pDyYFect2ZuPMZs8cLQnkWLFzV3U5UD+1Hemk1x6YqyEKJQZLS3aCBV2X6910VGtLKiW3hEK6Zo8CbshYaUNB4Q0Eqvj4cbGuBClAaNMkUvjZ21b72dNqRU7AmlGgaO47IACUbEpEl5TBqoUsHKgZ+/o+HuLqSioUMyUY5q3lQzqBwtDHMvRoj65OPRG3fFYPv+XinuVm+AIr+BUj3tke3dmB9GjH+UjWrZ4EeKZv71Vw7ARZvLXIWno4AU+NiUuGwbsT581RsSAgqum5ZK2y+QXFs16xuZ1tQBNvBgNIVxII0qW27LFkYt6LkFBFJTDso2E9yOwQM3GYRsApNAYFO5Kn12nVGW55g4jawiP07wETJL75Y9tMZMxE4UcxdFcQ9ebImlLSLkLjTOrsQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?BlU7+QNFNXhnC0+w+36tu60OnQOJMVNWJDS4CL6FZFq96SyL1jkU8PF9bC0k?=
 =?us-ascii?Q?hGHlbmyd8SHcSnD4Lg149oKSMfGvnGN/hzQssNaE0C/i5unnEBT3TCr7CG6t?=
 =?us-ascii?Q?cCIGv5/v5bnxb0hmaYOWDOv+d4+0Jgo382G6ryH/BWa6oeOIjdkROkCOZEim?=
 =?us-ascii?Q?ITaZwkwxc2UHEw04wLLifqp6qIt41mr5vgWRIzv4cFBv8B4WETsChhRvCpTX?=
 =?us-ascii?Q?AODYVgPWcr09h2nE+7MGV6cW5ITXBbOqPh5Ewqrumctw4TsEbH9+M7kW3/0L?=
 =?us-ascii?Q?7QB3+AmUdM+1vVHZXWdYh9+BaLaAwEylBNRAz91Zi9wXCvxktPHXJluaAnvs?=
 =?us-ascii?Q?gw7cFpfdcCD7ralcwKLV4OkdY0UT6hEg/LGt1JfIx8nd7ZwMJramw73tdGM6?=
 =?us-ascii?Q?iXOMWEB/x757Nh4pmM56xb5phlWQwkA9mIrzKagW65KFwYbWJ5FgSzVap894?=
 =?us-ascii?Q?UeLKe0VzsonypVaRSz50heUfYewIh7okHnJ1no6aOPJDQUQai3vBiAfK//EE?=
 =?us-ascii?Q?iT4bKPMRa681fg3Sew5SJlPxSJmITL08XKjFk0BEnZR+Wpe+BWMpPW1lPk95?=
 =?us-ascii?Q?dqBgwvcIUEGeT4stoUgaXvWGngy61rSuhCERKbLPUhA/In9hCbVpTaiQkAzQ?=
 =?us-ascii?Q?yM0O6i2s76d5ZgJD4RAh8a16SgeC1tKSH36lANwzjvgN8kPj4XNWhoNJqwgE?=
 =?us-ascii?Q?HdtoHQzJ70ETL5UmK1BiyGyUNqQ3foGSbjZEX4/ssa0kF0krlJrfjn1EITIp?=
 =?us-ascii?Q?Fjhksb7ADlVvF07oKZMYzk6SiqBq5yMk/Qo6MXxjgjINZGc/jxzt0EbJ4Uxf?=
 =?us-ascii?Q?bYYaMsRm5vitPE14GXWWvG7x3p55Yokm3J1jJr5bjlNUgi2uYBYN8rj9bLC4?=
 =?us-ascii?Q?iWbfJJBqXVUrLGFuEwkzbfBoQUr71hprpCPbmd6xVJemPKjl4IdGLgal9t9v?=
 =?us-ascii?Q?g1P/mlupK2z6KzUX9nhqnZmBRSCPhF3J85iHAjRq8VKtmGL27X1ZQfl3uxjK?=
 =?us-ascii?Q?Gb03gJWF0xJrWWQVZHfEy1i04nGSrrLT9D7seVLsh982SABLwYbAPySXec9V?=
 =?us-ascii?Q?ZDF9oli+hac8rfWQ089i+GqOvTxtVP++SKdgPpPHGg7jmlT8PH9yT4z/ssCs?=
 =?us-ascii?Q?+VcWWnGCQ0S3iWDqgPwQ3iD3hRpTma4LxK41xTSZNAF6zoTvNLGD2TDf/Ujt?=
 =?us-ascii?Q?TQfdbLZvTDPr1jhB3aOYV5lDgy5ONYBAN/KwZDBJdYZYQnrXTRkplC8NSCoC?=
 =?us-ascii?Q?Joow0/opo7ZcAb36XZBv+kWoTKK/AAVEwZgnTxVef9jlUqi0cT64cTQqNV5z?=
 =?us-ascii?Q?YWfbh0M3OiDZOgbHOF7+HENsSzc5ZN9E/ZVTMdgdaESAvFTiGoOCvlVTCbgE?=
 =?us-ascii?Q?7wgpjIT/Kg4vb7JQEq/DlZ9vKczHU4NiJYCYeBWDBErlZUwL1QY3n6W/x5jP?=
 =?us-ascii?Q?rpm37WAOisKLPd8daR4tg7yDPQQ36wZU1/j7vDSNQLu6Qq6E1hhWKlFuIFzq?=
 =?us-ascii?Q?eACCwUFaHq/Qlt9I3/lEtnXJHyy3EPqFvdBdVbasxjsCBF9V5xOFxgShyKd3?=
 =?us-ascii?Q?O3YOda7XEfIJJCdvrOeKfyeHkTq1wFYJ9kofA5ZQgbhtxBvBDImBQHoloe9Q?=
 =?us-ascii?Q?98n/yN3qBJDNEQd8fFjIYJ5Dt37DO/2g/nuvxWMZ6KfO81pvQeRatc6x2/5t?=
 =?us-ascii?Q?HTUVdj48wKggiY5+57R+h5NXrCIS9o0MH3T8gLkH7pilVFzbtKcAE1Op0ggn?=
 =?us-ascii?Q?qkhtqPF8cA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ccb36be-503b-4c54-3715-08df5cec8345
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 09:51:39.3713
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: diEXpfncaeQEG82VelzUg9Ustw68H4QU3gUyr3gjVPyaW744ysT/C7TjxOYJZAdwxqdST1vHM6rWsR4xusveG9ljGP/A4QTmPKoUl/tyN3U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12461

Hi Geert,

Thanks for the feedback.

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 17 December 2026 19:17
> Subject: Re: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document R=
Z/T2N support
>=20
> Hi Biju,
>=20
> On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
> > binding.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Thanks for your patch!
>=20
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
>=20
> Missing "tck"?

OK, will add this.

>=20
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
>=20
> 3

Ok.

>=20
> > +        clock-names:
> > +          items:
> > +            - const: extal
> > +            - const: sciextclk
>=20
> Missing "tck".

Ok.

>=20
> >    - if:
> >        properties:
> >          compatible:
>=20
> > --- /dev/null
> > +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> > @@ -0,0 +1,24 @@
> > +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > + *
> > + * Copyright (C) 2026 Renesas Electronics Corp.
> > + */
> > +
> > +#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
> > +#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
>=20
> ..._CPG_MSSR_H__ (also at the end)
>=20
> > +
> > +#include <dt-bindings/clock/renesas-cpg-mssr.h>
> > +
> > +/* R9A07G076 CPG Core Clocks */
> > +#define R9A07G076_CLK_CA55C0		0
> > +#define R9A07G076_CLK_CA55C1		1
> > +#define R9A07G076_CLK_CA55S		2
> > +#define R9A07G076_CLK_CR52_CPU0		3
> > +#define R9A07G076_CLK_CR52_CPU1		4
>=20
> R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1?
> Cfr. Table 7.2 ("Specifications of clock generation circuit (internal clo=
ck)").
>

OK will add these.

Cheers,
Biju
=20
