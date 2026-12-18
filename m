Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621355;
	b=ib5VRqbejy/SchWADx1nPNFxFTdb7jri1Vkr+ugZpgVEsj7VuGRtWCFRyQDCtc8plSSl
	 3+J97mCp1LCu34m9sJKVBCUnL9yvJY2yNPq0tphJAVRwLfd/kErfMt5iKxGW+Jtb7lcf7
	 8tsjc7fsb/hGlZJnfPPaYaAiMmKkw4gB8UUZ3/kax3Y8UBLMDJssVr8LPIbpI1T0BtG7e
	 o9wJLUATVO7efQapz0eBxvQcFN+/2BMAPSYPNa37QIvcpN9YQ/YUJg1nH7CmIiRC/T2za
	 JyOzYpdC8wDpYD3ZVUGfUHLHKx/J39kLN7btCO9TiZX5uqL1z32uscw2UL/8TIvbOhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621355;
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
	bh=GIsESwffcj7DngcPkQBzZCvZPG2O8Fe49P2jZYbDXok=;
	b=PFTuYQTIVtYIDxaFM5XwzO5UviwLeh3095xHBRvM8SOx++A8llyEjKjkgjqeVYN1CU/0
	 HgiJodRM2vqCw1e1SFP3byAUh3H25F+5RsadWc0dquKLFcJjW6p6awZ7vRkrGSd+1ECGA
	 jnLAkDbQvrcE9bIVv4hGdZNxK/phNke1FB+5nrBXpucqw5ccmT6d3bvG2BCF7pJU7bjK8
	 oq985wjDiViO4Gq4TBtonaSEbarazeh1lgoIAo307wHvga4gsAaf1l0wgEsbnTX2yBWBi
	 ioJWScpei37w8WSykWMzTt5XzubqGsRqeXOlLaek18IBVXaf4vzp3qwmJGXORASUpYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eyh3M3Ts;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.27
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011027.outbound.protection.outlook.com [40.107.74.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2323606A339;
	Fri, 18 Dec 2026 19:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2323606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eyh3M3Ts
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q+APBy44BbNOiQkgQ61PlgLD8GgOqNto0Qhkq4mCDHvGtb922I7lWm4S49YL2W73goWyvW+0Cab7HgTkC36/06rRloTUHrqesDsx7NUT03f63nFPZyoGG4kOQY+vAjsJFSW7h99liXdXMMMmHapAsI+JW115iRbKFtbcDfLJH1fG4QFqAz2+PvOvlwLRHyR4wGaGhEFBUc60CH+u86M03vqpuyLfdgYY2XAqVTzC9ejVJzjHCHYHHhdppLF4v1G3g+fmwsZHvngPrkG5oLhWVLQ12NicEeZSa41N0A9fNohAxrdx4RToktZSoCIMGKmrns0OAWMjunmbS+Vqua2Fnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GIsESwffcj7DngcPkQBzZCvZPG2O8Fe49P2jZYbDXok=;
 b=XJjVdvY9p5vU8o1KOyRXWmjX0lBz9QrrmqtAZZGuJlPwu/SDb6ftD8z+4ifiJkZzxVRx/qYpHnhnCpHtY22dHi4C+1pL+9/0F8NlmchnOhSRfGzAhE8JC2LIZAhp57gFFY4VGDNsu288mnSOOpwgCmW94x+i89Lh56SsscdEn1zrd603g3XgZnIk7SwWmAk38gQy9m6Saz8AOllam9yV71XJvOVefTiwG37wjf1FBuWq5XdF3d7db85tQriJGYybmUP7Ne0xCIPGnTq1rVf8fg/5AJzBnrOcIVsbyQzUcaIidhmSFeLkP96IgViCAtZd0qsVow3ESnWgQWllMCCV4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GIsESwffcj7DngcPkQBzZCvZPG2O8Fe49P2jZYbDXok=;
 b=eyh3M3TsgVw5QhQK1+S+/prbj1KYNd9Th4gYTvVZX9Tb4dM+EAxz2OMcGYD2xMAbIsWKB5TXWSDPUrWeWRWy3rft+DQTSkPkhhMpVZXdeY7uuTTpZLLxV6d0mRJwul2nW1PgdhWeaoJz1v3J+XfvIn3UqMA+nz1PAQLlG2T1s7U=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB13452.jpnprd01.prod.outlook.com (2603:1096:405:1c0::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 19:15:51 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 19:15:51 +0000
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
Subject: RE: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
Thread-Topic: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA
 support
Thread-Index: AQHdhnlFytJcWP6yPkWW2uIqpZmmz7diowYAgACXkfA=
Date: Fri, 18 Dec 2026 19:15:50 +0000
Message-ID:
 <TYYPR01MB66033AC40F19AA6700D90901865C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com>
 <183e9999-f798-4e45-b1e9-66c2de694a4e@app.fastmail.com>
In-Reply-To: <183e9999-f798-4e45-b1e9-66c2de694a4e@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB13452:EE_
x-ms-office365-filtering-correlation-id: 15656741-e945-41a8-9d85-08df5d3b5440
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|261102130727099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|11063799006|5023799004|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 1ASVfcy+NN8E4ALXQV0MvCHYSsj6H5yxxSmMlvf1D+yPJ5o8M5CKMNrMQkpAlt15Vlp4ls+UN9KnW4qE7+KjHLDHKz+TrpnNeHNC3HCd8gjEXrgLaoLTrE2HNJ04ausVGLsqQxK2WZ7lZFTlq020EtHbltw4Q1FJ4VpCsnRW94OslXjbAq60xiRSD80lkUmHjqh05lEh3T164EKXMnqpzx+WKtyiJcc/KCgeeLfSG3ysWTxj+3zTj1N3fJLK+gvtSx3JRcxqAV/Y1O4Cm/bIEmYxB0tXGzDz6FizNtnOJP8RbrxieI4eE0wMJxbJEryqVM236PeMG6APMpGwuUr1x7w6bbw+t8MWDKseCDxEDzH1sHUVz3wyU1tXXE2Il43dMJUqVM2b9gYJux1Nmq5kdWuAG6YI8foGBAwhiUSWCbZJuqJNhIpMSiY/17HL7Xc+yWC/sRz5vUTRqL5JAlcB17OHy40SphjsPscq19UDZ14r97AlhQ3DhsSVbmF/yRvZab/wLKSzdS1AUWDNWYom/GfItEzXzvpdm3Q6Ea/QPRz6qcnBPd4Jm7lRywYkDzAEPNiN/M+/oo7krH/TpMo2NZ4kipFtxTrNLgbzCnyy8rWHCQrs5S04/IU0Zj2pieJ5B87DOgKdbptAaI33DT3zIyClDrs7lAS3spGZ5RPR4LwiRjvQvsZRflyDLBI19N9is6cqcbowrhR891vjR6e1yqmP41eiQ7eTablVxmahHzM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261102130727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(11063799006)(5023799004)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?MT6k4aZ1Im4nPZmG7HfkqeU3tVij/pPL1pSOJlblZ0OiGUQGQ4fTB2iZIO/T?=
 =?us-ascii?Q?mQFf4WsIrCJNhXHvn99f+Zk4877wyLvto03qHBkTrbVqsFfdNY8ZmLW64jTI?=
 =?us-ascii?Q?Uts8iun5JU6hd2qCQH1PZr6K2RrwnOq6EBE6Lx4fpa5paJfO1IxSOOdILiyI?=
 =?us-ascii?Q?WbVQo/ESnlrMK9Oy6njkRfDuIb6oJFyGGvdaI9mKc30jbmGOWms50Ksnknv/?=
 =?us-ascii?Q?Hqq9NyEuCJyS0PnixsiG70WjUSKsOP+sVzAhDO+z6G8HvhK1IGxlkd/OCOxo?=
 =?us-ascii?Q?k2V9CITSdmq8HbH7xlSuWsNeNdMKkQ4pl3hy/eeQKJnJv4Ihs97rpzhqakhq?=
 =?us-ascii?Q?PG8Nn3ClwUBwKEXrld6Wnq9JBb7YENek2hijv3K4nKBbUiO2Fy2wgaz/6Isj?=
 =?us-ascii?Q?gRzjoPrY6w6kF4V15ofS52FcT3jkK2xiIzPKqZYrf74vAJZU8qag+Tqlj+wc?=
 =?us-ascii?Q?6RJ3Nq7CxmOfSAzgYgRXfh+EW2p9mGNx0PW4AmIqKUkjyODLUZMCueZW6oN3?=
 =?us-ascii?Q?26eUZnVH3Gd0LsyXqJxOjcLn/V6q+ExRQoKSu+mn4aF1k1qlJaqcBvLBJIpu?=
 =?us-ascii?Q?L4RNZll8szw3TqwarK9W+Jj+AY96smWOrOu+pgpq/hlNU3quhS8h4dcPBTQg?=
 =?us-ascii?Q?x/ACx06rj4g6CTE+EwnOgb1fTX5q6zjC60QufcFu8JtjdO0L/yv2xF8D9cLC?=
 =?us-ascii?Q?TgOzgYbRfYHu9uxFpaH1/BtzEwhdyPgwkjuWXT1kJ8Se/TpUP6KRoJdy+2v2?=
 =?us-ascii?Q?Zj05c53aaIXnOiXTf7tV5aNGrRkwZHaBn9ttQThATicsvC2brWt77HSep77I?=
 =?us-ascii?Q?f3ubqyrC1VpxR3kx+Xp77CpFJwULlF9JxGzuxkX9bPOb+ZJbI6nmDI7HhzQJ?=
 =?us-ascii?Q?nXy5773fxY/OwRg/GEX33QAia9vpDhGe9ot8hmK50/crxKLz1c+a9EamAcHT?=
 =?us-ascii?Q?QUfR+OABueAkEGda+bN86x7uZa68QuHXYZpA98T7YqwuppXFx2LBnh1YWztu?=
 =?us-ascii?Q?2ZG4r64SR380eoYWxhHM6LFgbF2izG+YWPSexmU4SOXNP/L7+VFbrH4UgSgR?=
 =?us-ascii?Q?3hIolZt3rcCuhJ2AX28ZtxSwSSPqOs6Y6yVZ35laZXAIijkOTT7/KxaiqaO7?=
 =?us-ascii?Q?ujQW2/+XsdO6Tmjk7Ueb88DozrUMiZs7CMthh6GWdoChASyHMj6MOk7HGh6u?=
 =?us-ascii?Q?5oXO2lursc2HAAapYmBxC3TYw5FQF/17MszqNOzjuq6FMawYdpMqMlldmGrT?=
 =?us-ascii?Q?m0ajEaa5Bcv7tZ2FXgGl1jduii/0gaE1PqoHovnJG/Lxe6kx0v83Ywfvjdis?=
 =?us-ascii?Q?tFm8wgoXX3CETAGU2bBEMDnC/nBBZI1vZ1xZJAeQVEJqcQ3A3PHpVKx/V3l5?=
 =?us-ascii?Q?2XZ1vFDE7oA9WhrM/RYbYeAEBzmQMNeEgW4UNzRpnqYvWgPAwi0zmv8uNOt/?=
 =?us-ascii?Q?r2ohdHNPvO3Z4UH9zqI91Jbt/SvJ0pnImCfzd/JUEmoSC01cWvn1SWMo4Rpn?=
 =?us-ascii?Q?7QST8HRnpcSryi78JZs/skhB5bQycE0qZvdbOC8PTPF8RPzkc5FybunOrjvr?=
 =?us-ascii?Q?Ts8Xl35zh9f8J+Cga02ZevSKZ5ZkzNnPB04bN05Ri+LgyWL8ue6cWKlPm9yv?=
 =?us-ascii?Q?8TddtTt1pOcrHOd+8UMi7VSur4VZh1canr4YTCYFMWWr8Nq4U5OEz4Re5Qwn?=
 =?us-ascii?Q?FflZNtB3mxOA542oySLLcYdmMMY5CQ83kV4FXotE2VXDUhD3gslHO85J2nIg?=
 =?us-ascii?Q?f/tIh8fZ8g=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 15656741-e945-41a8-9d85-08df5d3b5440
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 19:15:50.6920
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X2bi0RYRPakUfnHDANd6oTIqSt2whpKlnw7sMrGHvoTjugOtEnB9hwTT66GJbPQ7/TQZjzb9Aqar18B+EzgKay6cAxJ54yPwW4bQa5eLVs0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB13452

Hi Geert,

Thanks for the feedback.

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 18 December 2026 10:10
> Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA su=
pport
>=20
> Hi Biju,
>=20
> On Mon, Dec 7, 2026, at 19:32, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > Add clock and reset support for the Renesas RZ/T2N (R9A07G076) SoC,
> > which uses the RZ/T2H-style block with its own register map.
> >
> > Add the r9a07g076-cgc-clma driver, with PLL0/1/3/4 and LOCO sources,
> > PLL select muxes, the CA55 core dividers, the PCLK fixed-factor clocks
> > and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If the
> > board doesn't provide it, a 0 Hz fixed clock is registered so the mux
> > still has all its parents.
> >
> > Only the SCI1 module clock is described for now. More can be added as
> > the corresponding drivers are enabled.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Thanks for your patch!
>=20
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
>=20
> > +enum clk_ids {
> > +	/* Core Clock Outputs exported to DT */
> > +	LAST_DT_CORE_CLK =3D R9A07G076_CLK_PCLKM,
> > +
> > +	/* External Input Clocks */
> > +	CLK_EXTAL,
> > +	CLK_SCIEXTCLK,
> > +
> > +	/* Internal Core Clocks */
> > +	CLK_LOCO,
> > +	CLK_PLL0,
> > +	CLK_PLL1,
> > +	CLK_PLL1D20,
>=20
> Please move below CLK_SEL_CLK_PLL4.

OK.

>=20
> > +	CLK_PLL3,
> > +	CLK_PLL4,
> > +	CLK_SEL_CLK_PLL0,
> > +	CLK_SEL_CLK_PLL1,
> > +	CLK_SEL_CLK_PLL3,
> > +	CLK_SEL_CLK_PLL4,
> > +	CLK_PLL4D32,
> > +	CLK_PLL4D25,
>=20
> Please sort these two entries by divider.

OK.
>=20
> > +	CLK_SCI1ASYNC,
> > +
> > +	/* Module Clocks */
> > +	MOD_CLK_BASE,
> > +};
> > +
> > +static const struct clk_div_table dtable_1_2[] =3D {
> > +	{0, 2},
> > +	{1, 1},
> > +	{0, 0},
> > +};
> > +
> > +/* Mux clock tables */
> > +static const char * const sel_clk_pll0[] =3D { ".loco", ".pll0" };
> > +static const char * const sel_clk_pll1[] =3D { ".loco", ".pll1" };
> > +static const char * const sel_clk_pll3[] =3D { ".loco", ".pll3" };
> > +static const char * const sel_clk_pll4[] =3D { ".loco", ".pll4" };
> > +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> > +static const char * const sel_sciasync[] =3D {
> > +	".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> > +};
> > +
> > +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D=
 {
> > +	/* External Clock Inputs */
> > +	DEF_INPUT("extal", CLK_EXTAL),
> > +	DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
> > +
> > +	/* Internal Core Clocks */
> > +	DEF_RATE(".loco", CLK_LOCO, 240 * 1000),
> > +	DEF_FIXED(".pll0", CLK_PLL0, CLK_EXTAL, 1, 48),
> > +	DEF_FIXED(".pll1", CLK_PLL1, CLK_EXTAL, 1, 64),
> > +	DEF_FIXED(".pll3", CLK_PLL3, CLK_EXTAL, 1, 40),
> > +	DEF_FIXED(".pll4", CLK_PLL4, CLK_EXTAL, 1, 96),
> > +
> > +	DEF_MUX(".sel_clk_pll0", CLK_SEL_CLK_PLL0, SEL_PLL,
> > +		sel_clk_pll0, ARRAY_SIZE(sel_clk_pll0), CLK_MUX_READ_ONLY),
> > +	DEF_MUX(".sel_clk_pll1", CLK_SEL_CLK_PLL1, SEL_PLL,
> > +		sel_clk_pll1, ARRAY_SIZE(sel_clk_pll1), CLK_MUX_READ_ONLY),
> > +	DEF_MUX(".sel_clk_pll3", CLK_SEL_CLK_PLL3, SEL_PLL,
> > +		sel_clk_pll3, ARRAY_SIZE(sel_clk_pll3), CLK_MUX_READ_ONLY),
> > +	DEF_MUX(".sel_clk_pll4", CLK_SEL_CLK_PLL4, SEL_PLL,
> > +		sel_clk_pll4, ARRAY_SIZE(sel_clk_pll4), CLK_MUX_READ_ONLY),
> > +
> > +	DEF_FIXED(".pll4d32", CLK_PLL4D32, CLK_SEL_CLK_PLL4, 32, 1),
>=20
> Please move below .pll4d25.

OK.
>=20
> > +	DEF_FIXED(".pll1d20", CLK_PLL1D20, CLK_SEL_CLK_PLL1, 20, 1),
> > +	DEF_FIXED(".pll4d25", CLK_PLL4D25, CLK_SEL_CLK_PLL4, 25, 1),
> > +
> > +	DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +		sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
> > +
> > +	/* Core output clk */
> > +	DEF_DIV("CA55C0", R9A07G076_CLK_CA55C0, CLK_SEL_CLK_PLL0, DIVCA55C0,
> > +		dtable_1_2),
> > +	DEF_DIV("CA55C1", R9A07G076_CLK_CA55C1, CLK_SEL_CLK_PLL0, DIVCA55C1,
> > +		dtable_1_2),
> > +	DEF_DIV("CA55S", R9A07G076_CLK_CA55S, CLK_SEL_CLK_PLL3, DIVCA55S,
> > +		dtable_1_2),
> > +	DEF_FIXED("PCLKAH", R9A07G076_CLK_PCLKAH, CLK_SEL_CLK_PLL1, 4, 1),
> > +	DEF_FIXED("PCLKAM", R9A07G076_CLK_PCLKAM, CLK_SEL_CLK_PLL1, 8, 1),
> > +	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
> > +	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
> > +	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1), };
> > +
> > +static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst =3D =
{
> > +	DEF_MOD("sci1fck", 9, CLK_SCI1ASYNC),
>=20
> "pclksci1"

Ok.

>=20
> > +};
>=20
> > --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> > +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> > @@ -112,6 +112,25 @@ static const u16 mstpcr_for_rzt2h[] =3D {
> >  	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */  };
> >
> > +static const u16 mstpcr_for_rzt2n[] =3D {
> > +	RZT2H_MSTPCR(0, 0x300), /* MSTPCRA */
> > +	RZT2H_MSTPCR(0, 0x304), /* MSTPCRB */
> > +	RZT2H_MSTPCR(0, 0x308), /* MSTPCRC */
> > +	RZT2H_MSTPCR(0, 0x30c), /* MSTPCRD */
> > +	RZT2H_MSTPCR(0, 0x310), /* MSTPCRE */
> > +	0,
> > +	RZT2H_MSTPCR(1, 0x318), /* MSTPCRG */
> > +	RZT2H_MSTPCR(0, 0x31c), /* MSTPCRH */
> > +	RZT2H_MSTPCR(1, 0x320), /* MSTPCRI */
> > +	RZT2H_MSTPCR(0, 0x324), /* MSTPCRJ */
> > +	0,
> > +	RZT2H_MSTPCR(0, 0x32c), /* MSTPCRL */
> > +	RZT2H_MSTPCR(0, 0x330), /* MSTPCRM */
> > +	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
> > +	RZT2H_MSTPCR(0, 0x338), /* MSTPCRO */
> > +	RZT2H_MSTPCR(1, 0x33c), /* MSTPCRP */
>=20
> MSTPCRP is part of the first bank?
>=20
> I think this can just be merged with the existing mstpcr_for_rzt2h[].

OK.


>=20
> > +};
> > +
> >  /*
> >   * Standby Control Register offsets (RZ/A)
> >   * Base address is FRQCR register
> > @@ -146,7 +165,7 @@ static const u16 mrcr_for_rzt2h[] =3D {
> >  	0x250,	/* MRCTLE */
> >  	0x254,	/* Reserved */
> >  	0x258,	/* Reserved */
> > -	0x25C,	/* Reserved */
> > +	0x25C,	/* MRCTLH: RZ/T2N only */
> >  	0x260,	/* MRCTLI */
>=20
> Oops, (existing) MRCTLI is part of the second register bank.
> So RZT2H_MSTPCR() must be extended for reset registers, and
> cpg_mrcr_set_reset_state() needs to gain register bank handling.

Will create separate patch for fixing this.

>=20
> >  	0x264,	/* Reserved */
> >  	0x268,	/* Reserved */
>=20
> > @@ -1113,7 +1138,7 @@ static int cpg_mssr_suspend_noirq(struct device
> > *dev)
> >
> >  		if (priv->reg_layout =3D=3D CLK_REG_LAYOUT_RZ_A)
> >  			val =3D readb(priv->pub.base0 + priv->control_regs[reg]);
> > -		else if (priv->reg_layout =3D=3D CLK_REG_LAYOUT_RZ_T2H)
> > +		else if (cpg_is_rzt_layout(priv->reg_layout))
>=20
> You missed one (IMO unneeded) conversion in an earlier patch?

Yes.
>=20
> >  			val =3D cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
> >  		else
> >  			val =3D readl(priv->pub.base0 + priv->control_regs[reg]);
>=20
> > --- a/drivers/clk/renesas/renesas-cpg-mssr.h
> > +++ b/drivers/clk/renesas/renesas-cpg-mssr.h
> > @@ -117,6 +117,7 @@ enum clk_reg_layout {
> >  	CLK_REG_LAYOUT_RZ_A,
> >  	CLK_REG_LAYOUT_RCAR_GEN4,
> >  	CLK_REG_LAYOUT_RZ_T2H,
> > +	CLK_REG_LAYOUT_RZ_T2N,
>=20
> I don't think you need a new layout type.

Agreed. Wil fix this in v2.

Cheers,
Biju
