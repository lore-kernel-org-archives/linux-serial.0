Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092018;
	b=2RXO5FaMT7pVI7gn/jCCC7o86iF64d7SIQ23kgrUcHeT8uCmcEmJIPlZMX/pGqFXpzBi
	 oVnv4OHyB5f1eYKZP/SvKrqj9ESUzxidT/PQq5itMj5zpB+sCWlJun8GqTmD8ygj2Y4TW
	 lq8UmcAZnhitqmLD7bIpfC8YmvZ+EmGrq7LM3sjIJhkX/8pg0Ak9DCIqvQrB1C4cWnXeD
	 L9EQtCOLRIzNdrTcxx7ZrtG2w5K82abEyi0BT3EOLHR9KoI14w9kMam2ldNF1R682nCu7
	 UocnbpC4Xx7XHErMyhckzJb83dRSCx3aFTkBDNTo0L+/kUbUjq2QcXLENnTn3u8NlMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092018;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=NEaZ8zh2v/Rj9zXUnCYUpdXcDSOAaWpry14Klas6mVs=;
	b=G+SqKABN4CCQIo2VdJ+3Wpq3QC5RAsiH4D9vhgtADSQfauS0UaWmxJa87LWk+YBUP3MM
	 X+LScbqM6d7KXu4FPaDGd56SpifYJI4Cu2Lo8Zj3G3VZNTHcNMF2lDX2drs79sP4Bu+gN
	 Tx9eqaEPAz3HqyAUl5W+SqUb5diPW2Slf+jfesMBNbi67q0kAalaUXvn5504qmRIAeHcz
	 psnTOLMNGcxnj1TWAmYWNPJmmWMOOhpY0Nm2v15l69OIeqaeQ/SeE9QkR58k5YqHY9IDE
	 PFJRSyp9kSJ6GiMNi25Dx1+U5A46bQ2JGE0F08ykk5+NrjhTw/A/NPFWdvbSK8H13eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XmbZHYow;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010017.outbound.protection.outlook.com [52.101.69.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A524E606A320;
	Tue,  1 Dec 2026 02:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A524E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XmbZHYow
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m7bcnlUAqJO9mahM3rKmdFB8Wj1SFJOJJg5vAxqFZyDPUuPdaPia8sEItNeYCL1cxcvtDehhSzIugiy5a7GIYPLadQtkYWbg7EhTnptkUR6Q+Opg4f89PYwueMp7oar3l6ISLkUi5KDpRbs0+UuHzE+wwCZAfZIjU3B3fqiviU2vwlvZljil2jZOEDToHOzHG8lJros6yDwf/On0XzG9PuPCzpopZKKMLpsOkiUYSY52h6ujOQTuWg5WgMrRCwxCYA/rimLUPq2EgbhUAnzrPGJFGr+9+9Jl9LqZylL62BTqBgNMt9VXKCdF61BWJ/10PQlb+ASaSEOFZCiJrwPoqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NEaZ8zh2v/Rj9zXUnCYUpdXcDSOAaWpry14Klas6mVs=;
 b=H9E+7QrCk6bpAyI3EupTEa5xRBDKkF4SwaiLcsqKbtLN+kpAM99y2WUtD491CNI+BBgphv4km0R8Lo/cSsBYQuEDk2beNDrQ/09M+0FKp9TpL9GmxWMNTUygrtqH3ghMfweeDJLIU/acnYPuZoQz8qQFWV3uCWMbu6ZkJQtXe7sT2zcOFKtn5e19eVy8mn7Rz1zpEdQNRI2NDxW7VgQDZj4JIoVybpXGu2OEWTGvOAEj1AfJEZBQ0Du4+AsXW5H3bLtXIT0JUdiEvJs9aHI+jdy9hEon14L+3oDvB1jF9tHzmKz+d29IneN6oT7eH0EK0lMQWWymLY+7+OSqSai4Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NEaZ8zh2v/Rj9zXUnCYUpdXcDSOAaWpry14Klas6mVs=;
 b=XmbZHYowj9O4rSCqmG/MzIARHwRvGi69ONZ9A0APGOqbaTqZK1Joq2i1IlknWmB1lKVz/VY1buGGtVDQ+UljNZ1wXfzvahqPZS+ZrjJ63D/7pca1ptHBVQRlxcHmnPjZFm4WU9wlKTHPj7bNKw7Im0bTX0aJmadvr6xsjA7yuv1y52PXbgwGQYEXRfHSSizTesXly5sc9Bq2lcAAul/mQHD/YHBRxP4mP8kiaMe7rmfv2+tILnAlDdwXJGn9QXoyYrnE6M6IEZideJ5++qBvG8WmneDd9dpSqWyJ5gu/VaviNi1J2RSb+5c1lBAXlApthqzpMJP1WjJ/PqNSEpN5HA==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by AS8PR04MB9061.eurprd04.prod.outlook.com
 (2603:10a6:20b:444::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:26:54 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:26:54 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: Yige Jiang <yigejiang86@gmail.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
CC: "linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Michael Walle
	<michael@walle.cc>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH] tty: serial: fsl_lpuart: avoid releasing DMA channels
 twice
Thread-Topic: [PATCH] tty: serial: fsl_lpuart: avoid releasing DMA channels
 twice
Thread-Index: AQHdgB7vsx53t57lXEmPhyuFmhzjXLdHdkTg
Date: Tue, 1 Dec 2026 02:26:54 +0000
Message-ID:
 <AMBPR04MB48475278C2E7BF6100E0BD6F11924D2@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261127011317.4d10af6e584b.fsl-lpuart@gmail.com>
In-Reply-To: <20261127011317.4d10af6e584b.fsl-lpuart@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|AS8PR04MB9061:EE_
x-ms-office365-filtering-correlation-id: ca2e1581-1655-4002-1b96-08df4f5290da
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|376014|6133799003|261009223027099003|261009221227099003|18002099003|22082099003|56012099006|10067099003|11063799006|261102123227099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 F/qtrriLSbOg6b4VmwZEXquDhMHzEzAK/AW6GLaPA9NyBzBb6IoJs0eeBOxlFOEa9Ca1+PeIPDlzzp+Wme8Y5DSK9XidyBoXOdp/aIJiex/mUUGZls0h6BHdsmLK10Xadxe6nToP7i6wUjTkAhci/2MUth71XJCdKNxm3GjjpPgD4jZheo52WFosz7QIQWwTxwJSwJZOziyoIe5NlbwppdVpYSdCI7mTUXprc7u16ZfF4gM7VygZG4hxv5Co8hcqZvqBB0T3JfSB72KaXW3xyvy0xFzCT5thvIOPXUgg3NDik/KKgZeupmMFNDvRxa6FChbtMda4qF0Cb4625Wy37Qxmjs42ewYxDs6sA2mhCG0L3sNlBZonWrvUZiGH+4xkeuHGoN1ImNA8m3HN73+HlVPMI/JrWM2IewFq16hOqf/WOtBj3+pnebMIMkLRBdPSHt0INENfjHXo1nEPY3olFdJTMxpicEXOnsWjL+BfNZdtCGdFEoTTI8EfSx4SqbmkZw/n/95V2jqQubbmXIwwWCiLcmkc6/XLnsI7/avsZ0ITeMUsU9g6eLTg5Iq0EkD5hVmx5Emagh+iSo/Op6VRmSTtMeumTpwjQdyhjMK07BjzG+OOLxgCzlTNvSAgouj7dFP+miVCVl/G7LVtZ7+D/FQzVOt5YSwfncuTbjBHHgqu69FN3/ZyNz/1BFqMh/mKp7ls1Y1UihlKgU1+CRizVWk96aPEzU+3BGvVncVdHcE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMBPR04MB484752.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(6133799003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Dp80qELXiqCE+SBNj80Mxg0rUItGtuBIXLzDcIfly5m9XkA9PeTPcQ1+9YBS?=
 =?us-ascii?Q?x96jsWsdE6BxMuBf4XEHkaTLlot05stEjMMnA7o4aoHjVznAcDmBX1Fz27hS?=
 =?us-ascii?Q?DLy252Pyu/GtqeEMT+a+UAZsUoLK/qLSg3bCRwNBS3JEeAmwJeZW9pepWTTj?=
 =?us-ascii?Q?4OCuAxiZTnSVyhjyvPignh2bJ39YaHuDJ5xgJKQ0dUUlCVer73aHs6zfrt8z?=
 =?us-ascii?Q?yTdGAdJY9B0UFuwXqRuCcNkPkFfBoHXpOoryVFvnjdpERs7ON1DpbxkzQGO0?=
 =?us-ascii?Q?JmcJzsau+DPsIhcB8wcP1+O6iwbE2ex+sskvHV6hdXy/VEE9ZMWsk0Hvd/gt?=
 =?us-ascii?Q?0z30vXPQaZrcL8MQjy5CYttiRfUquFi479nVlbTHZN4m7Z9mj1Mil7Uiwe9L?=
 =?us-ascii?Q?W39tfDfdeKdX2ha4p/Be2TUtKakH5BMeG27Uf+xcf+9iRvD1UtG82BBBzqNk?=
 =?us-ascii?Q?X+UjZg1C1qcbR3NSd/Bh3V5qYIMsD44CqpRpDy349fH2jResZarN56AL9oZx?=
 =?us-ascii?Q?CB9pESZP1OhzxSU/XSfdSgpjTxakbyP1999g2J3gxKb01hVCh9viI1PHADc/?=
 =?us-ascii?Q?wm5rx6w0d065e8ORxAsen6R+zaSIf1q1ILeDJ8UTMyeQgv0H16f07LEY2Aql?=
 =?us-ascii?Q?xraAgzXByGtka6ABpPGLqnrPFFrdT46AYjrjeVYsbrEJOkqjIBPTzv3bnPtC?=
 =?us-ascii?Q?cV6JMzxjLTYVnF6CnpIITKHuOPdDcbAGo9jMOAlEP7L6OqqsEzEN0xif4TUC?=
 =?us-ascii?Q?6k52fBrUuU5YRJdCKk0tKookBE9bTf7aspPUf75K3cKKn4EajDvgxqeBtHfr?=
 =?us-ascii?Q?Iop8p+eWIXXPTavSZdLbLYGHTcJAh96prCl7SmXgHmpHQEnHAwf1oyTAM9dM?=
 =?us-ascii?Q?WIBLF+C6MTS2j6sfhdrQJGEBNF9OGVKu8cJLrJRl+rmF0pTwPxygKpBh8m6B?=
 =?us-ascii?Q?8MbEMbcMoGCaZ2CpbeTTvawug+YkjRTK4jq8WaaS+Wm9VMuun6YO8RPHDmPk?=
 =?us-ascii?Q?wEUirh2zodrDiE2SlErb0TEqR5JxtaWTiV/bp0Y9L0m94ZXSpYx3PzCEiF1u?=
 =?us-ascii?Q?y3NWgJbvzawjVIpi/eO8fIljoJJAbd6DUOjANbiid7kV1eLjo6vDqev9/9Ym?=
 =?us-ascii?Q?Z+DC2i1AL3LcPoC74OgvQeii63qcnYnqNORN75HtNAnc4OTQb9G3xYUh2EIp?=
 =?us-ascii?Q?Dh9YJwZCth56BEMOSQbZNRmnuO/Myf9PIP9dZOvGK2sg0MiEG/0pAHZ7GhzR?=
 =?us-ascii?Q?1Ia0zdhxpgMoFHVvHS2hkXd2CMXVObh+tUNz3ugQMVGpqYD8CBzYh/a2/KNV?=
 =?us-ascii?Q?oUnLa/SjdG4JyuSiSKCK63Xr/XF8aQ+kTe5lYv2TM82yRYWqhJVqbY3QDv9I?=
 =?us-ascii?Q?G5wTVejDczt0qP7KXNyy/hnJObM4cAYXokmo70VIWQNHda5JL49qBt3kJWwf?=
 =?us-ascii?Q?aZS5vqy/5bdBtbE00fhK4oN+Q48SLiqgRWw+N1H3jOXIoCsE2Dw8sDdVvc/E?=
 =?us-ascii?Q?aEdx0uJKiPPTjC/bGTee9dSdaW9OJpKpwaQtKmyDTVghb8KQil3waJ42Mz78?=
 =?us-ascii?Q?tBV4nFKoY7gsrL1zWAxMBP8n28lBpNQNjOUDb/xji3LKJPFhAm05gx+6P17b?=
 =?us-ascii?Q?OHNDOirzq1WgiQ7ZXw7c/jrO4O6fRQV0e9gx995xVnxCRCfQ0ypTAWxSZ5GO?=
 =?us-ascii?Q?mLcjfG74aRI9M6V13lldbJ71x+E0UCAVYLjgNpds6u/Znljh?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ca2e1581-1655-4002-1b96-08df4f5290da
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:26:54.5747
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PaPyKIoWR3Zhoc0tdN1d+XR3lbVHngb3f2QOTniPO6Bvxlxmzn4cIf5qXF9FviPIPph3JtIpQT4uYlz70LKtrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9061

> Subject: [PATCH] tty: serial: fsl_lpuart: avoid releasing DMA channels tw=
ice
>=20
> lpuart_dma_shutdown() releases the TX and RX DMA channels but leaves
> their pointers set. If the device is removed after port shutdown,
> lpuart_remove() passes the same channels to dma_release_channel() again.
> This can trigger a DMAengine channel reference count warning.
>=20
> Clear each channel pointer after releasing it so that lpuart_remove() onl=
y
> releases channels the driver still owns.
>=20
> A tool-assisted lifetime review found the extra release. Codex helped dra=
ft the
> fix and this commit message.
>=20
> Fixes: 159381df1442 ("tty: serial: fsl_lpuart: fix DMA operation when usi=
ng
> IOMMU")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Reviewed-by: Sherry Sun <sherry.sun@nxp.com>

Best Regards
Sherry
> ---
> Compile-tested on arm64 defconfig with GCC 14.2 and W=3D1.
>=20
>  drivers/tty/serial/fsl_lpuart.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpu=
art.c index
> e54b4c44db42..17a67805b208 100644
> --- a/drivers/tty/serial/fsl_lpuart.c
> +++ b/drivers/tty/serial/fsl_lpuart.c
> @@ -1934,10 +1934,15 @@ static void lpuart_dma_shutdown(struct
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
> +
> +	if (sport->dma_rx_chan) {
>  		dma_release_channel(sport->dma_rx_chan);
> +		sport->dma_rx_chan =3D NULL;
> +	}
>  }
>=20
>  static void lpuart_shutdown(struct uart_port *port)
>=20
> base-commit: eedf2cf3505c1562a2fb24f8b997056f023d242b

