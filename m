Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534982;
	b=F6RrYXxiBwDiv3bCfmrKr/Lf02/WS6LVztM4fHJAquwok+D36WfiJj8gwd+S4EAIGRli
	 OPhlTTlHtf4KLodkNB91Y8IZ+eLiYQwpPoQ17YsQB0ls6kxacEOu7j0pLiQEYYR0BOmOH
	 xvMMim0MrqWx3WmOPoq34YMNoZ4ZnqaQjQrfVT1Y42MfehesWY+npcF3bnrwcjOOTGk2m
	 QmUeDZuqWlB6LWXG8o2EJhqoXs8fvJGqWmTWDud+/TZHQ+iJ7X/FT9VLKAARXKAeOO8Od
	 XGHLOaFrq6F83paa5jENj0Z+l0ha21NyK/0nJYjz4rkUHxSk5bjiU64FKCOO5dyAyOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534982;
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
	bh=ZARMCXmx74E6uSIJ8x4vPDJOd9J/T/dVFyfLQVViT7I=;
	b=NrRYo6EH7rgbwGLw6+jAXc41YewcxnIy3yO5KUuZUahgAQfyA/9xUDRRwO2usTFn/Qh9
	 aNAXvh2YlfpnLIdSn1YhB9pr00Bqr07a4MPEu7WY1nVQtWLEFwxDC14eSUqJGTL/83Y/z
	 Ivj4U0TpOr1yjDqY9yLuz7pcDtp4CUXsOHDydatp+27GskT4bBazd1Aqvz0dXE/mJf8Mz
	 2DQyAdnqpQ+6leZeqxJdqA6XBQ41t6lCuG310J0EaQWrwZDfXVV52JmROzXNcLFW1BmIX
	 KOBFIPVD/OVAgnH06jDb1bGlda/SzQk9qkI5LzS3MHGkRruftIWNHojCs88BIkWy1jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=wRulXghO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010030.outbound.protection.outlook.com [52.101.228.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42AB606A689;
	Thu, 17 Dec 2026 19:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42AB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=wRulXghO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nKNBnIE4gPoFKkYLPMOiqPjEKtPcxdcwpKFM1yXIFLl09hAumLSMxuVmgzo41VAaWCO+vTC8mwrd3j1X3naZNOB/3+xkp3hWjIXzcqu02KCdfTdwlimLEKZjy/9nsj8g3w6QSPkCg0mhhCWySw0SPAt93DcIsx2Mjl3LIi2xFTJvIa4WLrpWvZYioI72BO/O63DLVXQ2y4fcJCp6X8l4IOSP9+GdLBU0vFkDn4yjAXrHy88nBUwuHX+2dvAKEZDIyOoO9O0BHtMHMY8iYoH5F/LOtOUCFd/GkdfkgHDzJQa72ZmfsZwlDWBxBeeYXViEEDX7TEt3zqmB4ao64RsMog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZARMCXmx74E6uSIJ8x4vPDJOd9J/T/dVFyfLQVViT7I=;
 b=NkOzQEWyffrlMf2G0QpmLY8DO5+f2winqEN1iekNmlfg6i07Zkb30o+2eWhlMTbSyCh9YONx5H0FAloUA+0AOBKF1sU8PH7LDiUcwPAh7JLNFNHCsC4Uy3aXUEN39Jb8aUE+//O8Gh2TpFtjMt42PH0MNUkP9S8QO9kKZMhVLa6g0AkRqkIGRt+lUHdkskyOc0Psdb56fQuG0ZF+hoBmWwpWuKFQQkBw+07/NwDM157v04LuSSKsNgknYGW5z5ehXIH8ACxH6SJldTpyJ1XPrljVcIkZvjkojIsaq4qnF/iX79Gy8i6lT+j/Z+BB0v7nxqcND9mPojVUCTMGzjC8ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZARMCXmx74E6uSIJ8x4vPDJOd9J/T/dVFyfLQVViT7I=;
 b=wRulXghOFh7BYLIsLLaODDUozhKYFbbym+M0qRawD0TJfiGvmbOMCDrBjW3tvP84kBljX/88X1FEQv6AUuyvriwO5NwESV8VF1TgwGySsFSkkk0k/FffP2zQDu+lAanSfK1aWqi5mhzEpwnHr/uqqKzzPYr3ylzyXgInEXE1k4I=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OSRPR01MB11489.jpnprd01.prod.outlook.com (2603:1096:604:231::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 19:16:08 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 19:16:07 +0000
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
Subject: RE: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
Thread-Topic: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
Thread-Index: AQHdhnlBZXJhhNJ6ZkCokbDCba8yS7dhpkWAgAACADA=
Date: Thu, 17 Dec 2026 19:16:07 +0000
Message-ID:
 <TYYPR01MB66034FAF50443D394461BA24865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
 <50838d42-e541-40ec-a9b3-c96b4269eda0@app.fastmail.com>
In-Reply-To: <50838d42-e541-40ec-a9b3-c96b4269eda0@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OSRPR01MB11489:EE_
x-ms-office365-filtering-correlation-id: e233e40e-6e8c-4b40-8d5f-08df5c72340a
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|38070700021|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 6/0PqC15L3rpp4QcVbqKEZ8ajPuER1XwglD9Gla2xIE2Ch4Nle4Jw/pMlEjbi0TToR+JPqD3XjeDOHDjADXXCKx22ptxvrq3cIegLl+J1OwGxzUHdr0fLiWArnNcLHZXLRYCb4hTvJ50qceT4Fl/qKIViUfm8Bang9RonFDO+DSkkq5A8F5OmR4ed+MYzS9v9Yt3OQ1L8Se5XA1krLtn4DStMDdswFEIEBSBz3WRwQW9eihHVUag8baAVwmHkkUqomB+vLgDDh0wOaJUM55KtrqAa32jMZNZ4uo23PZJqRXWdlTP8lE899Yk8vE5xhAB3KkY6toCatk4OxSOoVilLh0gKZEdYujOzOSoOxbGFbFj0dSXtKTc9PxQdp+c1F84tUcP7gh6XyAJPq7hSYtzptBTgoNpYANX+aWwTIPBpaOF7f0ZKmqcutpy5LsN1r6LBruz5Xy5YJPLIyHD2VKOd4/BKrm6u0IsmQkOfbS9SY/1pchH7BVTcWmizBVkuqPUC2/8Zkv6KjE2Kpi+YWOFCRCzSdCfL5R8EOZ+ZVvDk+Db1EnDs3g3TIcHcsGVR0/jWS8oXAhdEkMp2VQOuX/bkZlEghcOsOmUReYwpILMzXyNoaYCj0ff4j08OUq4s/PNABXni9Up3xPYbMsZRM3AkDHMpMBbHp0Gm4MeIypeSVvBuKXhSro9eFIqMht6ZWq81WcgbBYgJussNxWfoefIzfYaCU2bMNcCW1A7bXvPm34=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?yldqOEe+dv2KMx6XZ2D0gudwGIvZ2bfzGpSBoAE/RM5Io8Qyr2eACAxEDjkH?=
 =?us-ascii?Q?ycdq7Q9rSWFqx//dbRydqW+vRt9h5k57cpa/z5M4G2yPm3rv2eAEZ/BQFhGG?=
 =?us-ascii?Q?5jdYv+iq23fosUs/haaja4F449RExPy4VKlA874Oi52u9rJytXEeObqjSqet?=
 =?us-ascii?Q?ln0knrEiI4QxsZbm/FwksosCts+pRE3wutlU6a6Oo3191veIHHmfmSUbmB1u?=
 =?us-ascii?Q?shA2zVKWNcMicTy32MWAtI0RRo0LmyR9ebwDmr9BcUnzODC/UBFMnCsP54dP?=
 =?us-ascii?Q?DQbYs1aZUuPU4ic/LI7feoXew8RiBC5QCRTDCYbmcEsIlotcQEs+KpVC4r+n?=
 =?us-ascii?Q?EdpvgbUtmZrHPEUNdni7ZKxpb9n+aWwpofFT1l3I835qMPQgsxmftBXvwNO+?=
 =?us-ascii?Q?PoyBKexTYGoD0R4aBno02EC8M7e8s4A2O+NeTC5iuVfGRR0ex7yVR1fz4mUx?=
 =?us-ascii?Q?9gkbRcXFomMfrfNkuZ3orK7I1Ii2uNWFOMxjGRl/kjFP5+3tDQQLH1EugkJw?=
 =?us-ascii?Q?1OgXg7GvWul3Tc4wHulQtZJaxR0kubZCwOIDt5lssKU4bcePdpKOt34ZPCo9?=
 =?us-ascii?Q?B7Ep96Wj8bqSqaN1YFi5NmFvYCCoWVPO8KCyLShC0by3nz8WkqTUhkrOJwLv?=
 =?us-ascii?Q?yLoBje2Lb4ZL9c+U9SEz9UaGL2t1BHTkqhjtVU8eF+s3rGpF759PgSPKWSJ7?=
 =?us-ascii?Q?y1G1W7mdrltH726ZOv3ATdqcEbsjWknqj9IFlg3a3VLQp9nlfXRQ+tHH0RQh?=
 =?us-ascii?Q?d1eJRyRAAYW3XgGt9GfFqqFB43vn8u9tcINVmk7IG9cF1Q15OAfODLt+YlPs?=
 =?us-ascii?Q?pHmcDKJfZir5oGDGMIEt0nkHfq0fpFg9D4+5puLCca09rJFbdkeMIvCGJn1V?=
 =?us-ascii?Q?TRjJJgBrAkwqGASm0oV5sjN7gO65kMjAVWdmP0Pjz6sZSscBeHb197HOoMg9?=
 =?us-ascii?Q?KmybEygwBvNPl+G3RfMFKwD+uGqeRsQSf+I+wX2tmfRWWma05BTqumSKMnye?=
 =?us-ascii?Q?b4WH8nuorhVmbwId7ckFoOpNuU/5zrhQHPZhUagyrPrZQVuwLAPgkA73bgip?=
 =?us-ascii?Q?jwpcQyY2Hq1tjI2OFn+nTXrPrIK0BfBXVR8SfqEipMSFeQFoZoHsh93x05zz?=
 =?us-ascii?Q?Vz6Ndturx3VtjUktdPbC6x3XtgIqMYLOPBJO3WBmRqBoGWIHvZ0YP1I7X6I6?=
 =?us-ascii?Q?ikm4IH0g8l8EjmH2d9/YxnFESlpPLdXwEx8I832tbY5jUhFYVlPS3wbitUZb?=
 =?us-ascii?Q?8/4y4G6aCdW9sYUdNfXGAV6mDXjl9F23Ts2BVfSm48qb2LwOSJTb6ShkXr9T?=
 =?us-ascii?Q?JWqM5UclQbNWR0b2ldTkDsyh2uwEgzaZDmKpbTR0eJr9M2e43cAqljazkolJ?=
 =?us-ascii?Q?9gwq7DFrlatqr+5kQTjgig4d7PDTK8l52YvcBrDbQXpUDMUtsgmHVgnV6yPi?=
 =?us-ascii?Q?sq9091M3bl6xNPj30Z7sxYKQs3/ZzBLcafE4TkYFwyFLkrxCVLvhxU+oy/D/?=
 =?us-ascii?Q?ZtV9rtyxdInR95uRktJ93rS9VHt5MEbVqpHC23CvzwrcZcg0U0fxo9wrCzUw?=
 =?us-ascii?Q?gPuauOUI5+QYZqceS6b86OPKGEDUG9T/h+YvRN3mb/SS6wBp7OETTI5Kh7EK?=
 =?us-ascii?Q?9IjeTjgZFqH1NU1+rPRjJ8zQzKEdMpUmRK1vZ/NS/KLhLotF96t1bFZwNRiC?=
 =?us-ascii?Q?9bYcY132Tid586ntZJxoTp4Mfflsp8zg1BDc+kx4Nq8drcIczUvj5hIyqMcY?=
 =?us-ascii?Q?Iffu03lV6Q=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e233e40e-6e8c-4b40-8d5f-08df5c72340a
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 19:16:07.8953
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GsTIJGeXvI1K4GY4nWtmHZupvK9TyitCIJubuLUK/eWZKVA8kRUNTCuDkQr/Shm6ItUdM3qy35Nus+rlaSX36NbRFy1s+n32lTy/ta1ffak=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSRPR01MB11489

Hi Geert,

Thanks for the feedback.

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 17 December 2026 19:06
> Subject: Re: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config opti=
on
>=20
> Hi Biju,
>=20
> On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
> > support for the Renesas RZ/T2N SoC.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Thanks for your patch!
>=20
> > --- a/drivers/soc/renesas/Kconfig
> > +++ b/drivers/soc/renesas/Kconfig
> > @@ -390,6 +390,12 @@ config ARCH_R9A07G054
> >  	help
> >  	  This enables support for the Renesas RZ/V2L SoC variants.
> >
> > +config ARCH_R9A07G076
> > +	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
> > +	default y if ARCH_RENESAS
>=20
> Probably you want
>=20
>     select PM
>     select PM_GENERIC_DOMAINS
>=20
> too?
OK.

> I see a few other SoCs are also missing that, and don't get it through a =
family-specific symbol
> like e.g. ARCH_RZG2L.


Will create a separate patch for fixing T2H and N2H.

Cheers,
Biju
