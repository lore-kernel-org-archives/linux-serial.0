Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534158;
	b=1pNh+RKPpaXosaSYzCn9ovUE8v9CSXIL4T+mbbHR4yraxhKjScFQyGiVv0zcNYdL1S+v
	 EU17YRTiGHXSTVW3UyOiuWRFguw/c4Qys2vp4b0pkosg3xJR0tqoE6BhbsmRw+adtvzJp
	 bs+3l11fpNqsHLYZsYVCdZxsOEAs9o8OxydJr3gSoN6Sqz0rS9Of1BMewJELN6/DchDiy
	 e0rHzmR0hSnGYbyVi4tfKF4iQ+dTfZVnIsmevlTkx+NtpiHRqYWdQhRNY99/kn8abp3ZO
	 jM3EL1IsEt9nfEovbNNGeOzRJXW8IxMhhntRz+2AkhVH7zMVGR2RZp6nbRwiEKR6Igg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534158;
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
	bh=+3Moic36BnMBbABQf6GyoBhNaQzXqxbuC5tWJPyT8x0=;
	b=n4gvywtp+oWktGjzw0CpYjRKSD6tVu6CzsUjAOroxEuJ1XqQjLUevPmEYVWOZzZHR16L
	 rEAqGFcojlMfcWG5Y/K70ccOlJPevk6lzhbBhqD3ag8XdcxtNj6cLB/I767SEQYMn/68d
	 roBgVgMofV0LeyNKF2zvLqsGYUI9mxmq4itoHAz6csDa3rdQUTjgDhHrdDqeRXtm+f4it
	 Dxo7fn7b835g60Eky0rL7narkK32c9vUmRI43nLJw1+ufpyydAD4P1hJlNzPcpwlVFKh9
	 5RUx9zbC/eweu2sM40i7kKkpIWaSroUTsp4duaKW0LcIgU5WciwzQi4/gsyHkry7RPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=uafwqqT+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.40
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011040.outbound.protection.outlook.com [52.101.125.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE0D606A31D;
	Thu, 17 Dec 2026 19:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=uafwqqT+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w32m/CIUt8GAfJRAYcxfV/kKEjyUIO/Ui2RN06x43Y3R+YwOumc9CQ0K6vZPtlImpB+HKj3vBuNM5BlM6d2pI7/CrDRbom1ONFhGuqsziZ6p4uK1QZMTWaEFutyREvVtY6AtHk0EUDzJ45ceYKUUq39CLaxk4lMfeLmJkSUSKuwaAJdWRjmBKTR1L0uF1sg2GcxkLCyE6ENpP/Q1AWbFw911Y6nhLZgIp8ZBCO8C01UyaDoNP2NXkC5P6T3xbgjLpro0xGVS075UYJlY0+oz6a6AoGcpluBgHI2/ZJsvoSAAYZoaNrbjFfbz3PvPrl09RiBmfqihNNiPzuN5WKOLtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+3Moic36BnMBbABQf6GyoBhNaQzXqxbuC5tWJPyT8x0=;
 b=MXcmqFdBp2elFrePq3ERroWqZVb2Ds6c0f1ec+aSsmlC+pTlP/dmMnNoVOM7/UjEZcZbvNOWSktItW1Nf4dSIAIXIwAjc7yO/LZ0mFDbUjAN62H3flRiKCojnCbMfN5YOzxkTq+u5Va4KE2lLSYtBytNX2c7g3V3TG0rHnz4RFcEmd1foRx+DZXvgE8QjpT8t03pAdlEF4ARjoKta3Sc7L4Wm7n2m07mPInWKYFHdsCwH6873rwojnrzj76OePUzDcE8WFHfpfCzQXGzoCzWupbWxRC1VRQ5yaPgVsJN6NOQ0kJDlP08/PAcVMRPgKfbw7I9mzyvuJwmmPGYzhu3qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+3Moic36BnMBbABQf6GyoBhNaQzXqxbuC5tWJPyT8x0=;
 b=uafwqqT+retbJhPJlD3XafPa0dtiCEja9vCX3K+Dxk5GJlZmg22LyLFCOe5kr2MqqPVyr4y9S/5z1SJY6q4PAX9JWyyl4WMAkLcqbuk110HQcDrr7vkQRFuhUKx7p2EuHngQ180poiTZSTBJfymEWqfn6ZOPuY7s/q+frolcIog=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB7893.jpnprd01.prod.outlook.com (2603:1096:400:182::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:02:35 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 19:02:34 +0000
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
Subject: RE: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
Thread-Topic: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
Thread-Index: AQHdhNmXvZiI2mQVg0aXlCTZlzV3H7dhpHAAgAACSWA=
Date: Thu, 17 Dec 2026 19:02:34 +0000
Message-ID:
 <TYYPR01MB6603FF0265FF30562E0A485E865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com>
 <41e8ccb5-fd10-4c9c-8ff6-c501218f88bb@app.fastmail.com>
In-Reply-To: <41e8ccb5-fd10-4c9c-8ff6-c501218f88bb@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB7893:EE_
x-ms-office365-filtering-correlation-id: 9b3ac50c-8e11-430b-488f-08df5c704f73
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|4143699003|11063799006|56012099006|261009223027099003|38070700021|22082099003|18002099003|261022105027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 0F9lYlzrnsyMZitcSjXuGYikdWNhsU4hpp81tG6HsuAp2/kc5M1OcQqtCVKSomcdF8mXgIysINBBGokyS2lpvJEsmY0kjTWdG80zP76wNj4GmQ6zxsTZHM86/BrEq2QlvzoARNE4Bwo8x3igt8U00iU/txr3RgND+RwnNeV1F0cYePeXsO2B19blCxnl5CDCtFUE/ix3bW6pCVFvQVNt42Z1H9qUfsQk4BeiEpoDvUcwUf983EvWzxuIc/9mqO1UPFsJBh2xUyaI+t2avSPHdC45yjRANpUPzd5Jcg/jEk/8R8V6fPblKYeCDF1X0/XzdxxZJgtBtd5+d840qQTQvK9ru1ft+3Rvy+ZdNYCznaFIzw6iGgeYszp6dwpRnucWnw+FF/uChw5CzIWZFJlKAS+9DCW8rIUzS3M+LV0XMzIjLrD1jA3jZt9QAwGzfp2J+QmoNyHxMSIjFwjRhFNruifidsFr2BS9wAYkNXNEAKQGrf9Bh+SP/JhWb2Ma41MptNfNzOsqnIPMvBkGX5P6JNmNEauWOLrkrWEgxUwPjccLJYtXUsq8uWgpTIZBq+p7G1+7It5TBJqdDCjLLN1nXwBO6bSC4qNAdkVMMwhtYc2Ph/HRf/enmX8tJiZoXnAwxUaaKFdLjFLuCO0QG7L9K5nN+Aeu6S0xcMRoa3AXeegHuBMwku09ONRUV08SxMGJuXOEmTfXgt6RYG1ICirpb9WBQPqlB6dWcJDEuJY9F7M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(4143699003)(11063799006)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?FUTkqG2gXQ768Zex4STbCly0ujdPsNdGupY5lKfFP87USiDolNzPGsO5NSm1?=
 =?us-ascii?Q?K7KnehTsBpY4+gQb+Urwd2NF1rXDHVSF7G1wgPJ6OksPaTeALd+a5OmSRT1y?=
 =?us-ascii?Q?aAJamYqmG7paXc7bxKGvsZDPBc8zgw+z9a+Q1sPEMc8iNVrWtH/BVWQ7TjDv?=
 =?us-ascii?Q?p59ikqg1vtiXqhVkXMkrhTlI8PKfyVYiN/1Ay5/oDMcgjG3i60g7wpgAoRyZ?=
 =?us-ascii?Q?RcixKpC7F5Az3rEl8JSTLL11CX2kR8tDgUptcOS48mGgLMcwx4VytZ6mYVZ1?=
 =?us-ascii?Q?iG7ovYLKFIQGGw5N4OdlJOPKmr7wUVGb97nUaTfjU9CB/xKgIRVTBnfOua3s?=
 =?us-ascii?Q?UWHfSPj+lzjf2ZP5auZmDZ/8eEJuhxLsIQdc6KtwqU4cUMwogYu85tpOhfMU?=
 =?us-ascii?Q?jZtrV60aeHLOWgLycc8BysL3subbbp9awVfBlprY6aEcZHnaEKL9bME/kPAJ?=
 =?us-ascii?Q?YqnVCyJrpmK9L5MTlni/35jHG90c0eNFr6Bgy7Sproxw6Kcj//emYmrkCpsM?=
 =?us-ascii?Q?stT/d8TAgRf92bSUaQ9cQshpvvOkvDNPKPp56tS2WG+AShJ8YXlDkzUPNXrD?=
 =?us-ascii?Q?1xeEctCkoM/dbVyCaZyyNNRv1S4iSURPozkRQ9gqeUKgk9FQxMiDHezgIB9m?=
 =?us-ascii?Q?32kRuNRQPe7yicyCtAoXJobOJqELypnbAiWUbEE2BEiHNljNiF27NrXX452a?=
 =?us-ascii?Q?m6TDFL+ZCwhlU9QPfRMgmIqiSV9jPgrAY+GCAjzkN/wZnDlPIogvRYLZfW/V?=
 =?us-ascii?Q?BlO61+PAqYBOEyjeKDUS7SRFzaF8T72Uo4lKIq7x+I0d8EAJZ78Ngylp8qIE?=
 =?us-ascii?Q?Gd8iUiJXrGxk8giRrNgiEhf+xr0jHba2ujp1wun4ZPE9Lglw1byEB8H6VmjU?=
 =?us-ascii?Q?Var0Vw/oBnUDdRiNxRxP1EKtwEiPUeepHxuCKNyEx6rSjwkw3P0ibjHYJA7B?=
 =?us-ascii?Q?B+gMnIdX2pmOsHYDmTfR7yZJx8EyJTTE/xaSZfVHBYG02q7jM6nrbCrVERZw?=
 =?us-ascii?Q?gEMEj+RRngA6KhFqBTTJmx0ZLRez4vtWCvJgnkj8wrt2/928IVMHLekM66cl?=
 =?us-ascii?Q?YvkoX6jECEU4hzmkN2q/f3FrO4Ckrd0VUZZ/FNkcd2xE1mbHwhYjnOX6bdEE?=
 =?us-ascii?Q?gcsE0N4KkDx3kl1pTG+ZJr2BrBViH36JlbjNQu9YPypbV2xT3pydPY5P7F7b?=
 =?us-ascii?Q?j0gcBtcNcZDxkBCsneDzejC6e6H/hI1KP7TaTP36FdQMyqQFvtACPQ+C20ah?=
 =?us-ascii?Q?OGJ4AgJljIB355oBn9zRV1Weyme3fCWCSsngemvyQu+T9BuxT3joabomUrhg?=
 =?us-ascii?Q?kCKQoAtdNTUggPqcVH6HU25BEQtL3hN2TKHuQCm96YIRuxaCECFUJLbbYGRN?=
 =?us-ascii?Q?WkjrtT+A2OWrrIrk/DKDGfm3oYwCcC0tYRXqHPvPhYN6ZgJkG7LOgRgoEA9b?=
 =?us-ascii?Q?Fuwc6hGSxgp/UxKKs+fkdcA7jjSIyfg4bc+KsqlNLoEjLYDG23aP6IrAP3GC?=
 =?us-ascii?Q?IHEbhE/NtAZNFrsVuQg8L2lnRKYMJLbW3IX4wl/EXd7oNCu3GFlpcC5h7+CP?=
 =?us-ascii?Q?bhHqAJwuU6xFpPR1OYowAVAun+rOMBTcc0vaVZ6nKYxPP6rXJRDo4zOETj3y?=
 =?us-ascii?Q?iwsVNBZx7uTZDSJKkBnDIjq+4lGleza0td39tx5t/LRpYWb7T4ncDU5pdyex?=
 =?us-ascii?Q?F3O2IYrd2MLK7sL4c5ac4e832w4a4Xs3ve5mMkjJkRV9r1SHtcFXQg43jJk5?=
 =?us-ascii?Q?IgYDaJCWGw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b3ac50c-8e11-430b-488f-08df5c704f73
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 19:02:34.8881
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Y0BspDv1QA7NwdG1vmLqgtNgCNV6QnhQOTrNnXOqaDilnaER3h7ZxlSmY3OSTY6aVfC29ujxDP9juWcYO0iQ6BpYhQXMo9c4nRtNJbL8zkg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7893

Hi Geert,

Thanks for the feedback.

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 17 December 2026 18:48
> Subject: Re: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
>=20
> Hi Biju,
>=20
> Thanks for your patch!
>=20
> On Sat, Dec 5, 2026, at 17:56, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > The RSCI IP on the RZ/T2N (R9A07G076) SoC is similar to that on the
> > RZ/T2H (R9A09G077) SoC, but its serial clock is connected to a CPG mux
> > that selects between the PLL1/PLL4 dividers and an external clock input=
.
> > The driver can determine from the clock frequency it obtains whether
> > the external clock is in use, so no extra DT property is needed to
> > describe that.
>=20
> Currently the driver doesn't handle the muxing on RZ/T2H yet, right?

T2H handles mux. The sources are just PLL dividers.

> I believe this can be implemented using clk_round_rate() for both RZ/T2N =
and RZ/T2H, so there is
> no need for special handling in the driver.

OK.


>=20
> > Because of this difference, a separate compatible is required. Add the
> > OF match entry and earlycon declaration for RZ/T2N, reusing the RZ/T2H
> > RSCI data.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> > --- a/drivers/tty/serial/rsci.c
> > +++ b/drivers/tty/serial/rsci.c
> > @@ -727,6 +727,7 @@ static int __init
> > rsci_rzt2h_early_console_setup(struct earlycon_device *device,
> >  	return scix_early_console_setup(device, &of_rsci_rzt2h_data);  }
> >
> > +OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci",
> > rsci_rzt2h_early_console_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci",
> > rsci_rzg3l_early_console_setup);  OF_EARLYCON_DECLARE(rsci,
> > "renesas,r9a09g047-rsci", rsci_rzg3e_early_console_setup);
> > OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci",
> > rsci_rzt2h_early_console_setup); diff --git
> > a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c index
> > 73639b974c27..3056955ade59 100644
> > --- a/drivers/tty/serial/sh-sci.c
> > +++ b/drivers/tty/serial/sh-sci.c
> > @@ -3692,6 +3692,10 @@ static const struct of_device_id of_sci_match[]
> > __maybe_unused =3D {
> >  		.data =3D &of_sci_scif_rzv2h,
> >  	},
> >  #ifdef CONFIG_SERIAL_RSCI
> > +	{
> > +		.compatible =3D "renesas,r9a07g076-rsci",
> > +		.data =3D &of_rsci_rzt2h_data,
> > +	},
> >  	{
> >  		.compatible =3D "renesas,r9a08g046-rsci",
> >  		.data =3D &of_rsci_rzg3l_data,
>=20
> As per my comments on the DT bindings, I think none of this is needed.

OK. Will drop this patch.

Cheers,
Biju
