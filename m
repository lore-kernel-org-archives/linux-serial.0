Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797563725;
	b=dlg5F8mV6e3xtqEQWuThdd3oGh6P7MiI7fqndaJkm6aMCRBvggXVdJQBykuolbDIpGZP
	 Lg6qpPRlv3+bvv9msKsNwLeqjsDYmt4LkY4B1g9WIoeajrmdpKdRZk78JfzXoU1XoTtQF
	 N6PLMhrEkIA0fjATje0pHPm8S7AYWOoxqyjaP55UNTGydFMl61qTBjFxOGt33msYWPCdr
	 iEkdwELeVdU9o/Bo4Isv/xVQ1sfwUrfN7vH87+6utB11PEsTwWLWlgjjT3Bd46CVYHZqj
	 Tw7uBDSEZUgfr/s5aRF6pEo5eFqhCoRf27d6t6sKUxY+mGvrpUnAD2XYCJdpomXSPcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563725;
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
	bh=+/9UuBbzEb4BSn9cEvBO6RGr/CZdvzlav1glOYSC5l8=;
	b=fCcvoubwe6aqSrMiXK/maMtCi3KgTBK9QXtjsQ8SXBsmXebi+EMlT5Uc5qmMCsq0KESM
	 LatUWpkFn+/mFlf4Pc94W9741iHAxn0Qgq2LzdftcaeSa9N+O9aSre1X6r+OpdPv4b0Jv
	 tT6MtyugFuqcazkzEzvRYXgXRkoXPsit78tcpNfH2G9rLpWVaNxdX9d1NdfC1C/5GcCt2
	 4uzNdbNXJ8UKlGR8YQUjEi5aehK7KiDfluu1me+s+b8xgRFHlcPjoUMPsXrt/Nht/+vnA
	 FqIRX/Jx3EiviLEcf0bTxHPPvLBVEpcPIJHqmObP8gVlx7oh3n0iuLybPdHIa+Vow9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=RlKkB5CX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.54
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011054.outbound.protection.outlook.com [40.107.130.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AD0606A31D;
	Fri, 18 Dec 2026 03:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=RlKkB5CX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VLMPB2mgWCP3TRoZc3EOaYiPpA7UAkWI1GZq2EN/PEGFu/HQC8/WCuWy88/fgaMalDMoUl9Ayd570tL6V6LqOFOxXTIeqWuG8eA8GF6KO6JWZukQ2z2QPNuyaTJuKoc33xxlVG/ti7u/opsTtbVrlIMJkRs5YzsdFIaFmMOqdrBQRnHg5yLBLFF0upk1w5TbxZqwviZWdMlQCiPjI5cky7rT/Vklo+V1dOCkcs4InmgF/3NL5+3cAENPJStYPhvU+H8ZjqXiWMcN0zHxOW8Xmf/JSNVkc+5UA9cqtQiMK7VOiz3HlH9jiFBtCSO5GTAYMaS+oB6QeJsxEJ2e4Ho2YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+/9UuBbzEb4BSn9cEvBO6RGr/CZdvzlav1glOYSC5l8=;
 b=IVFvz4cBzBbiXDiLrVvLvMZkCiRGTpb5TtEpDlof7duO6bJMUdnHLKPaWZZZfWYKMs4FlWCndeDZ5X6R7XgwEN/bioGrLEaiWq5YZ4yG4ubiYTiZV4FrgG23/LnF2bT9+7gVHQL4H2qvni/Jmi2NQcM7sBZf5FkA9nJ3cB3dtRuUkMEY763BEGzmv2WspQHuPlaNIfCdK4mRFkVLMEA3Zx+qihNWLx2cHfRTUnFShxYLCTAVt3OS9NXOyp0XGTVzg7Mc8bl/ev7Zt1GFjdE7RDUUYT572rq7pf5ltGMQ3MR/4a81IbFqIUBZiLBhyTkslVVRDIthiKhjw8FxKRK7FQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+/9UuBbzEb4BSn9cEvBO6RGr/CZdvzlav1glOYSC5l8=;
 b=RlKkB5CXWq8TPe+1Y5ku7pJp4OEsF0xRWvln5vqtVW9xWt2JKT51ZEMWIsNs6MTCfgJfr0PkHIpjzaaJOzOu8R505OekBkRfLCe9YGvJa0Gb+tYoGCgBbxsn27AeVLJ6sOSOWSNlnt53pCmr8llPYtOTSQv5wRJyjhEBU82bUo6KCgBESHRpNgcEH0XcWlJ17YphfbMhlj/CdNXpB973h+LI1x18wFldrgwcYDeXwxYV8LTo0GaDzzjzJLy7n3j19Jb40DZcJEr4qPie4LInxyP9HgL7Vt6aLWP4iQhErAkBJNUSLqe8oWyohlsOwirJO7hzXLSy8vAtTfRCEbEQeQ==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by GVXPR04MB10849.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 03:15:20 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%6]) with mapi id 15.21.0709.005; Fri, 18 Dec 2026
 03:15:20 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: Lee Jones <lee@kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Jingchang Lu
	<b35083@freescale.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-serial@vger.kernel.org"
	<linux-serial@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v2 1/2] serial: fsl_lpuart: Serialise lpuart_ports[]
 lifetime across probe and remove
Thread-Topic: [PATCH v2 1/2] serial: fsl_lpuart: Serialise lpuart_ports[]
 lifetime across probe and remove
Thread-Index: AQHdjlid8WYLpARfFkaALvHzQ++Bj7diHxWA
Date: Fri, 18 Dec 2026 03:15:20 +0000
Message-ID:
 <AMBPR04MB484752CD10746CC7CE56B7D176925C2@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261217185111.3570567-1-lee@kernel.org>
 <20261217185111.3570567-2-lee@kernel.org>
In-Reply-To: <20261217185111.3570567-2-lee@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|GVXPR04MB10849:EE_
x-ms-publictraffictype: Email
client-request-id: bbbe12f1-7e94-47ce-a659-dc6bb2f0de69
request-id: 6cbf2a21-e290-42db-b016-08df5cb525c4
x-ms-office365-filtering-correlation-id: 6cbf2a21-e290-42db-b016-08df5cb525c4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|19092799006|22082099003|18002099003|38070700021|10067099003|261026130827099003|261021130227099003|261022115727099003|261021135927099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261021133027099003|261022113327099003|261009221727099003|261009223327099003|261009220027099003|261009221227099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261026135527099003|4143699003|11063799006|56012099006|4133799003;
x-microsoft-antispam-message-info:
 XFIP7BakFzu3IEvMi1TZECZ7qCw+fNCnsdDiykPrR/zDHHCFLEs9QrDNCiV8wFlHdt2TOmUY8+BaHZdHY8dEZLnWstDxuEDF33vSp+u1vfs5kcAxi85Y/fNXu07lnftUmYNpHfJCINLy/Nj0/jsDSw+n6O7R8SILYPg4imjYloBN7KraT2SX/zqMzD8lBm24abBWzgt8HEu+fdqbePaST+2GJvdwZtVr1bmu5phpT/cOjVa3PfVEUoKfH4OvJJzgG82o9sHhqrv/ucV4cOedBlU3FtUUQfcfJQSL6KeojR604r8+42e0seiSLurLzgTJdWnGrhH7negTWKAcUwM+EsHhW1gkiG5o5a3ooy00/eQQV7N3VDxjH4iSFx9GVZJb8dLRLfx5ScJpu565nnTaM7HPndlNmqgPc/rQ29E93b6bDxMSXXlzofIl/lLaEFvuZkL6MhwTSTSX9396O0Hp1JHyrjjkr+/zfxTdausDwWSgKR5x9lww/s7THnXunlyf4o8QA/IkW/5Z1X9HJabXIQ98ONr6npsrV6GBkC3RCS4GXljlpsACCnGr8mGS0wtzIosOfWTc6PK0smtPUDCm8relrN7zvrZvSDovwexOvmh7j+VSz5m9z4LSxgdww+hKVrHS3jS6CEsZ0GH89bAf3aFKi6JbzQDa+0tmn8BwR2ZgCfoClmmYD/S+mvvFi09NpXLfP117L35da0DFfZc6unZ0bHMlgKrYOb6NysCs6FY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(19092799006)(22082099003)(18002099003)(38070700021)(10067099003)(261026130827099003)(261021130227099003)(261022115727099003)(261021135927099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261021133027099003)(261022113327099003)(261009221727099003)(261009223327099003)(261009220027099003)(261009221227099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261026135527099003)(4143699003)(11063799006)(56012099006)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?+l54ZYLXx8upnI9YdXLDxnWLttnPC2OoEBs8MpOXqsitzVdSzgI/rVWCZbXX?=
 =?us-ascii?Q?AWECQZIeLd8lDt7RFnNaFqT4QKRiow4LaleiBA2kB9DM2LyRJrAtfTgtnxAk?=
 =?us-ascii?Q?Pr4YXaN5AZ+Mx1Qr5xi1xPH4NG+eZgsWnJraSoDSv6lQsAwHrnl3y8KbAxqI?=
 =?us-ascii?Q?NEPhiOcQRzwEwXg1P+Ztl11r7QCwh5qsW8rjoBlq8AJfjZLhg2q9D/l6X1g0?=
 =?us-ascii?Q?+/R3LS/0WFyOhuGO1wbQM0nP0vCtrAuzwfltirprBJWgG9n+eShFDMIt/BqI?=
 =?us-ascii?Q?MIKiBAsUKNY66E1P/OLLq4vYE1YDwBI1wZPaaQw40CMwOH617fqUULdMmgok?=
 =?us-ascii?Q?UQecrQBNXsHctdFiO5JE4XJctO7uj2H2chJUs89QYWJFGkelbOc+44giplTF?=
 =?us-ascii?Q?WdqNT3XWUaq/QhffG2Eh87X5Anpkc3qL5NparkzVhs0bxBtWBNImxOBuXIbE?=
 =?us-ascii?Q?fJD1gsFg4Nf5BLy8zajamdPRcb/QG7Z4xMwMNR4othzaLyZbKDBI5QKnEE+F?=
 =?us-ascii?Q?08B+cn+KY3LSkqfIqUg5l+cp8MRW2GpEhR7lB4BCBOj4tIc2g8cbU+SjEkji?=
 =?us-ascii?Q?XsgUR9GPQRrBSFVwSDQQ1ZPB3PTTgzQNxNIxVsqPTn7v8BBWKS6ZaW6n1wEr?=
 =?us-ascii?Q?FClddsOG5kXFQlMAlZV0GzV2ombWquNjdJH7If9x6uxYgNXbMsgEMOBWp6Wk?=
 =?us-ascii?Q?z5v4OfV/BX1d0MEvpoIL9dQQzW7lKMd3aljr3+b2IkyyM4w9tFSu3kumym6r?=
 =?us-ascii?Q?1goQq4ULjPOkOaGAUPxtghtygWwhxvv4eArQsyAvZ8Z/Y5uWG8pg8GoRd0LZ?=
 =?us-ascii?Q?tL5F7Jxs4sY85iL81RzAm8pxdxgM++3wNIfBOSvBNYJOiLl8vM5nql4//bqZ?=
 =?us-ascii?Q?raD5Sl7b/i7vki9YL3rw7+eOHkk2rjADz9ByB1eC4g+/TKWrJr7zlONqQ+00?=
 =?us-ascii?Q?4RSD48++93D1X3hjvZtHwUZC1A2fnVQyrEvDQuerrYbv9Q3anxcUaPfnROMD?=
 =?us-ascii?Q?Rw+Na9/PMGfi2Y7Apva4cFe98k5Xqozus2J1aF6mzEnR9kUbNfPL2lSSWsnb?=
 =?us-ascii?Q?XQLILF65l4LdV3bC0VPWGFpFo5U+3NMJvDyf8Mfc1nMi/8D7LUkOC6X6hqfE?=
 =?us-ascii?Q?0aaa9Xbujwlokvqrk6u0v/tOV2FPwZNLmo/4X6iupDffA5hRXY0GTxfUbdTE?=
 =?us-ascii?Q?jiLh2O+hVFPm6QBnfSipOkK1HeHEGNhkV+Nn4OsaqBmXvturfNHAMDtbH5LO?=
 =?us-ascii?Q?GiANcwwMGu0TJ00KOGLRR4MUasYbTnNDxyK2sVU4Hh3LzE0tT63gYi1LOKhA?=
 =?us-ascii?Q?Xjf1b6tbzIrwyghKrzj0Q0wbdl/VD0A6VmH8ZD6hiQgnA3uy537mK6+1W3br?=
 =?us-ascii?Q?D64LGh6O7IWkveUbFD/EAKNTVb+RGF7Ndkg5Fu3dQ+S13td/3huOSDwfUmNS?=
 =?us-ascii?Q?NT4gLyaG3dmQWS1qpxbaVA9641/y5ve6YSLihLnwZ9Bqqroeer75CBAskxfT?=
 =?us-ascii?Q?5qjJRdG5bEdg+mG07/NIzQ+nJ3tqeGqwj3Pr0x6anT/dwEUZu/F21rbImvpS?=
 =?us-ascii?Q?XMIrQki21vgIhghHGXBeiR3a1C66GJr3PUn0rySIBUw90XLRt+XpACzDfMTl?=
 =?us-ascii?Q?4vmoGL3lqu45i15ZtbWqAea5OdcOllnJ9sjM3q99G541JieDsRN0hw/SNqDz?=
 =?us-ascii?Q?4cKTye6GsC5fFUtcWEhk7k3EwPL4ozt101e/Im2dSBb852/P?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cbf2a21-e290-42db-b016-08df5cb525c4
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:15:20.1574
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UfBOWAP12cnZrSj4zEj6GgCrOJFoKqR1og5FG+EBIJ8uwCtQPfE4f6IWmH1ywYyWx1uUWf4gPTJ/ooxsYCYiCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10849

> Subject: [PATCH v2 1/2] serial: fsl_lpuart: Serialise lpuart_ports[] life=
time
> across probe and remove
>=20
> lpuart_probe() stores the devm-allocated sport pointer in the global
> lpuart_ports[] array before probe completes, without checking whether the
> slot is already occupied, and neither the probe error paths nor
> lpuart_remove() clear it.  A duplicate alias ID can overwrite an active p=
ort,
> and console callbacks indexing lpuart_ports[] can dereference freed memor=
y
> after probe failure or device removal.
>=20
> Publish lpuart_ports[sport->port.line] and lpuart_reg.cons only immediate=
ly
> before uart_add_one_port(), reject an already-occupied slot with -EBUSY, =
and
> serialise lpuart_ports[] publication and teardown together with
> uart_add_one_port() and uart_remove_one_port() under a dedicated
> lpuart_ports_lock mutex.
>=20
> Fixes: c9e2e946fb0b ("tty: serial: add Freescale lpuart driver support")
> Closes:
> https://eur01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fsashi=
ko
> .dev%2F%23%2Fbug%2Flinux-59bcc4d5-34de-4b20-87b0-
> a8619eb145e3&data=3D05%7C02%7Csherry.sun%40nxp.com%7C525dbc5be064
> 4982fd4708df5c6fbda2%7C686ea1d3bc2b4c6fa92cd99c5c301635%7C0%7C0%
> 7C639331307136847566%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGki
> OnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoy
> fQ%3D%3D%7C0%7C%7C%7C&sdata=3DHWZ%2BKkaJnUb2%2FNFWAQGlUYBM
> 5MrHsufuHyrrKNfordY%3D&reserved=3D0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sherry Sun <sherry.sun@nxp.com>

Best Regards
Sherry

> ---
>=20
> v1 =3D> v2:
>  - Use scoped_guard(mutex, &lpuart_ports_lock) across
>    uart_add_one_port() and uart_remove_one_port()
>  - Rebase onto latest linux-next
>=20
>  drivers/tty/serial/fsl_lpuart.c | 38 ++++++++++++++++++++++++---------
>  1 file changed, 28 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpu=
art.c index
> aaa2365090b5..29c0a9886053 100644
> --- a/drivers/tty/serial/fsl_lpuart.c
> +++ b/drivers/tty/serial/fsl_lpuart.c
> @@ -18,6 +18,7 @@
>  #include <linux/iopoll.h>
>  #include <linux/irq.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/of.h>
>  #include <linux/of_dma.h>
>  #include <linux/pinctrl/consumer.h>
> @@ -2505,6 +2506,9 @@ static const struct uart_ops lpuart32_pops =3D {
>=20
>  static struct lpuart_port *lpuart_ports[UART_NR];
>=20
> +/* Held across uart_add/remove_one_port(); console callbacks must not
> +take it. */ static DEFINE_MUTEX(lpuart_ports_lock);
> +
>  #ifdef CONFIG_SERIAL_FSL_LPUART_CONSOLE  static void
> lpuart_console_putchar(struct uart_port *port, unsigned char ch)  { @@ -
> 2959,17 +2963,12 @@ static int lpuart_probe(struct platform_device *pdev)
>  		return ret;
>  	sport->port.uartclk =3D lpuart_get_baud_clk_rate(sport);
>=20
> -	lpuart_ports[sport->port.line] =3D sport;
> -
>  	platform_set_drvdata(pdev, &sport->port);
>=20
> -	if (lpuart_is_32(sport)) {
> -		lpuart_reg.cons =3D LPUART32_CONSOLE;
> +	if (lpuart_is_32(sport))
>  		handler =3D lpuart32_int;
> -	} else {
> -		lpuart_reg.cons =3D LPUART_CONSOLE;
> +	else
>  		handler =3D lpuart_int;
> -	}
>=20
>  	pm_runtime_use_autosuspend(&pdev->dev);
>  	pm_runtime_set_autosuspend_delay(&pdev->dev,
> UART_AUTOSUSPEND_TIMEOUT); @@ -2985,7 +2984,20 @@ static int
> lpuart_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto failed_get_rs485;
>=20
> -	ret =3D uart_add_one_port(&lpuart_reg, &sport->port);
> +	scoped_guard(mutex, &lpuart_ports_lock) {
> +		if (lpuart_ports[sport->port.line]) {
> +			ret =3D -EBUSY;
> +		} else {
> +			if (lpuart_is_32(sport))
> +				lpuart_reg.cons =3D LPUART32_CONSOLE;
> +			else
> +				lpuart_reg.cons =3D LPUART_CONSOLE;
> +			lpuart_ports[sport->port.line] =3D sport;
> +			ret =3D uart_add_one_port(&lpuart_reg, &sport->port);
> +			if (ret)
> +				lpuart_ports[sport->port.line] =3D NULL;
> +		}
> +	}
>  	if (ret)
>  		goto failed_attach_port;
>=20
> @@ -2997,7 +3009,10 @@ static int lpuart_probe(struct platform_device
> *pdev)
>  	return 0;
>=20
>  failed_irq_request:
> -	uart_remove_one_port(&lpuart_reg, &sport->port);
> +	scoped_guard(mutex, &lpuart_ports_lock) {
> +		uart_remove_one_port(&lpuart_reg, &sport->port);
> +		lpuart_ports[sport->port.line] =3D NULL;
> +	}
>  failed_attach_port:
>  failed_get_rs485:
>  failed_reset:
> @@ -3011,7 +3026,10 @@ static void lpuart_remove(struct platform_device
> *pdev)  {
>  	struct lpuart_port *sport =3D platform_get_drvdata(pdev);
>=20
> -	uart_remove_one_port(&lpuart_reg, &sport->port);
> +	scoped_guard(mutex, &lpuart_ports_lock) {
> +		uart_remove_one_port(&lpuart_reg, &sport->port);
> +		lpuart_ports[sport->port.line] =3D NULL;
> +	}
>=20
>  	lpuart_disable_clks(sport);
>=20
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>=20

