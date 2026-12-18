Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585892;
	b=0HeWRoNLK6atdtalsBSH4RHj7yBDQKc3t5xmn3pvtVB/I7p56OK4XLoncT4HkkFTxBhg
	 eHLY32YlEiVfVJhhrtBNiQ3TLahrzCQoHyvLGsO6l7DRT6vTMTrbfekBpP+/N4+PjvDOL
	 LMxZIiK8kG3BIpRPetdjPZ2cEJ/cO10FAr4tIeB0oPDdo8zS/7Wyjv5nJ/a6V+N7ws0HK
	 FeO5japsltVroaBxMi/0AdV5MLzLraKWGeovyWOLgnI4TyQ7Ql6E+uR2+pymeNuScU5WA
	 olidCnh6Ki/GxfQmn+RSMu09KKx7q/+H2+Y6w+t216KvmToqPZpSXUU5ilXrnC4JVmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585892;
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
	bh=eyplgrIXsbAPkJEnuplV1xX7rUftm7WfV46z2A/eaKw=;
	b=msa4YHqZJwNcm1nV7DpARxTsicw7ozhDzCsy3ktOpit1MLhKTzapqFXCVRzzWaaNGFN+
	 8jQGihd9DY3ySBHCUy+WZqXdzT0A40/cj6NbeW47QamWFB0Fitzn3tctFVhhA8lYvJ3op
	 XEMEt3EKxi78gaduk4r/PyVJ+9sx/fKV3PdgkGbktblzSzV8z+AbcydM/6gWl018LWog0
	 J/uWxdQl0f94QATcK0ikCbyjtmziMrDG5v/0sZUkSXE5LJSYdK0HHs2b7iRe0LnSKgVg+
	 i5N7OXt3to4aJi2bqG/NN8SzHCYJyKDJBnl1Amr5CKS43dRxRKq5/Rz5nAy5uYwrSSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=qPkvC3kx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.27
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010027.outbound.protection.outlook.com [52.101.228.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36201606A32D;
	Fri, 18 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36201606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=qPkvC3kx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hpT+a3E7qQMj7CqlsSsToOd3K5bU4P6NGzszkt9pCOn2bzY3aXOm93ZwG9NbQtUoRV6h5K2uqbw3QxxHzeJIlq9iODyCZ4VsiqK1ftX7j3KvuTa7j+klQTaVyUzHHV25NanZTTAreGCRmFBPYF7eNHYRNx0OkWVaVmyTpdstieFtAf+wwCfezmTOdq3eSHKpTUhcG1YKSH8kL1cBR6YQOXqjDzImS8GyYaY2pc+jNlNrkdywDrMcsxJRsZMIa0ER1rOHkxtkmmTXocBKzYKeSOWHtqLi2HbVND7CL/JJMPSESns33SMkBr0xIrfxd35xvUqydD9QZs7tLK55szcSxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eyplgrIXsbAPkJEnuplV1xX7rUftm7WfV46z2A/eaKw=;
 b=LAy1H5ZNXHvHL9uR1N3WT2qPiff++HIi85g7Pt6090XKWxJASGpJkxgYRhfgV2I8w+i/mcFae3bng2OZooQkxa6eWT4DcqJtsiN/a/AophJjbczjAPDHEb/i7fRIsa97iFQnBQWZx7DOA5mPDTtTUTSngNr1Maab7E15smnFBr2iRP1kITaF+4IE1XW91Q31J9c38K2XfgxUkeW0WJG32vPNRPeLyWn9OHO8bGc2sQf6yp0XjsgnAelm8gq8Q/CTxcvN6QeGqmjAwviKmAxuwhmhRj3uNCJH2s5mQmVvh7qz6X8FSsSzCIWVFpRV+QKiHaQv1TyUJ73ceit8HHDGkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eyplgrIXsbAPkJEnuplV1xX7rUftm7WfV46z2A/eaKw=;
 b=qPkvC3kx/Gu+Mc24il3xCi0AuQ7yZbSYtYsgsCt7iinBiAdrOYY/sv0nXjKTCudktTLB38rfho/SPeuz7VRx82MJEoR80ImuZC1I/9GFyw6Sa5rWQ+BW2vvwxGjAcLH62D7Rs/Ea0oHeOC+iDjjeGjXBPWnTdh7Uv1osZu1JA8Y=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB15134.jpnprd01.prod.outlook.com (2603:1096:405:1a3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:24:48 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 09:24:48 +0000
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
Subject: RE: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for
 RZ/T-family MSTP layout
Thread-Topic: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for
 RZ/T-family MSTP layout
Thread-Index: AQHdhnlC1J7KkuqyAUmfqym3UjRgMbdhrW0AgADmNNA=
Date: Fri, 18 Dec 2026 09:24:48 +0000
Message-ID:
 <TYYPR01MB660344772E358610296BDB2C865C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
 <5f28a4e5-13d6-4c3e-a354-2e2152e43a73@app.fastmail.com>
In-Reply-To: <5f28a4e5-13d6-4c3e-a354-2e2152e43a73@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB15134:EE_
x-ms-office365-filtering-correlation-id: 9d9b8dd0-9b88-4c77-62a7-08df5ce8c308
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|38070700021|10067099003|261026121527099003|261022075727099003|261021123027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 +3agsPNCt+K7MTkx8JxDd1/Dhi43tLJxGfSn6bNUWiyu9g+5TAjaFG4hUIEvtje5uaOA71Bp8C7Ab4eQqYD8alBrbD+3bCSxOeo38j8ERF+8y1TX/B1QBF3RprVLbxS+bEzYNSMewcYE9yYo/j+ntS+BoocuYjtKl/dPzsvaYYYIlkYTqhICfQ3SbjgApZvfUIwGRFp03OUT60V99aJf6s8xVZN6X8lfU14OhRKMOiDfSP01/f3bI4IDLV9J73JFmOl0JCFhega2ZXKKEx53n/qF5KRK08bMQ+/97q1mjsqd39vfNXAD8oWJPz7PcXXnlcKslXWSiIMfaL4jHWfAlJbnEwgGYye356+oUUfqpyLzFabJ59io5ozpzaQzSbAgQ3pyxOELbI43r+m2hEI+bQFEbqPUbgzg5/Gx655PtZuh+/W1nDGYekNoso25CzANbfcvW/RwpcSWMIbunLatfZCP+HxZju+RoYgor3AgevzH2rW+8FIKTvna1aP3uzqjldhKm/+/tyycDk37pt7bLM+zpOJc4V2JJeMnLe/8uIIaC5qqWBuiLd9iHn3DdIz5AytWjilvoyMzmeP9kdYLOaYD2Yi5/a+/TyEatqVrj5jgeDJBV5tBtNqrO1hDedaqW5voCkHnPbPuYJ/R8pf2o/EbXx4hvjtPQehlTaYf3ZMKQLVMYKdlduXSikuyyVJldnoqqqcOrAlKbDPSp62JmkENi4ZF4iCYTYxf7DMQfew=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261022075727099003)(261021123027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?q0Qf2x7Fab62nEqGkCatOX8jq2L6Av+gCdDjgSGu7qbIJ4FedUMQcd85I0fo?=
 =?us-ascii?Q?K+18eSvrS8AzycY6brsiKJKz9moaxi7uBE+1+JmkWUirRb9plxc0+GyEiRm5?=
 =?us-ascii?Q?wsf8TKAsDA3fHJG0vF8C3NgdaLR2rUC2AbnvLNGf34fYLF6YrjD02lz9/24B?=
 =?us-ascii?Q?5BObsnqfdCsLlukukzUKiIw+d1GjovGfZL8K+8iobUySEH6iLupUct5TDJa1?=
 =?us-ascii?Q?NCCIL8HgsCgobzyYBmKh81tcMFD5cJH4Q06oORXxkPcB+METWUGH+YKldcWY?=
 =?us-ascii?Q?67LsrHuVQg4I2k3D8MmnKFgSMmQZLa+TXSZ56o/zIyCx6CkV/nfjZFFn7f3d?=
 =?us-ascii?Q?anfi1zU05e/2hOPKFBWXFhKFscunT4I8NvWb4bA2V4n0Zq91UChme8Civ1S8?=
 =?us-ascii?Q?PaISJBR2PPo314xEQJin+muWk2TYg/iGgoVdclYvYWhJiz5MHJjs4xEbqg9l?=
 =?us-ascii?Q?naF/W5C7KRvqOWa0dIKuu79HLp/StPDyE9oKIfTex+Zu/laWqlDhTHBzZGaU?=
 =?us-ascii?Q?9J7EYkRrBR1Xyd2tuRm3PVNtuWrF0lEBnED5j/EG7vmKkR14w2B8lH6I9iTM?=
 =?us-ascii?Q?Tbmrbfs2fwX5dTtIFMTEmwsMJoUlSjbGGwxwZG3urN+OtGDV1bYt/HXyIPFG?=
 =?us-ascii?Q?UdUj1KwLBnqWRGzFeeLRFPGNQbnUDdiptatm6fVkWxPSjtDfQfjcyHCoedsi?=
 =?us-ascii?Q?3vzvr7oEdT38oYgrBvMj0MsHAKiFcnw+xq5NC7ISL2TDXWC/eQAfh9FWjcuZ?=
 =?us-ascii?Q?PDEPluzi+aohneTQznUB5zMi9vyK0KR0rNLtA+FD2eF2YVGffffK4SmaaLcw?=
 =?us-ascii?Q?kLcwQ1Cu3bU6keGBheMPNtXwI0dxB4YiTxbQ0CeXolVSmHgi1uyYVCfeidLb?=
 =?us-ascii?Q?DbGg88OLctbM1gdlPVnxMi5RQuAP4W0EEkZdfgWebeIAy5B3+ayPAL0Ry7f/?=
 =?us-ascii?Q?SXalcb4Bus5WWxLAPNNoXa3NxMb/D2Q/f/ys4X2pxl9mluKAoQbYlYXn9Xqf?=
 =?us-ascii?Q?Ckl6mRxqFFwB81qbJxdlr4/fOsjbXkVCjwT0Zw5xL1rtPZFboL6VAiKA6fof?=
 =?us-ascii?Q?B/rnbOz550g3YZFMrQ8xE+14xARxr20hxXNVuSd9yb2W+DQOZUyNqUz4J/Ir?=
 =?us-ascii?Q?/qfUw/FQEOB15LDfqlXsTaMwFT/d3okf2+0D177XZHFy1PXXV9k8fUUiaEnn?=
 =?us-ascii?Q?1ilk76SJG5OX3JCyGKsMekh6G5BBX5L8UzswreebbTuS58yGHPM1ZSjAseSl?=
 =?us-ascii?Q?iLb8GS5sAD9Re1V/nA9UI8HcqxGXHlIz4cBSbNZDmRxIcOC6GUwmCokvHh2s?=
 =?us-ascii?Q?EuFznPzTDaaMheWDTA5SRgbsbjqomw+uLVaFQQiMZe3Kiuq6aZjyCEXwUgUU?=
 =?us-ascii?Q?DqUg91aWPFEh5QbZI1dlPzVT6Nbtc681305IgDxRHQnCqs+w8k7BcSuAmND3?=
 =?us-ascii?Q?0bqw5zXBdPEKOYHc3f4DRruC52oywM/hvbSmWMgL5MNxj8ymMSG9iJ08e+wN?=
 =?us-ascii?Q?dinqhqVMIeYKAF5W16mraPRXwk66zLgetjbvN1FvJexjYYSgiS5xzhEcMlWF?=
 =?us-ascii?Q?YutglsDT2oeUmTm7gE0XwXyXUZsnx3O7bsRYiRL40iyislXwAEdrmv5XON/c?=
 =?us-ascii?Q?9COP+D7FvTMuDZ2YVy2i6zHTUnoduJ+k9FlFXa/NZOqbSTKXxaKXAsVbokzD?=
 =?us-ascii?Q?zveuWbKSWmiBdQDMxuq7ySBCW5x3ywDQrunaP29Qif1P4W2TwSaUdOmcJq8v?=
 =?us-ascii?Q?VXSlQfwacg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d9b8dd0-9b88-4c77-62a7-08df5ce8c308
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 09:24:48.3821
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kXkh39bcZiKhYoz6Tlx9QBMpZGPL0eetcyP9dOcQO+Oc/+ii0iqVOirFGztYEsFVDkzjMzvcFVT6eFwH21r6Hrc0DxoL/floSm3eqQ3u7cI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB15134

Hi Geert,

Thanks for the feedback.

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 17 December 2026 19:31
> Subject: Re: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for RZ/=
T-family MSTP layout
>=20
> Hi Biju,
>=20
> On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > The RZ/T2H register layout is checked in several places to select the
> > MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the
> > dummy-read delay). RZ/T2N uses the same MSTPCR access scheme, so these
> > checks need to cover more than one layout.
> >
> > Add cpg_is_rzt_layout() and use it instead of open-coding "reg_layout
> > =3D=3D CLK_REG_LAYOUT_RZ_T2H". This is a preparatory change for RZ/T2N
> > support, with no functional change.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
>=20
> But I doubt you really need this, as mstpcr_for_rzt2h[] and mstpcr_for_rz=
t2n[] are basically the
> same, with different unused gaps.

There is a difference in number of mod clock[1] and also there are differen=
ce in entries between [2] and [3].


[1]
+	.mod_clks =3D r9a07g076_mod_clks,
+	.num_mod_clks =3D ARRAY_SIZE(r9a07g076_mod_clks),
+	.num_hw_mod_clks =3D 16 * 32,


[2]
+static const u16 mstpcr_for_rzt2n[] =3D {
+	RZT2H_MSTPCR(0, 0x300), /* MSTPCRA */
+	RZT2H_MSTPCR(0, 0x304), /* MSTPCRB */
+	RZT2H_MSTPCR(0, 0x308), /* MSTPCRC */
+	RZT2H_MSTPCR(0, 0x30c), /* MSTPCRD */
+	RZT2H_MSTPCR(0, 0x310), /* MSTPCRE */
+	0,
+	RZT2H_MSTPCR(1, 0x318), /* MSTPCRG */
+	RZT2H_MSTPCR(0, 0x31c), /* MSTPCRH */
+	RZT2H_MSTPCR(1, 0x320), /* MSTPCRI */
+	RZT2H_MSTPCR(0, 0x324), /* MSTPCRJ */
+	0,
+	RZT2H_MSTPCR(0, 0x32c), /* MSTPCRL */
+	RZT2H_MSTPCR(0, 0x330), /* MSTPCRM */
+	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
+	RZT2H_MSTPCR(0, 0x338), /* MSTPCRO */
+	RZT2H_MSTPCR(1, 0x33c), /* MSTPCRP */
+};
+

RZ/T2H.
[3]
static const u16 mstpcr_for_rzt2h[] =3D {
	RZT2H_MSTPCR(0, 0x300), /* MSTPCRA */
	RZT2H_MSTPCR(0, 0x304), /* MSTPCRB */
	RZT2H_MSTPCR(0, 0x308), /* MSTPCRC */
	RZT2H_MSTPCR(0, 0x30c),	/* MSTPCRD */
	RZT2H_MSTPCR(0, 0x310), /* MSTPCRE */
	0,
	RZT2H_MSTPCR(1, 0x318), /* MSTPCRG */
	0,
	RZT2H_MSTPCR(1, 0x320), /* MSTPCRI */
	RZT2H_MSTPCR(0, 0x324), /* MSTPCRJ */
	RZT2H_MSTPCR(0, 0x328), /* MSTPCRK */
	RZT2H_MSTPCR(0, 0x32c), /* MSTPCRL */
	RZT2H_MSTPCR(0, 0x330), /* MSTPCRM */
	RZT2H_MSTPCR(1, 0x334), /* MSTPCRN */
};

Cheers,
Biju
