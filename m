Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232764;
	b=Z8Wl00NSNLdAQ/SULCnasrlQp9NbmyYY9QHm9M4o6kvhsH+xYYyhRcwGmo1JYThTYCdT
	 h/SxMKQ5tta0f5Vd9WtloMY3C+JzNTiXULOF1ecXgMJTkpjJuWCnikvyyfPlw0LtuVNN/
	 5xAo25KugpGyqRcpwSz3XufyvlFlS+tv/B0Y5iYU9Kuac622JfvrrIF+iw0rfSzyQoyq4
	 C40oy0m4XF3r3ry4xrF02EL0ttPJnn4edTORh4W9xys9fJpi38N4PYD3Oyr0abf2hM+49
	 76w56hcm6+s0pcW6/5brKXhqPDX5XDNKQwE/7VIha/9T2H6McayH17RFmKyn8ypab2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232764;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=bQIDuvskQUTl33m1AsbdoU13H3R93QsZT6qfV4WFLew=;
	b=PZCsp/XMNQZxGBDx80gbZAFNWFFrtLTZem+I9QMIOv3JB35E+HEZyWKBV/z4yQP6WOPp
	 T8uDxPSDH1PX5+V9J/0j/QyNGLfY3QuSyr6E6M8iKrLU9cB+pDsoFW121+DIW13x2yzcm
	 bezdyPkGNyfKW/LpBLYU8E9vulRH+enniFdLnj4+emPYMW/Tncm3hESpcDwy/eGl11BFx
	 JJPqnVf/2q2r3aNhwwGb974Mqjc8tehYMGS8RVJ/0SHdq6tu4RqjHPuBRuX85t5k2tOHm
	 Kjm3QQ+EdHNULIaC1CeTHGmKyZ0k9CpZ/AELmMjxOG5ctNZHe3j+bNyFe84nN+Z4NAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=vP3RQi+o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.134
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021134.outbound.protection.outlook.com [40.107.130.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C330B606A31D;
	Mon, 14 Dec 2026 07:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C330B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=vP3RQi+o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NFF7FX3EPmgiKdyRVx8pTxNsqoPb47VCLpxHa9Iiw5xUlFaX1kEzAiswjtZ/QZ61PB+BjmyD7NJ5eUY2FcpHwq+TVUwvV5cAPb3pdHOAZnIYL5EQXZEK9f8HLWYCJ6YzRbflm6BpQPgvbELASLvoHe3MI9FxwIhjGMoUyag2TP9SmePRt3LMmWtjkfzmLZaWJIPdswEnObtnrug2z4avEqA6nxoJeVdlZW4wMLfH9qDhzW/3M7ocy6YA4Se3/2cDCKogVtKeNLejHSTOqk0vOgQRMxABi+wJAsjrzEaGAtecoMbYg3305KJ6MIsa8k0uvqGIFw0Nc9WdQOFVwMEZGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bQIDuvskQUTl33m1AsbdoU13H3R93QsZT6qfV4WFLew=;
 b=AlR92A4JoN+9f1yzyka112fTdOamH8ikHSu/jr8+ThT0Fymvc/07qK1Idpv26wS9CFXAGhvXVoiRTC7yFnaqamx7Mece8I5h1T2ym5REdfmGKZuwwg6ZzzDEEJPMm4mieciBbVHmI9c+Q8rlyHkUtI+cIG00pbaMoxa1M8MR/eJgiCSY+4m5zYjbgbPhYsfEblrSiRv26nj3qaoZVXAwbYmglE7+6pj9CzzdYmgaDGUnZen49EYO2KeIzixKpLU3udSzt6MdYKVarycXEJzWebGPmWilruzwbp5ZaE4CdU4X0hXLzqXRgU6MBQLzvQMX3AxMCOCOQBJh3L0kBSWTrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bQIDuvskQUTl33m1AsbdoU13H3R93QsZT6qfV4WFLew=;
 b=vP3RQi+oZpsNabnesGE3IZLQzV2D64mANNZZ+7IM9MN/0f0KaY7E4txisOYh/Y1z8uFXC5MBu+wh4S3HfYXSMXjgyn0KdFsGhH+t0WW5Vt/cvefs6bav8AMNe+i6MJHRMVDSVi9oyetHaTP3o3a9kZ9nJmuPNVc6ELwC1agVcLQ8yeE7VF2EJdYPphDPNPP5moOGd5q1aMXJOQM+/kLVU4TQbaWIe8rfToJ41vBtct43XuZTx58f10G0MMTCn6MWxDoAtztK96VSMnUDS0vRM/NPBFifVzNwMq92qN5FtDVW7UDlxjkX5eSBa+jmTlaUiXrGzAKRhZV6/2JmYyiw0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AMBPR06MB10819.eurprd06.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 07:19:19 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 07:19:18 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Mon, 14 Dec 2026 07:19:10 +0000
Subject: [PATCH v2] serial: max310x: look at the port once after enabling
 its interrupts
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-max310x-startup-irq-status-v2-1-61b06786adb4@vaisala.com>
X-B4-Tracking: v=1; b=H4sIAG2YH2sC/33NTQ6CMBCG4auQrh3TKVjRlfcwLCY4yCTyY1saD
 OHuFuLa3byzeL5FeXbCXl2zRTmO4mXoU5hDpuqW+ieDPFIro41FxBI6mnPUM/hALkwjiHtvd5g
 8aJtfSm0JzfmkEjA6bmTe8XuVuhUfBvfZtyJu3x9r9D82IiAQc8FYoK0be4sknl50rIdOVeu6f
 gHWAlS9xgAAAA==
X-Change-ID: 20261118-max310x-startup-irq-status-0639806a1275
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, stable@vger.kernel.org, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797232758; l=5006;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=KzKpU9Q4kUgxXMPLhJthZnMYSyTlkTrTiNiTqN/caWk=;
 b=v84FYuYHTwduEJtcRr/UMrod08Tx417GDD32nBnjqGCcInCpyHar2y06eKVsCyU0wHT9eog7W
 7S+Wf/K+BLyDIN+bdgXe5HvBYumm7MYVSSDLfYTiY5k/Ju95vZIGcqL
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GVX0EPF0009E2D9.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::44d) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AMBPR06MB10819:EE_
X-MS-PublicTrafficType: Email
client-request-id: 25cf8a8e-8159-463a-b63f-0ebba2360e32
request-id: 3b7d41b0-c755-42d4-618e-08df59b29165
X-MS-Office365-Filtering-Correlation-Id: 3b7d41b0-c755-42d4-618e-08df59b29165
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|366016|23010399003|11063799006|5023799004|56012099006|18002099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	64oLTpnZJ0i7jo9neQ5be+AHYosSPmxHWwfVQGkgadhayYx9BZx/ZBO5+d3lxDk4rxIE15Riu/No/K3gyPebHxR0WJVIPqtEAF+OAvsj2cXDBHZ8QyFl4t+1DcUAlRc5eTzFJuWuJJBm5lz4i+2W55Y+5VrCROid28jwDGynk5fXZuIfP3QsDhEtDCWBAiyofVVZ3I/esOSTOFY/BbuVif0Ocpbu+EefAZOfuz8tGhGk6K9j4PGtHVX2Ct7ueO90tve0ut/k0Bqt2L55o4b6ZAstyl8YMocrkrOK9mtewkifQj+J+1TCDEjAnDpwp0ETFIBzTaul2UjGaybcxCsp4YGdBC7DJ+2vtZluVtUdJb1LV1YAHbj4JmFNTdi/MEhuO+L1aiOYFJISkDLtP4K1I4Vojgw3iBrG5akN9L/YTNXx72yt3aknWTNKPdhCEHkwTCH5ugOqp3jNOhAiFG+AYO5MTeeNIe2NVKTWUNBByrxChWZYrTwyfSc/zLE5nhdQE7Jm08StICWKAwdxpdXL3x5U4+mtOPiYoP3jGINjK62zlju96RlOfXDyGdDoBW/M775fqAwN8ES5mMLOaCGBKZKp2EywakPjzp2yzfI12i8bp1atNclL/A+tpTBb84SxsZ6VSm+wSPt/iO9FikIokyxRLGWsDFbfJg9iWOz49f8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(366016)(23010399003)(11063799006)(5023799004)(56012099006)(18002099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NjNMdGs3WnRLTXd5YWF1VFQ0YTUwbW5acnRzTTVlNWhYMDVrZnI2alc3UUFx?=
 =?utf-8?B?cUFVNVdCZmpkSXZmWVFxM1M2NWRFaitCY1QxZXdGL0grSzJ2UXlmVUF6cER1?=
 =?utf-8?B?M1kxaXBqc0lMejhOcFM1RCtoTEx0cTY0ZEdkNVpVZldETHcyQkIwMVJXWE9z?=
 =?utf-8?B?ZCtlSHExSkJiM0RRNTVxaTZxQ2grUUpQS1g0L3Zpa0JZbU9mb3JhUWU3Qlh3?=
 =?utf-8?B?elhibzdRczhUeU1MLzZsL09mcGs1dm5XazNRL3QwTGE2bERERGQzZGNCSW9a?=
 =?utf-8?B?Sk9IKzFDb3gwMG5ueTIrb3cwNnYzS3BNV1Q4NXl1YjdxVGVkT2JwR1M4V1A0?=
 =?utf-8?B?b2J5dElUQWdNc1I4MmhzZC9lTGFKRVY2Tkt2bCs2TEZ3SFQvekZ4d3JnaVhL?=
 =?utf-8?B?eVJRUmdDdERyYzk3bEFLMmU0cUYrL1JGN1l1L3pNZTZHNDJtMVRWMG54aFY4?=
 =?utf-8?B?MmFFTzZoUHJMbEUrUHFYUDlhNy9XbStKMTVGd3hhNkVkYnRHSkNsb2pEbjhz?=
 =?utf-8?B?VitwNXVEYXhPY3hiU204RFVUM1YxcGVKWXFyV3R1clFJN25ENFhlMHF2TzhC?=
 =?utf-8?B?M0pQcWhTWlE0K1kxS29oNEZsMnZPYjI3Ukp6NVMwL1RoSllCRERzVGVvN2NZ?=
 =?utf-8?B?ZXFSdTg5TEVOZHBabVB2cThqcXFGYURPaUZ6NjdoRVFyYWN5L3NDQU4vWDBs?=
 =?utf-8?B?NGRyWTRKTVRicVRCSERVRzl1cDg2QnBxR3h0ZnE1V0xLZlo5RkdiT3VNWWtp?=
 =?utf-8?B?MkpYaHFQY1ZKWWgxaGlDanBjUEx4SHdyVHlxNjk0MVV6dU42TkpsTG5LRUQr?=
 =?utf-8?B?aERDU21IeTJNZ3ZMK1RFdlpORXBqd3lqTjNnb051dHNUdzh6T05Ub0Zmdit0?=
 =?utf-8?B?TmN4dGRLK2p3TFp0MkdmamJFMmFBRGxtYVpqeFpyQm9ZUE1ZdnpZNngxeWx5?=
 =?utf-8?B?a1h6Q3Q1dkhEaHp4eTY5dGE2VC9DU2pLeDdJU0hMeExKemlFZUo4c1BNVncv?=
 =?utf-8?B?anI0SmQ2aGJoWEJGeEI2dGNZWis0anh6V29UZi92Y0JmcHQ0dkNOTDJrVW16?=
 =?utf-8?B?WHhqTGhEbVNhR1M1REV0VnNjblh2bm5yN1F2elhHVHByRG5XelE4MEVIdVZM?=
 =?utf-8?B?M1FkcEYxUTVwMU1xbDJ0MXl5NVVLc1l6UWF0MkNpMTNCOUhMK2RPanFaK3FN?=
 =?utf-8?B?TDVHRlR2UWY4QTlQdG1JLzk2OWIxWG1VN0gyN1VPU1VjVlNNVDhIM092cTY5?=
 =?utf-8?B?d3Y2ZHJaTzNTK2FVNG1OWllqTlhEWGtBRVJFaEZUVzZWU2JUczNlZGVGWnlh?=
 =?utf-8?B?YXJydnJPQVdMYXVZZWhjbWZVMGk5ZDR0YXFnL2N3enpobEloS3RjTEJrNjBF?=
 =?utf-8?B?SCt4bDJCVTVGaENFejNLbTgzSlVkWEJ2QncyWFlhYmJnVGwxTkZ4NWlBMFU1?=
 =?utf-8?B?eDFLekdyK3A1cmd3SUtScitwbG1oOHVxcHN2NjdiVExqQ2VGT3JvYlRZNUVQ?=
 =?utf-8?B?cVU4R0FUNzhTMnVsd1gydlZhSEt4aDNOZ1EydkgwbUdXMmFmUHkvK1d2ZTVR?=
 =?utf-8?B?Wkw2RjNlRUpRT0tUMWFYbEJFdSt5cVZqNXpnU3VUdlpwVHk4cTRWb3NITTE0?=
 =?utf-8?B?NEVNeXd0Q2tORjlJODJ3cVowQ0RtV3FsL1BoL3RodjVyMXR4T2pVdWROYjUz?=
 =?utf-8?B?NnFnMm9PNWpDdVV3ejJ2OEM1d3ltTmVzQmphSzNqOEpROE9QYzYzZzBHSUw4?=
 =?utf-8?B?VGpUdEtLSWtEd21RdllBK0JRV0J2ZW9kSXpUVmw5aDJYa0RJMkpkTDFUejZl?=
 =?utf-8?B?TXRLWW1DbHI1OEV0NlR4SU81ZTdDcWlEb1JxVngyZU1sVWMxbUpzNVV2aGl1?=
 =?utf-8?B?S09hUEpFUFQ2RFFqTmRyY2tVUWtiTFZ6R0NRcThYTVUxRSt3ZzVCalFrcWx3?=
 =?utf-8?B?cEI1WHhpbWIrSmYvbHJwKzNjUVpjeXNIR3lRd3U5djV2NjF5UTU2eUI4amg2?=
 =?utf-8?B?dzk5L29KSFBPTmlZUGFQemNLZ0hybEk4MWRielRLSWdycVdSRUhDcTJ0UlRD?=
 =?utf-8?B?M2NjSjFVVEdXV3dHQjdIeVpDVG5LaWdaemNRZHlzcFU5WGFqaUdGeW1kN1Qz?=
 =?utf-8?B?bm5oYURVaCtKWjlEYVg4d1FxbXhCeGV6ZU50WFBTVi9mcHNvbEFJMXpwWFkw?=
 =?utf-8?B?bHNjWWJDODVtdkZzeFpiclNKN0xBd0NETkxBNVgvUlEzZEJCY2tGWUFBZVho?=
 =?utf-8?B?a2VDVklKTDFVQ3ZXeHV4NzRzTVJEMU91aStVaTg0anU3V29hdlF2RjZmNzFX?=
 =?utf-8?B?a28rcnNLTnQvSldPLzF5aExkaHdWUTZLQXRwWGt6dHowd1VmdVAvRnJ0NEF6?=
 =?utf-8?Q?3AWH81Ayd53/hWvw=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b7d41b0-c755-42d4-618e-08df59b29165
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:19:18.8998
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w5yUYvT5q+fvc7mUGcXQgcWV9EB8HAR2tbwiY3mH4LAp5clFgfqUwGG6IRiKKvTDXtdAkivn49pqSf9bveedBj9snCp+w5lCKr3z1yU+5J4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR06MB10819

max310x_startup() reads the interrupt status register to clear it
when the receiver is already running. A character that arrives before
that read sets the receive status bit, and the read clears it. The bit
is an edge, raised when the receive FIFO goes from empty to not empty,
and the character stays in the FIFO, so no receive interrupt follows
and the port receives nothing until it is closed and opened again. On
a line with a continuous stream 14 of 48 opens at 9600 baud came up
deaf, and nearly every open from 38400 baud up.

Wake the interrupt thread once after the interrupts are enabled; the
port handler reads the receive FIFO level besides the status register.
On a chip with more than one port the thread only visits the ports
that the global interrupt register names, so mark the port in a mask
that the thread takes in addition.

Behind an interrupt controller that uses nested threading the driver
has no interrupt thread of its own; the wake does nothing there and
the port can still come up deaf as before.

Fixes: 10d8b34a4217 ("serial: max310x: Driver rework")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
Tested on a MAX14830 (four ports, SPI) on v7.4-rc3, with a second
device sending a continuous stream to the port while it is opened.
Without the patch 14 of 48 opens at 9600 baud came up deaf, and almost
every open from 38400 baud up. With the patch:

- one port receiving, 48 opens each at 9600, 38400 and 115200 baud,
  run twice: 0 of 288 deaf;
- the same stream on all four ports of the chip, all four opened at
  the same time and one opened while the other three receive, at 9600,
  19200 and 38400 baud: 0 of 315 deaf;
- 24 opens on an idle line: no interrupt and no CTS change counted.

Reading the status register while the FIFO reset is still asserted was
tried first. It cured the deafness as well, but every open then raised
an interrupt and reported a CTS change that did not happen.

irq_wake_thread() with a mask that the thread reads in addition to the
hardware status is what pciehp_request() does with pending_events.

The patch is independent of the other MAX310x fixes on the list.

The patch was written and reviewed with help from an LLM assistant
(Claude), used for code reading, review of the drafts and the test
scripts; the analysis, the change and the testing on hardware are
mine.
---
Changes in v2:
- Shortened the commit message and this text. No code change.
- Rebased on tty-next.
- Link to v1: https://lore.kernel.org/r/20261120-max310x-startup-irq-status-v1-1-aee4e1416cf6@vaisala.com
---
 drivers/tty/serial/max310x.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index de8a1f05cf30ed121e5d62140f2e8dccb851a4ed..cdd1655c9f35c51e0559d8c24b3bfd7c1fb79ff8 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -331,6 +331,7 @@ struct max310x_port {
 	const struct max310x_if_cfg *if_cfg;
 	struct regmap		*regmap;
 	struct clk		*clk;
+	unsigned long		poll_ports;	/* ports to service once without an IRQ */
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip	gpio;
 #endif
@@ -1076,7 +1077,7 @@ static irqreturn_t max310x_ist(int irq, void *dev_id)
 			WARN_ON_ONCE(regmap_read(s->regmap,
 						 MAX310X_GLOBALIRQ_REG, &val));
 
-			irq = val;
+			irq = val & ~xchg(&s->poll_ports, 0);
 
 			for_each_clear_bit(port, &irq, s->devtype->nr) {
 				done = false;
@@ -1539,6 +1540,7 @@ static int max310x_rs485_config(struct uart_port *port, struct ktermios *termios
 
 static int max310x_startup(struct uart_port *port)
 {
+	struct max310x_port *s = dev_get_drvdata(port->dev);
 	struct max310x_one *one = to_max310x_port(port);
 	unsigned int val;
 
@@ -1595,11 +1597,19 @@ static int max310x_startup(struct uart_port *port)
 	val = MAX310X_IRQ_RXEMPTY_BIT | MAX310X_IRQ_TXEMPTY_BIT;
 	max310x_port_write(port, MAX310X_IRQEN_REG, val | MAX310X_IRQ_CTS_BIT);
 
+	/*
+	 * A character received since the FIFO reset has lost its interrupt
+	 * to the status read above: have the handler look at this port once.
+	 */
+	set_bit(one - s->p, &s->poll_ports);
+	irq_wake_thread(port->irq, s);
+
 	return 0;
 }
 
 static void max310x_shutdown(struct uart_port *port)
 {
+	struct max310x_port *s = dev_get_drvdata(port->dev);
 	struct max310x_one *one = to_max310x_port(port);
 
 	/*
@@ -1612,6 +1622,7 @@ static void max310x_shutdown(struct uart_port *port)
 	scoped_guard(spinlock_irqsave, &port->lock)
 		one->tx_teardown = true;
 	max310x_port_write(port, MAX310X_IRQEN_REG, 0);
+	clear_bit(one - s->p, &s->poll_ports);
 
 	/*
 	 * Stop the transmitter: the character in flight completes, data

---
base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
change-id: 20261118-max310x-startup-irq-status-0639806a1275

Best regards,
-- 
Tapio Reijonen <tapio.reijonen@vaisala.com>

