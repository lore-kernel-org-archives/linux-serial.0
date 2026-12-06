Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547058;
	b=4N3aXSj1NbhtGRY0h4HmkuqBQILziFLrcWXoXMX+6wjimzzuNrcH3atZdf+mD2VR1EPm
	 k8s3vflUv+kVfs+7aq2bUoUpXqJS5wMOBfSUaaMl/zCrJAoFEJ1c/5pdoO1N3KiSuzqs6
	 DWy4oWwAd7UohL9HkDAjqiR5/BvI4srbWA8hpPDGT4oij17PcBYCP6PjObcU9JP3QxDAg
	 rGSek9eWNWabKR1o8KrSnOQLiC3hFPNRDmQGlaavV/Fn4TLmZxnIWKeSQaBdgK1cCumFv
	 bnFbGuvmxFXAM5x2HR8Vr2rSmkDnXaUzN06mtZjFxfrRb1PkkW0yZB1McK/ereu+OsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547058;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NKd0qhh0Mp9LEaBKsFhmgSQ2vmOfq1rjbIvW/25DcN0=;
	b=KYBUMIOjWmWNqPlh+ILa2ULac4hONcsfFYIvUY5LWdB947PdyZSGshk8x1CCDoFC/yI4
	 D0L6eko17JCWIwLIlWpIUK+JYkfSNLJs2rOHZi64wUlWiOP1V+pJhvkUXf8Wkb6b/xTnN
	 bnP4VAaP+qqnNSvbGJrcCdTUFVY9VN4KJuHRuxRmTiCRiHK3gbxIlj0yI9D4kQ1Pr+LRP
	 8AvyGgGO/c/iHmbIU1wGX8nhFRy9HkPZrYGjIu5nOuW0SzwViAdG+h/CQGLTTK9K5duKC
	 jNJXeB4abbY674btMWqkUZc8OHWs37f3Brlbsp5IEZ1C8e/gL0TzdgUZFwCAIP8HZ8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Xo+T4n0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.91
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023091.outbound.protection.outlook.com [52.101.83.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306F7606A339;
	Sun,  6 Dec 2026 08:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306F7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Xo+T4n0D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R3FoB2GHhxISFkfwe4KsKqcIgaYReLWNTIff24nNZmvHNi0Lew1pV3MrLoegy5J8EFtqltUiqnIbOpU4FJEvDFgyibchYbOZX/8SEkzH8u1bV836yA6NZH4MOkO8xw4uolwq9IchMVvCPaubQURzInLGituTa0yaJTVIUlkBoSWGv9HrHf2Q1Yr9742v3JBwog8AhO+5l1Di9ZmGvzirGbNJe5hjjyFR/3Z7kzKnmmQKgnJh5SlS040PU+d05H03ef5Si37hY2FP/McoIIesh+5MwprwZQLgx3mcv3lp49HTwe3kxeRJr/KbJkGZXu2AIu3ucVdCqxfdyMSXlvSRRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NKd0qhh0Mp9LEaBKsFhmgSQ2vmOfq1rjbIvW/25DcN0=;
 b=IiXiPlh4bWxSAvH7D6CGsixCpas32o9EcgKRft2EgmTSuxHmYA384pTU1lxuIKZLhkdBkGFYoHGk6dMaDD1nSGsotFYctUNmlnifkqIwoyH3m8zxtsWuK/fAJpjDy3gU4VefCo1tHQd6sHzMoOBEt576ym1QtnPSKqdXOZ+1vV2yKUV/cLcH9NYI+3X4lOeXvxciB9k3iroDfpBEU4Ha8Yv7AmXMMGSNsxoqbqntG8PJRanKBQFudSPLxhlGdD3I+ai/sdhw5+wZtXDVS4zxwODODr4MquHePzfiYXI7ojVM6Bds1lQr/ls/zj+31s1+u+oNu3mT/VMaTQCSwfkxNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NKd0qhh0Mp9LEaBKsFhmgSQ2vmOfq1rjbIvW/25DcN0=;
 b=Xo+T4n0D6PYZ4JTE8oEV5mM7kDs8uTkHamw+KoboGagk/pLXa8h1NsiIQKRn0xoHmcAmBiPmcSNKtrSwvC517DANQ6lc2z+YiFInO5Xs05GhkAV6uG8S/7PJ1M3XNduTprPGRB9xU7mjl6VoOvEImM+8H6U30QhBmM7aYUNWeMmX/hPxM010Q27ZzXQYesRIFLXOXr7GfBKMVAVSLaB2cBYwx9TguYJEgYQ3qHzpiAjlz/hdkBZ3L4PpJOW4J8w0zpWZ8aYmFj2jwiRk4dJ2K3B5zU7uTqU5cn6edNAiK+bTfTWdzkrs8rnB1aUDxY9Ur9ArqypSP5NAKNGb6aOMhA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by GVXPR06MB8755.eurprd06.prod.outlook.com with HTTP
 via P2P; Sun, 6 Dec 2026 08:50:48 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%5]) with mapi id 15.21.0662.004; Sun, 6 Dec 2026
 08:50:48 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Sun, 06 Dec 2026 08:50:37 +0000
Subject: [PATCH RESEND v2 2/3] dt-bindings: serial: rs485: Add transceiver
 interface select GPIO
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-serial-rs485-mode-gpio-v2-2-b9ea0dc2af3a@vaisala.com>
References: <20261206-serial-rs485-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com>
In-Reply-To: <20261206-serial-rs485-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
 Christoph Niedermaier <cniedermaier@dh-electronics.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796547046; l=1621;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=yEC8bjKKaOOGidH4z68y0b0FadnxW+OJXS+c1U1mxPU=;
 b=CP5csq8WNH15Fh5PxKAzl6d7l7fJxzajwcKukztc30QD/nsdP63dY92FZwb0DUgcU/pcVCBU6
 X5G41A2b5OhA8q91A1LukHzhp6sR24chxky2BSWbBUbVirPLePT/b8M
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GV3PEPF0001DBAD.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6ed) To AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|GVXPR06MB8755:EE_
X-MS-PublicTrafficType: Email
client-request-id: 07eac7c5-de1a-4f8e-967a-c2861b216399
request-id: 8271c373-7cae-4047-55e8-08df5376065d
X-MS-Office365-Filtering-Correlation-Id: 8271c373-7cae-4047-55e8-08df5376065d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|52116014|7416014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	7JlgP6S9+dNkx3udjnXsU/VZ2ER7hIGvj5tnGuvG07PATkkSz7tSAksdbONdVXNDvpB3NTRpAkp2jNYSOVHSSrC/ChdhOfjN05QldjsU3XVHNqNg6lEANHN4TUpIt6YLOLr2iOWcTB/Zr6xkgtFEFNHcMqO9LrVf/XWFBWE7KFh3mP6NN5P0PGl1lyT3M4JBiiz4xzylmGql02HcWc6T3PzZyVcZt0oKAGBi5g28cyVuFUn7ZFSMSyrh2MYWJbGMYzI0NveMVDC6owovDPFHxO1FRZMtBmw4KfZZqHFPF86tiOTOQzGkAQzAVZkwQ2MIlqoZCmqJ3NhNmPUI26KBNIM03vA4KKqoq/tAGP0RXH3582ake5nxjo9SLh46TN+K0u/6WL1OsgdhYYq1wkVSVStWkAPzfniKI0AaHWQvTRHMOwgn0EEX7DSezxcXOikO7C+XioBS/vrSoLieJjV7J4SoZ4u5N8fGjuD+daG8vq/xJgvssQuqKCizhp6x71Q1g2CUJgUiPB+hsnFxaRJyaDA2yt0M5wzJcc8BivDP1RxGVl/3kFEMvEYL8plXO4/6FoBQW2JYHEF5gZRK9hO3eVF1CcyS+W/U4G+5TWoCFoiTNG5z8SzfPQypth66eji96n6nppcCrlHdOK0v9VXtw+PhEzz2ewzoL9pUnTu6bAY5gdDaljvp1xgyLR5GkXqELjVJYqiC9xEjZwAOajKyDARRrGL0ox0714G0Yic+MAs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(7416014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QnI2YjNrU0h6NjJlVElabWpzWm1hUktnM3UrZlU3ZUxkdzZFS2pHdHRpZmtL?=
 =?utf-8?B?Y3dZaHl2Wi9Bd0I1SUlHNVB6SVdJejRpUDBxUFFJK0kwdDJ1enVXMGtocm1L?=
 =?utf-8?B?THZ5dmFnaDZXOTY3b3I1THRwcngyS01YUnpDczUrL2RSL0txQ0o3cytYZHQ5?=
 =?utf-8?B?UCtIQ2hiTDM4VGo1YjVVaXBjaGVxRVQzNkl4SHJWa3FDeG5YNWFBTmFRV2JF?=
 =?utf-8?B?cGg2eWIzNWdFZUZ0NXpwbTdiY3BLLytCUncrTy94L1RRUXlSa3Z3STJOK3B5?=
 =?utf-8?B?dEFWSWVQcVRXMGhML0NKZFBZMi9sM3hkY3htYUJmSE80NUNZWVhlbkRXVVNj?=
 =?utf-8?B?V1lTVjk1UXNTR1RGdE9oYWJHY3VGZGd0ckMyRjFpQzhpNWV3NVI4RGE2L2Q1?=
 =?utf-8?B?aEZsWlBCdWFjRjBnTDZydW5QZEZFbG5USE5QOHEyWGxHZHQxcXpUdjljcFpC?=
 =?utf-8?B?cXVWNFRwVjRiZXZ5OE95ZWUrMTFRbmt5aUdlM3lkb2YvVStYV21YUGh0a2ZI?=
 =?utf-8?B?UitTcDFmSE1IUVhyWkUzM2NmRU1HczVreXZDenVpdENVcW9kUzBUL2FrbWl4?=
 =?utf-8?B?Ym9KaGE5RkNYdU44cE83akFubGR0M1FEMytPRG5GQVR4SytZYlJOMUNBaWNh?=
 =?utf-8?B?RG1Oc3UyMkdPR0pmbG1CK0ZNR0NobDlodnp2OEs5RnBTTmxkNUNvQXJsaTRt?=
 =?utf-8?B?NU0zNEZDa2p2RXZXTlZYd09mMll1dU5nSWdRUFY5TVJkRHYzSmVCdzQ5RHFW?=
 =?utf-8?B?L2dzQklJL2E2RGdCa3FpRnlJSUt1dXdsMnlyRHNDODViMW5hREM3QlREd1I2?=
 =?utf-8?B?NWpwc3YzdnhlSUJUWG0rR202LzAzWEppeVB6V082WHdTU3lWVklQb3BFQmZF?=
 =?utf-8?B?YTdsd09jTENHMHBMR1RLZUljUjUxaWNEcGR0cXNuOWt0UVN6eHRQU2EvKzF6?=
 =?utf-8?B?cXl6UGFMb2ZyVXFzU013TkYxSDZSeXZmSGU5RENjTTRVZGlYRklidGZRUk1K?=
 =?utf-8?B?THJBbnY2bDFIT0JMT0xhQkI0eTdHWjRHeGRpZFlXdFo1UmQ0QWk1WlVDQXhL?=
 =?utf-8?B?V29wMHhrOXdFWnBBY3BGOGZKU3pxRTJMRGE0NC90N0E1aC9iUHdFTXZQQVl4?=
 =?utf-8?B?NkRMUXNORXJ3eXpvQmx5MGFFVC9GeXRpc2RRbGZCZjNPSjhYVlR6eCtTNm0x?=
 =?utf-8?B?WE1iUm9FdU5xK0lTNEVXbm9CVGM0K0N3aWs4bDhLdlFac2ttaVZ3UnZPdlJo?=
 =?utf-8?B?MHp5TXNnUUxqTWVuSnlwMGE5MHBXMDRNS0pBZ0IwUlMxU056aVYyb0hPemtH?=
 =?utf-8?B?VUxPZHZuZ2FSNWl0SlZhRWhwblYxVkRRMFE4SjgwV0gzRmlsRlBwS0FLWmtU?=
 =?utf-8?B?REhRWS9iVlNiY3kvRWVydm14MVBlOTFNZEwrUDVRS2JDcUxFUGd1Z0QwL0pk?=
 =?utf-8?B?N050TmkvL0hUVkVwcTh4c0ZRenJkRG93ZzNtTWJCaDJjZWVFdVZndzFaMUxm?=
 =?utf-8?B?blI5ZmpQNnYxWno0emlkaG92cmRPQ2grY0VPZXp6S2cveUtjMWhRY2NDQlNQ?=
 =?utf-8?B?ZlF2TVJsYlRFZ2ZQVmlaWDFqT0ExWTNPNUZXSEZXc0Z6UTRlZjE4NGtpZHFr?=
 =?utf-8?B?ZDc1QmNHMEwvYm1GQjlkei9ueHU5dHJZbCs2SHV5S0VxcmNWYVFUVjJ1cFRC?=
 =?utf-8?B?MU9lZjJwelZEL3hYR2UwenUxRG9HZ0JoL2tWWVY3ekYxNEpxTFM1TlQwNnd2?=
 =?utf-8?B?V3FHSkd1SnpJQ3Myc3VFSmhydFlTd1k5elZmL0dZdHh2STJaK2xqOWEvK1Bk?=
 =?utf-8?B?MXJJTFM2Mi9wUU0wdG9UeVRqUkN6dXA4NFVUeUs5ZW42aU1KVGFlN2tLeVNY?=
 =?utf-8?B?QU5CM0EyWUx1dkhtTGlJUjJnQ0VnT2cyRy9DQWVyYWwrU1FoZ21xN1Z4SWRt?=
 =?utf-8?B?Y1EzMXVoSjNqbHl3UmxnSGtTN1VUdHlHVVRFWENsZWw4M01WMXdKZ2lPUXVj?=
 =?utf-8?B?L21RYW9OalJEQmdsekpFOGJHdFBGclFWOThiKysweE9FY1pOWnpYMHdtL0l6?=
 =?utf-8?B?NWYxSVhzTGMwYUJpRmNjVmdad29Vd2I3NmdCSnlaQVFPS3Z2elYxV1JjOXJk?=
 =?utf-8?B?b01WUTNQNkthbHcvaFRTY0NiejMvTWgyb2l5N3kvU1VyWWZWU08yc01kalRG?=
 =?utf-8?B?OHQ3djdDMlFiakpON3duQzg1U0w2eGVlNStHam9rdjhoZldrbDliZFp0bUVL?=
 =?utf-8?B?cDJIZWl3WVBDK0dxV2FiR2RqWUJwbzZwT1lCeUczeUt0cGxmT1k4UkEzakR3?=
 =?utf-8?B?NTBJM0NmL2R4cjE1RDh0d2JmMGNteHE4UnFWMG0wN2RYcTFqaVJTNmNxWFpr?=
 =?utf-8?Q?2NLrYTkd2kan/3/g=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8271c373-7cae-4047-55e8-08df5376065d
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:50:48.8427
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CQC+LTuDsjGXOgPmNwHE0koxwGlmaJZvnvKwog/Vp28HFSZf0HnW9PI52VTEafrfO3j5jn+PqOrty1qE54qRtPbLAy9259DvdOGjcNU8QHs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR06MB8755

Multiprotocol transceivers such as the LTC2873 provide both an RS232
and an RS485 interface on the same bus pins and choose between them
with an interface select input: on the LTC2873 a logic low on the
485/232 pin enables RS232 mode and a high enables RS485 mode.

Add an optional rs485-select-gpios property for that input, next to
the existing rs485-term-gpios and rs485-rx-during-tx-gpios. The active
state selects the RS485 interface, the inactive state selects the
transceiver's alternative interface, RS232 on the LTC2873.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 Documentation/devicetree/bindings/serial/rs485.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/serial/rs485.yaml b/Documentation/devicetree/bindings/serial/rs485.yaml
index b93254ad2a287ad496f791e3ee90eb9defa0609d..2b5fd405e164f308b6036331edce7eb61da2f3ff 100644
--- a/Documentation/devicetree/bindings/serial/rs485.yaml
+++ b/Documentation/devicetree/bindings/serial/rs485.yaml
@@ -60,6 +60,14 @@ properties:
       the active state enables RX during TX.
     maxItems: 1
 
+  rs485-select-gpios:
+    description: GPIO connected to the interface select input of a
+      multiprotocol transceiver that provides an RS485 interface and an
+      alternative interface, typically RS232, on the same bus pins. The
+      active state selects the RS485 interface, the inactive state selects
+      the alternative interface.
+    maxItems: 1
+
 additionalProperties: true
 
 ...

-- 
2.47.3

