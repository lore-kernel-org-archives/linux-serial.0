Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696902;
	b=HrwJVyAEIlmAtzVtlJoLEDSaenwdOVCTjUUHwUkaiYaS1pxV3e5aFAFKHSN+dUMVaj9M
	 svfpsjtMIMlN9Z8VAFEE2LBOGN6VfH/C8A/ntmA1sRLX7Y8nM7afB1OcdVafhp9ihVoKs
	 DiBLgvI0lpSsx5Oy2xB2SGOJTNdTXWAcCoOnN8XpOzx1ikepOErUZEfLcNrhnd9kIMfyC
	 c5DenBFIADjkB8drwTceRG99L9WkRHMb8/I3MxSztRM5nkY+RJUzNYz0Kf/i7fwDomW0l
	 T31dC1fO6VTE8z6SDIx9G1sCnt8nYxVxCgatGoznlfhjWqEv+pRUnFLaZauUpiqNk3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696902;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=0vASLruM6LVQK574JYSb329sZSpmVxZ4AWmSt2Aj1nU=;
	b=H5br0anUK9FtCVOyGbIaz8j7dGyHK91lV3i1PrcyyEPl77MfWO60Jr2bauhLuPOlZW8P
	 2oA1sVzeTgwiYAjqa7RcmlBMaunF+l1s+pRoBcCAAjX4BjnxqvOhs6hZOFccGu8qOHfvF
	 ecFWAoakPtRYeWl37LfLKYcZWJUn7bsAGk2V2ioX8+Gns60D1fglB4EZr3L54lfeTx0Oy
	 dPEpEmh7H3wxm4GoJ2qXbRRsAsw7HTR/xPO6G/xq7K8ICfhb4xmZjRH3qm7nwdvRh/hKr
	 fw68Yo8MXu7nNO/kr4qTqnyMFVOAjQIkSBkC/UXj+39rfd1VW7swXthNVjsLbn1yqMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=SsnfbPE0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.57
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011057.outbound.protection.outlook.com [52.101.65.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A228B606A32D;
	Tue,  8 Dec 2026 02:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A228B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=SsnfbPE0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rhQwfiVpHug/NZyljn+Kc3/6aNlDskqBQwPIOtAwogvaeGJVoG4dDr65Oz5SAe4XvoonGtNp0kL37TqTL2Fq9HEGO/L2vnfgKRHQPhWedxNzZcBPfSRR+yuhVCH80ABs0IWSNRstHUjPN6ZELKpejrG1C2eeerm3LuAFJNBLFlXFN6Ww8En9j5aKJXSmEIFiHAEqkHWcWlh+vtjPBWVZ47so30rXT+ehvxRX8Hv2xd4NUb1T4aBfx+RUuBi/JbXbzNTxLrnnLuw6I/kU5s9ZG6pvZ9fN/H+SSW2IvpN60iiGSxAsDUplQxBt20b8ITac4SrgoCfWLTXb+I3hQObn+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0vASLruM6LVQK574JYSb329sZSpmVxZ4AWmSt2Aj1nU=;
 b=XKLsdzDIGYTh0HN6uivdR17p1YQd/0dGLYMOBqrBZwetJNAN+xdqm38u+RlDFeHRCNdhkVhHugvhqeqARQXhkeZh3Fqv/2qgWpzTf4URGNCgbw+z4HlRd/6yKyVuFL112jhNMilCXDNbNz9Wo7V2RQVoaN9CdHha7qpuP14wNDSrFIpUFHOOvgTagTIsMRiUnK1bEYcsv3Pe4NY44Ye6zyAwCrhD7E8/L2Hmg8x0aiAzGDArqa7mxhiE7j5kfyFqbdRo/Wd5dCAUYYLq66eNQcrJXmRmbEYGto3M3EW4wB2c9g9r9JqV89PmdMX7Ia5ARoUR8sONtuXVowR3UsH4Wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0vASLruM6LVQK574JYSb329sZSpmVxZ4AWmSt2Aj1nU=;
 b=SsnfbPE0HZPXwYK9+tuDVMTcDaEa1bGdw0MdiDpnHRotx6nnUdhiS2XQQK7qBETY9LtbQraaX6VjdhSn9tm7GqT7KXzC8QeGZBjaN+dAGRqo+cWRZPZr8DT1BCaC/Aw8iCrZGTdwYNDCTXq0MjL/txclqp/bSp49KrQ9hWDeThYEnQ25h/bzbIv45WUsRZxvHRgcDRgdpg2fidowZPNQv4VA8jv8jw31yUQIDyo/2sGiXA9FnueYnRSfArpQaWOIxXm2S4N2i7LekkBWExodTBGCMaLW9XerWSIDUO7w+MIh00AQZYsgKx6smcqFWKqeux1IAFP/Rvt8pKnsJuLdOw==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by GV2PR04MB11799.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 02:28:16 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%6]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 02:28:16 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: Lee Jones <lee@kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Michael
 Walle <michael@walle.cc>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-serial@vger.kernel.org"
	<linux-serial@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 07/10] serial: fsl_lpuart: Clear DMA channel pointers in
 lpuart_dma_shutdown()
Thread-Topic: [PATCH 07/10] serial: fsl_lpuart: Clear DMA channel pointers in
 lpuart_dma_shutdown()
Thread-Index: AQHdhmxwMh1amTzX00KUMDuAM/P2oLdSacOw
Date: Tue, 8 Dec 2026 02:28:16 +0000
Message-ID:
 <AMBPR04MB484752719E8BE90DBE79E3DA3D92562@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261207165913.619240-1-lee@kernel.org>
 <20261207165913.619240-8-lee@kernel.org>
In-Reply-To: <20261207165913.619240-8-lee@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|GV2PR04MB11799:EE_
x-ms-publictraffictype: Email
client-request-id: c18133a4-ed0c-4356-8b77-a20ee09293c2
request-id: 7277ca09-63c3-4d69-961e-08df54d2ea91
x-ms-office365-filtering-correlation-id: 7277ca09-63c3-4d69-961e-08df54d2ea91
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|19092799006|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261026135527099003|261026121527099003|261021121427099003|261021133027099003|261021123027099003|261022115727099003|261021135927099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261022113327099003|261021130227099003|261026130827099003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|4143699003|11063799006|4133799003;
x-microsoft-antispam-message-info:
 tA8EECurFAJ9hmpaEAv5QjRTYB/KK1zKyLAJRDazPmtMJRd5ipJC6HBV5UMdxqSOcnWy9Q5gTmkLSkTmxYlXbQ5kj973aEFlxt0wjakUus+1CER44Hnq4RYrQg9F8pmajMk6aLRA2CyMZ98mxg8JrC4c4Pb3PRiSOszPrmt8gCdqujwfd7CZgete93Y6rNY/5MYW5key6CHk+w80xFVosBGjAV3/LzdH8rw6zZoL0cjFzUbCQm/meL458Reyhyt4LJVcOlwdIBurlEcKd8l8Ny/Ovw/SMqEeXRkoxjAOE0W/nc0LgG7Cod/nWKEvbmLZxczAnvNz0/1A+JX6hD9mMQk5IGhiPTqxWyMdJccl/mtskCC1dtXpfWF+QSkd8XY+uSb4obhjopKQs8baTHZrfWeFKBpO9rqBDpOAsjw47HX8g7Yrtlglcgnhpullcu7qgvPsai+Gbm+eK4HeDKpM9t0wfRihQ0wDFCCYDzRg7PyJXZ+Ws0yAVv55oarXYrX6eRo7ZHXdOiFbOF1HmDcud86dKIMF7Yh/X8cZIC6mDFSbKDPWCUFJsNcsRxAOj+amjM+i7/ns4Nua/WRRs17V/dkJfvpCCfIq89W8htmM0U0+JTzwRZeuQ/GaWPxYs4Z04ZkjSQf//WexiyAO/xbSP3N1R0XPLnFk/k/21opixdU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(19092799006)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261026121527099003)(261021121427099003)(261021133027099003)(261021123027099003)(261022115727099003)(261021135927099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021130227099003)(261026130827099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(4143699003)(11063799006)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?FcEczCM7VxtxEv9gbhcA8tPyfTzuAO8q+n/zXYqU3m4Y6w+gRdax953/QOvw?=
 =?us-ascii?Q?uuDJpiKtEVxi8LekKnp15oxFUevROGknhXtlPFdg2un5USudpNJMYlgZPLQj?=
 =?us-ascii?Q?dFwZdS5JWc4WvtZvGfqB6UYonXi2tD03bYuNGkaggxW9JInCxKN7jHVTEBuI?=
 =?us-ascii?Q?n/n2o0WiqFwa7zvjJTSZVSdqzNBWSi2l4L3KbZCkb/wmSPGWxh4KkaJ2tNPp?=
 =?us-ascii?Q?rrLrVhGw98zwz145FpSoIs8++LHL5fwIOI3SQ6ObAiYDYSCntFqH7Gpbcndd?=
 =?us-ascii?Q?22l9TayXWoWGTWgJW8HzYzekBvFUjVISTFZj8Mu/wmay5ABsmfhXKO5MR1Mi?=
 =?us-ascii?Q?Ta9ckVOjO0w9WDI9Mh4RsjfD8JmGxK+hEDiCG/5EaoqcWUnnpytGix3IAoRr?=
 =?us-ascii?Q?3+5KkW7tZq8EEJSjglUFnSa3t1tUM5E7xFYTQLqtz6Yv+0z0HRSQ+FA+8zUM?=
 =?us-ascii?Q?YLuq3is9yEJZjqrDipEdhE1d6VgdqzV/K6k4D0MHO/BiXwRha3PTsFI0tG+Z?=
 =?us-ascii?Q?r7VNXEnNson+hx83LuPj+yPZ6wUJ0zq/9qnAM0HO2H82WiTVKTvch83PLzuI?=
 =?us-ascii?Q?cg2T50mJIeIWKFr4KIRbBYv3zOkhAccVZF3dw8rTPVXWRHwTv94EygYR/9HV?=
 =?us-ascii?Q?6GjqWREcpF4LY45kacByZR/VYDsqpNq8Gj6RaUuY/gYMQHShVq5sEvmUg1u4?=
 =?us-ascii?Q?KDmqJrt36uskusjFmTSaTJNq9e3LSGpxCO1053mrtqQJBXYEZHFfPrnaBotS?=
 =?us-ascii?Q?JAQY6ZCIH4Q8WhC+kglu4XJ6GFUSGkh3ZX1zLfOX4joc6vSluZEmHWCRkjv2?=
 =?us-ascii?Q?5T/AHPI6jBQdHfT/P3KLxadiGURE4iQDvUHT03UqXlB532AL9D2/b9LMJYxV?=
 =?us-ascii?Q?5RxpEkNk2yNmMgc7TMwoVOjZKyFyTmo/V6gXUvmnRYSNeDAGTqBQer+NUuny?=
 =?us-ascii?Q?NhTXAmTqexCee0vjnz+1YjLbyipHU0SL5S23MDP83iYwzz2/grZ0taBhz5tN?=
 =?us-ascii?Q?nRJfjgnzNeBIfXVIJ0f58Yzi5KPW/NyxJ2oDl6DXDZX+7xKmHWHT1O0vmUrU?=
 =?us-ascii?Q?RazZVDMyxxGkksqRBb6tZfRjcI6R8KI7uVfT+GFpp3dIl+VV3L/eYQldsTbG?=
 =?us-ascii?Q?jrAaQ/rS5UAs2QPn8EOoL1Pmy67ECU5PR5XaNL5DHNjYPVZlPIiGurUk8DG/?=
 =?us-ascii?Q?73gK+TyUSkQIuwOKZ+Bb64ThlPOqa1oYL8eEmskme88s8DayUsa/se6fnVro?=
 =?us-ascii?Q?2L7MAKRIDdvhjagIVA6whTukOz854ent3f2TvUVAg/j4i0E8sBKpJRy1Dl4H?=
 =?us-ascii?Q?B21RMNG5X0Ip2C4R/4Osl4Ciqko9G+/m14pQYwPstIAW0RJI5Q2qbYyXRs3Q?=
 =?us-ascii?Q?TPWFWvUTdKElRbQf+duZ8/jwASi9fWybqNlg+sI1M0Voa//iJzl0YEupIPHi?=
 =?us-ascii?Q?OcEm6jFBWh/FP2mZLrLQubqS1EEG7H7PXZkoc7YJDsaMkWdJaIizghQQ74WR?=
 =?us-ascii?Q?VRMbboMgs5VRzxXN31nQYAkTfmutLfSSGSJ7NZSAJvHyz4Rto7uxyluQUrfF?=
 =?us-ascii?Q?ke8mgk7vujIgKjStgXD+IprlngjQ43hBi4oramMB8vLv2mZOFZDet0Y8G8iB?=
 =?us-ascii?Q?UHkQg6XYOB9xIczNllVoLqQHLV6uUt36o8shRawWcHrMBmcnLu1rQQEc8OAw?=
 =?us-ascii?Q?BcXOrGyqFE4sqrAzK1zYJ11nmi8mcttrl1KhtBQ5VTdInBhb?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB484752.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7277ca09-63c3-4d69-961e-08df54d2ea91
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 02:28:16.4891
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 803ugyA+POuGI5tbVNUET/ZKM/G9x+5Te/uD4m/Xa5sX7zuR0X555pEDGxYuXP83QpdFBM/mbQAgeOhPlgp0GA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11799

> Subject: [PATCH 07/10] serial: fsl_lpuart: Clear DMA channel pointers in
> lpuart_dma_shutdown()
>=20
> lpuart_dma_shutdown() releases sport->dma_tx_chan and
> sport->dma_rx_chan via dma_release_channel() without clearing the
> pointers.  A subsequent lpuart_remove() or second shutdown sees non-NULL
> pointers and calls dma_release_channel() a second time on already release=
d
> channels.
>=20
> Set sport->dma_tx_chan and sport->dma_rx_chan to NULL after releasing
> them.

Hi Lee,
The same fix has been submitted to upstream last week.
https://lore.kernel.org/all/20261127011317.4d10af6e584b.fsl-lpuart@gmail.co=
m/

Best Regards
Sherry
>=20
> Fixes: 159381df1442 ("tty: serial: fsl_lpuart: fix DMA operation when usi=
ng
> IOMMU")
> Closes:
> https://eur01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fsashi=
ko
> .dev%2F%23%2Fbug%2Flinux-4b237987-ed3a-4504-92ea-
> 6f92bae6e727&data=3D05%7C02%7Csherry.sun%40nxp.com%7C3c13bfb5f04d4
> ce009d808df548390d6%7C686ea1d3bc2b4c6fa92cd99c5c301635%7C0%7C0%
> 7C639322596188402152%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGki
> OnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoy
> fQ%3D%3D%7C0%7C%7C%7C&sdata=3DXt%2BSBJqVhcMecQLM8OUxBySAHgLK
> mgH5AynlYDt5KqU%3D&reserved=3D0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/tty/serial/fsl_lpuart.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpu=
art.c index
> cd2575a3aef7..cc02ec507386 100644
> --- a/drivers/tty/serial/fsl_lpuart.c
> +++ b/drivers/tty/serial/fsl_lpuart.c
> @@ -1934,10 +1934,14 @@ static void lpuart_dma_shutdown(struct
> lpuart_port *sport)
>  		sport->lpuart_dma_tx_use =3D false;
>  	}
>=20
> -	if (sport->dma_tx_chan)
> +	if (sport->dma_tx_chan) {
>  		dma_release_channel(sport->dma_tx_chan);
> -	if (sport->dma_rx_chan)
> +		sport->dma_tx_chan =3D NULL;
> +	}
> +	if (sport->dma_rx_chan) {
>  		dma_release_channel(sport->dma_rx_chan);
> +		sport->dma_rx_chan =3D NULL;
> +	}
>  }
>=20
>  static void lpuart_shutdown(struct uart_port *port)
> --
> 2.56.1.915.g69d5ec7298-goog
>=20

