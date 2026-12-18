Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586729;
	b=umSGpQysfmJUvziEMVwRf4flI5UwkZ/Z6SQ7sQpLW/S6VtxgT1fZ43DUf5rrQE1+xcH5
	 yyrsJsIFpRWB5AggGoYOP36Q/8NJAR9dSyFil89YhiFKKgvyetPY0HD/LqfbpsW6xB/MR
	 jbFZHPZwxXr5OQ+EOiRtEGw4qZroB83TXF+MouH7K5WCdgWQQD9v9IhWNZmwSp1CfGZKr
	 /LqnAQA9A7tBuXVkYqwRORazksIzZ1YmfInX4EhnKAEla/YczJk/75WjkQB8TSpk2T8ES
	 noEZDcTZ2w/3Q9VFFU7tkOV6rU9TGrx1tqq28/c6EXMqGKu/j84cphP+5ZaWMH9Ww6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586729;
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
	bh=iVHbnoiS+kIzTY4oirkNRnRY4Z/bjngMikNRQhva0JA=;
	b=k83dJxdgW8fhrn05VfbEUh0TH1WkvS8i0DRLcPPDtm0fdwZrVH9IFD4mWq78ja8j8DPP
	 nWYI8Qe7lQcPdA/rxqve1+1M6NnaaDfyjXJC4CHSPKXO5ObvDpNXrdaafyDGrQTFVhuyR
	 rLv3YLYJgE3FUPjwIf5qVYvUDgTU3Rrf28VE2pZYCE0Nk7U8Ir44M0O7WFUHJWlxh9h6e
	 MMJ0EqulCMeya0e9JJ1jZ7qk+LsfExUL7LaIrZ+xsQLAJv2XUFZ3RqslWhwnNzbqXwyPD
	 vJv0X/yY1FrxRBSw+Lh/nGLBIhDRbV83fPyXmlSH+sLwCstaFytBW7OXgIwAIRTEvsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="Cl/8zi4p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.39
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010039.outbound.protection.outlook.com [52.101.229.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C89606A32D;
	Fri, 18 Dec 2026 09:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Cl/8zi4p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P8iWOhZy2+l8I9g9xrz8rWJymGjrscutWXipLfHockI7rbhx/Hs93USpD3GKlbPBBfhKwpjP0pYViDG+/mfw43kQ+q9SARj+RwNATwZw1I2/uspNMakagLosp9IyumcCwSy+1B1j+F9qnLOjDXfIyRm7cqsCb8KU1iEJDiZI7SZ1IDboaF6iRlzH023682ycM1WubPjsBdklmglbgN5qGxPlFgIDszdcD7S5AxQ+mGes70ssHN5jYsgsNz53tXjJ250KscPlXh4fSKhXNyyPJ8v6oW6THV78LmLBkMmkNjDAMxrsPWybEOsClaLabHDMo0dvEl5h8no/CWeNN+hRdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iVHbnoiS+kIzTY4oirkNRnRY4Z/bjngMikNRQhva0JA=;
 b=Lpve1vhul9lXoojvyK2/Y8JaDL4wPeTTcLMyg3LPLkJZiiqErOzr9CA87p5rmN9iRpm4YuloTUcRZgT5EAcOKAKC8s14HSRyRQ6x7576jL0t6rw+Gb+5Uy6X9Ad05pt3fMy70nFv+u9QdCOSSbLJVmkICkl7r/qGzQF2de2Uq35X3cJUV7xXBXFo5X48aSheTegIYQnuZaJMq5zDwZj2OOSv3I4XPX2JNN7CnZ+TxLujHf7WKqywkoqY7RhupCeFI6SzHEalZ6OuUsXzYQMazpHWcJq1Nosmgbm1SCbCTyBZYk28C0mZDkyxcbotWx+HD4kg7NAyCj9gWBQ7BQdCrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iVHbnoiS+kIzTY4oirkNRnRY4Z/bjngMikNRQhva0JA=;
 b=Cl/8zi4p8l3A2W9jLgJimzIHdQuok17rPLbv+eTT8sq1zvx2hZ1NfJcpeagEnR3UHkvty3glRkkCTtlImV6SIhby5Mlpus4dwtJ3LphjhwttAPBXFBcTO7gDcBOqE7ssZMn85L7/UiEpM9MAIjdAZH3iDjtst74+IKyHzBQwj34=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY7PR01MB18007.jpnprd01.prod.outlook.com (2603:1096:405:39e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:38:46 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 09:38:46 +0000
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
Thread-Index: AQHdhnlC1J7KkuqyAUmfqym3UjRgMbdhrW0AgADmNNCAAAVzAIAAANOw
Date: Fri, 18 Dec 2026 09:38:46 +0000
Message-ID:
 <TYYPR01MB6603E24347C273EC2E3E8365865C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
 <5f28a4e5-13d6-4c3e-a354-2e2152e43a73@app.fastmail.com>
 <TYYPR01MB660344772E358610296BDB2C865C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <a0bd059d-a1e9-410a-8669-71f76847be8a@app.fastmail.com>
In-Reply-To: <a0bd059d-a1e9-410a-8669-71f76847be8a@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY7PR01MB18007:EE_
x-ms-office365-filtering-correlation-id: d0f352f5-fe2d-4e66-0aff-08df5ceab69a
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|38070700021|18002099003|22082099003|261026121527099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 Ig0v10fMr3AONu2euyGY+0iDhM33Gw2mIolUsGIuEsXgidcPHbl2rnmdys0fNJGS4EdkNSAa8Ai6lGXJ69A4oAdFqQNywRPzK7SbaDz8uH3tqLBTJPRfbuGj5gzzOPKbl+eQecpj3OGWJBt4rd4un480shrHKlZPTHDDjURJ3ps5df1zKgULp9LzsaYrWJXlhFiEB3dMK3V9yx/Ctu4zDmxRwpRYAfHPzM+ARI7SZcEk4hkCKI5Invec/rqspiI0wMVut0HZdWZEt3q6wiEmqm3ETxF1crCYjg8xqSBKIRwW38qoQQRKdE7YWADTRTT6+rygLroov8bu8d79qdAcVutJH2wilEhDZmFkVdLd/mAPmrFc4km14uNcQryucKkPzp0j/fvvpim2JFw3MGvHApTH6KqPPvAtJMIzfz/6nDFiOk5CdZbWShNyp8iE5uFA4HGkxWPPzC9DbBgI+8femxErUP+XowD9jnkVriQckBPi/+Av14S9LBVEqe9d2+T0g58w+cdO+mALRhCWhAtCO+pv+uhkzJM1vnpsu65hccmo2qyev39Q7X3qTe5YskFcAtmQu7nXq8iTWEHaPjV3q341imakKh5fD/EQtkyxLrRb4WbxrSbrFy4Ip7elqK4OD4TzcSrdyhUyVBeJ8rGLqEQXA7ljYTRLaTCEKirCyRWRCZLjbyPS0LHfEnrkmypjS7Kh5tQd8QWhJF584c4cJgzQxC2qFqrI0TdNzu0OXns=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ALBOQ3wdlFWHeq5+50VyQUmsFgKUajTFoFSAt9jjAZhUXW+hRY8HuCx/Z8R8?=
 =?us-ascii?Q?qo6TJVguIe1edeaVn+4IX5VObtcbx0V65rsTP7wotJLvO5ga5nl3vkh6nOhJ?=
 =?us-ascii?Q?RJVKtY0jmkB/pHPKtGEwHFfUgDPeIEorfrx4gAnlBM9Ajqwxga8sm+7Ol2fk?=
 =?us-ascii?Q?AR9mejM+opgBpuQah1scdw8DNJ5lwL9/1/DWsQQYzDSQkS/ZQQHQYMR8k2hQ?=
 =?us-ascii?Q?+/ZSKw8cuHvltmYtsUGqVgdXDqycmrsRZ8z6AJJ36Ef4I3mVMyq0df1UjIzz?=
 =?us-ascii?Q?nNO63YXUA34QH4jL0NGQLD2nCxo2UCzwZeuRiNWe0TW2BdT70V8ygsWJELuQ?=
 =?us-ascii?Q?7jvyOg5DldTtNSoWuPN+yKGh2BO2+JhP2OkmpPLAYLUFtReGYS98vnoLlz04?=
 =?us-ascii?Q?lgMwlOQdHAaE0OoK8vv3lShhTtP8j9JDxf+rlEkaHyOwsQI5QNv4bL8HbBt8?=
 =?us-ascii?Q?WNTPygmZO0EWwKO92+gswN7yP81K/p8imdq8eVy3rPh7BZ0iMzM3tpI/nrJY?=
 =?us-ascii?Q?pweewi1vL8PNG1G+zjSn2fW2Qc9jGrKQAlDMlaVCpdkrlbqVnMrYGbBoFz5l?=
 =?us-ascii?Q?zfFAWcvb5DS5R6KjL0ZUgmCG0oiWyItloJ0dKuY7xXl9/bs5jtvR1ZtYYKvE?=
 =?us-ascii?Q?c08z8vr/q5t/F6azNIUeFXs0W770zyou0bybEyHaQhCeX9papeJQ9nnlw4Jk?=
 =?us-ascii?Q?++0iZ+//yVwqY5HUqAv9IO+FW6xQOX+PlhLcut5ZAcDWfJX0ZpDmjFQWmcQ+?=
 =?us-ascii?Q?WZAnRqN1XvfycHgQzc12W0cvsnSqomyHxaBWZ2sPy196xS6C2ltBePBftJ0x?=
 =?us-ascii?Q?YAN8W7HsobmXek2X8E5JN8fLEOAqRROttROi5Tgm6UC8f9oN3Kr/ddgL5YSB?=
 =?us-ascii?Q?eA09W5jukWh9j7r081ZJq0n1EWSVdPiBzoeN5bnYUZMr/fVjX3/gUyuU+6XT?=
 =?us-ascii?Q?s/+ytzkAwWfOMO0hl6Gl/TBkfrOJCZfzSEnk9lm0abqH9tMLJqMfXAbNrnLx?=
 =?us-ascii?Q?RF+nfVVMIZc0pbBJPua/Yu9MeAC0hiXLp6juAAjKjvmoBN9QvTVOo/b2NVBF?=
 =?us-ascii?Q?B+l+5OHGfy0YO21vsFWdgdzi9N8rz2V39w0LHxzAD9migNldnURRPaVWnx7Y?=
 =?us-ascii?Q?zjOZxI808mciZBWDNTQXblNyPd/o+P3fmzIRW5F2x0zxsrZqjA6mMMfLCH4J?=
 =?us-ascii?Q?/gI1VAilxA7yUZPW81YwL4vb0IfMBb2cj9Ysi4H7DpA5kdbdSLP4X72DD55x?=
 =?us-ascii?Q?41xEwQaNBwUqLK7HmA7Utcqwqf9gWn5pwAX9tOMIsWnwCauABUqSqlOirnFs?=
 =?us-ascii?Q?bEVJ3MV79wqPynZuAGCBNhqg6sEEuhvtD5u9KY49tbFmKWm+A+2tcoARXNTd?=
 =?us-ascii?Q?StqD2mvOFewG00TT7MNLOABQ5hiFPghyPA5IH4dkk9NMbs2G8pFMEmS+5OS1?=
 =?us-ascii?Q?UFD5FPUj8kTwmppjPBxFfNbkU4KphInO4kPHROR8AREwYRSjuImlA5e2rDO8?=
 =?us-ascii?Q?zzd0qTLObFncyRTEv6gJFMHt5GcheuEiM5RMJqiwtwNLXenjxoVKtnzJMJQI?=
 =?us-ascii?Q?FJZSYphlvR5hBcVvuOyFvLjGOyXvkq3C55Z3NZFriKRNtQgS9Vl/b/Noo0yy?=
 =?us-ascii?Q?nvBXAwf7fiCzRXdnCe5xNQNJ/1r86yjp3UxnNyuNDQ0SCnX8lXMp1grP1neQ?=
 =?us-ascii?Q?ByWXEVCyay53QbOra+v4Z4UWntttatZanSCSojK9DK2omqBPGy8pXDqQGjNh?=
 =?us-ascii?Q?jUm65I150w=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d0f352f5-fe2d-4e66-0aff-08df5ceab69a
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 09:38:46.4535
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SHcVz+jh7DNHRDyDm7GFvhmJqnHivazH41yapx3Im+tefwWcrQCk1QK6v3/J+kc9s2WwnDsjNhEnEHggHPfi5FAPkGd1H4kOFfztwOQTGG8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB18007

Hi Geert,

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 18 December 2026 09:35
> Subject: Re: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for RZ/=
T-family MSTP layout
>=20
> Hi Biju,
>=20
> On Fri, Dec 18, 2026, at 10:24, Biju Das wrote:
> >> From: Geert Uytterhoeven <geert+renesas@glider.be> On Mon, Dec 7,
> >> 2026, at 19:31, Biju Das wrote:
> >> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >> >
> >> > The RZ/T2H register layout is checked in several places to select
> >> > the MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the
> >> > dummy-read delay). RZ/T2N uses the same MSTPCR access scheme, so
> >> > these checks need to cover more than one layout.
> >> >
> >> > Add cpg_is_rzt_layout() and use it instead of open-coding
> >> > "reg_layout =3D=3D CLK_REG_LAYOUT_RZ_T2H". This is a preparatory cha=
nge
> >> > for RZ/T2N support, with no functional change.
> >> >
> >> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> >>
> >> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> >>
> >> But I doubt you really need this, as mstpcr_for_rzt2h[] and
> >> mstpcr_for_rzt2n[] are basically the same, with different unused gaps.
> >
> > There is a difference in number of mod clock[1] and also there are
> > difference in entries between [2] and [3].
>=20
> I know, but does it matter?
> All of SH/R-Mobile, R-Car [23], and RZ/G[12] share the same register layo=
ut arrays, although they
> don't implement the same number of module clocks.

OK, in that case I will merge the tables.

Cheers,
Biju
