Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033800;
	b=KqZdmlRfGCSJuOeWVj08YWSj/MrVesCBYgT9mdyX0179S4I6LifV5babietiDgluJewZ
	 7wb6Aa1GHMVyI5udnLuCTevc9sJTSTHSfGIyFB7ZEGwRx7TlSnY4JAAdpq3ucAGaTqx7Q
	 mDfUPPZRbFIt+zp5F5bitZLHg5NDfkSpqE1XccTOOQl/TLlSo2LumAMuPLNOVQ/XQtr36
	 3kjGVgiadnda6yaZBFD/JzZzEE3+GbTL/wbX40qkaH44FVkhUAqdq3w7hwxro3Iq8q8hl
	 6Wf96oWplSCNTPovTzn2PguPFH8u1qUJ4pRzN/kQuj+53en3uIx2rkFiLbb8itfANtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033800;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0wQbVfA2Uh2T0gQI/52AmaWcwzSPwBMg8ojEEBoHICI=;
	b=3ovf6hSVELlGAt3w/xm0m6RPIMWYH8rL1006IWjFlwBNm0P61Fnozx4HI5AndZ6fnt+Z
	 BPQekZ/3bIQDtx8eLLtrDTyrKuZ6B1iKz7jd9LnN9NSjRSBZ7cIljpQpE3X0Fo6P9Ygp4
	 zBk88Y2J9UsuFJx+fSLWqVpxGY1QT68TTXqN5gewLeHAHRcAtUGZd7sPqrqzdh8EinXN/
	 VebUWcdgglA0pv0yAUpTnOfVRGC9FzyAM8gQvdoc3RqZQAOTuLuwPDy66U4ni/MKPIXLp
	 jb/et00KDyiNIIQ97CQKUwO3TblfMf4K8RxyMNyaBdrzhexSuvUIgtI8CtQTSvUdzQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pfasPVyw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.11
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010011.outbound.protection.outlook.com [52.101.228.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB54606A331;
	Mon, 30 Nov 2026 10:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB54606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pfasPVyw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPja6tXTgoB75lkJCMfbVNBbMWwZUyoaU9IP+2Fi6hnCepyV7ZmfLUFOxln7KUQg7zoLx+JphVEyTIcPmZgwBd7WlgmPSXwH9vn6IDD0hTyxkLetBD5uBXAiIwjBMSqS70OjCq7IPNaaS0O7PQIPRR+p2xVBMHARo3tM31DvEHfqbVWdCpoKWQA1PR++c6cJxNMAwFwkMU7Cz5URdyeY72KnjG4n9LCwHoIK0sQId0E0nvS727LfJu4W/U6xVJWhKFhSXPt8ceBO+kE9MdkbUIQTCGdFU/Umydec+ghmvkzNoEUAP/hPHjpyw7sqzSH6gAdrw4iMOcex48rUGb2Vag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0wQbVfA2Uh2T0gQI/52AmaWcwzSPwBMg8ojEEBoHICI=;
 b=AjLPp0uktdxl1JR+RkC3VMNHAJp6tgveA6CxWdzjcJADuq74wbUHQTJw1mb/kovvogHlqEGghH3SRqN/EdoZtEGvflhsstaFarhX5v29LpxHvLyUESdGsf6+BkgPhhoYffhv63lPF/RHlclgwyGB1gESuEEyGttmInKdlov//u4wNQK3skMLAkFj0BuvBO81oBGqcUorel9n4lIUj2hbfnd160YnMJOJnsxMG5jpHM+JasKIbIIr8dMQ9r7iCXMfMDsjp2HfGgYVoLO/oytvU1SBIwHAA4PStZHB9ChzXscodR9VEpDWNQQl5ifoOWPX8F7nf5BHrLHHeQbOyb96Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0wQbVfA2Uh2T0gQI/52AmaWcwzSPwBMg8ojEEBoHICI=;
 b=pfasPVywkR3Vf+ULoPZEZPSnV8Elav2dCE3YnGVA97jWZxF+VMQmc5AdHweIWfYbWsJCpHgJeQGvjNLqHtxP+plAvYz+NXbhoGMyrb1Ot6+mvwKLVYkZfbhBkNKcPOZZ9M2FQSvnLH7LWWlYfbULkifs4pZz20rDeyG5QJ/mxPQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TYCPR01MB11991.jpnprd01.prod.outlook.com
 (2603:1096:400:37b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:16:36 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:16:35 +0000
Message-ID: <6b9ff20b-992d-4c3c-a26a-28a3cc809e7c@renesas.com>
Date: Mon, 30 Nov 2026 10:16:26 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/7] Fix transmit handling on SCI/RSCI ports
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>,
 Au Dang <au.dang.jx@renesas.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Thierry Bultel <thierry.bultel.yh@bp.renesas.com>, stable@vger.kernel.org
References: <20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0206.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36d::12) To TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TYCPR01MB11991:EE_
X-MS-Office365-Filtering-Correlation-Id: 27bfc502-5c7f-4c83-2920-08df4ecb0358
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	fgdWpsMvo3/MODcgpr52eCx86Bag6OkI64556nup784UAlkbGdPDSH8PfgB5rBsDSw+mVNLY0OHIaKFGB9qlv17KNj4S5Mw6UOIyeqRFzH7mlOiJywIKYJSma/8UXG5FN7sZjN6fLZKMT233tvzcJBJ0ctDaqVBf2txF3BbUdGmDOHMK1ANz3I0Lq9CH6O3kCg2LNAPkEW61R862JK+cUw7yFuc4ImP5slS2LykToKLjDpkBPVdB1GBND2RE91YzDbwRswDI5HO12KITDK//tkySDtw4k08FcubwtMWXBGU5Q9OIWF9BYUP/c+yTTtOww2G9QziS5GtB/dIf/aJJOr+lCKN2yi9zDd/VFiDlqNA11ZItWA0SiZ6j3A220GEi8nIyrwjDovCUl6yEjCUQICe9RA/b1Szc7rg1mVabEIwUyYzKdLDYOxIaMpNTQo57tfWi/gNqrlCIsSKiIW+i3vHl3MAEQQY00g7CbskGbP4X95Ym+pSMwTbMflJ45sowRz2nmpMxeLjeWFyrkwhH3JVQrkJefpQbWy6+ZLBae98q+mPzM745RReenSKxN59HhTBLVHQ3xc5DsSimHPccxh3gC3JKN459hhBny497tkMDcqkM+wrFndFN7zzGNGIe
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VWNRRXZaRk10TFU3b0ZXYitLTnJjWVRLMC93RVJXaGtqMHNja3VZcllhajM4?=
 =?utf-8?B?bzV5bzhlVHEwcHlBc3JHaXY1aEx5U3J4bHZsS2paWHAzajhNWEcxSURJemR3?=
 =?utf-8?B?K3ozN1ZmdlRQK2NHUVczSmJIOHN1bDFRSkF0N0NqQWNFOHFzdlJCRnUvN0tH?=
 =?utf-8?B?NzhTT0VaNW5NQjRVVEp2LytQUmhSTWVaM3hYUnlFdU5wNThlN2svZkhpSnVR?=
 =?utf-8?B?WXBZN2t6dm1mdEhDRFpCSHdDU3ZNMFg0RUZFK0NRYldpczdKcWgwUUVOblpp?=
 =?utf-8?B?aFFnQjZOU3lWL1c2cHhmWnRxSjFNdUIvRnBjdjhwTEZBYXYwM0pFMmw0R0I5?=
 =?utf-8?B?S2NYVHh4WWFoTUhOMkdGRGkzTWVpM0JmdDNNMmUvUXdjVVB5QStkWkRtTllX?=
 =?utf-8?B?YUQ1ZjhvMysrK2NabFJIVVNSNVR2ZllTRnkyMGZ0YTk1TVhyaWRUZlp5dEh6?=
 =?utf-8?B?K25vUmJhamJ5WnhTNU5iejNjdWxKNERWY1p5MCttVERvd2FTNkNla1Q4Y3Qy?=
 =?utf-8?B?SUhjSDd0TkJNcmR6UmFzZEd6RnVrSUN5eGlTMWxVQ3lraHRoSG0xNGxzRTQz?=
 =?utf-8?B?dHNzTVk2dVJMZDVGNllHN2J1TmxwTEVwZS9WRmFqU3FKTGpuck0wMzgrNDR0?=
 =?utf-8?B?REZJaUkyTkdjczlINnRhVzk1QzM5anlkSFAxa0c0NTdxbHFydk5MZDBTbzFW?=
 =?utf-8?B?WmxxdEFqL1E5bkRiMFpRN1cwa0U2ZmxoWmh2RFBEUkVSdWdHU1N0a05LU0Ro?=
 =?utf-8?B?cWJnTi8xMnZQMk5Td0RseUZQOVhCOS9IT0luL0JIQTVkd1NGZFZHWERmL2RF?=
 =?utf-8?B?VFN4bWo2Y2NncEtjUE5qRFZqeG9wWnBEM3J2cFdjWGgrdXlWQTJCMU9pekN4?=
 =?utf-8?B?U3BMY0JwczR4NHd0ajRuRzh4YlVYbWF0cGZtd3ZKQnNXQTI2N1FtaU1YNkFp?=
 =?utf-8?B?cExhSHBCOHZaNnRkRGxlajBPOFpvNFo1LzlhNGlvenAzYnJlUnFxT1pWSEo2?=
 =?utf-8?B?WjlldlpxOGdiREhrNWliZ01PQ0RVc3dEV2lTQWY5ZUlHaTVtL3BTbGZId0w0?=
 =?utf-8?B?VGMvZkE5QmEyWm4vTExLTk9zS21jU2ZSTktzTTlNMlA4R1JqLzBjNkRrUDJM?=
 =?utf-8?B?NGszU3Y1cHJpS0xDbFJaaFlNSDJKWGZHRk8yN0k0SXJKM0lIdkx3OGxuUDg1?=
 =?utf-8?B?eVI1Y2NjeDIwMms5bi9hWEphY2FFODNjaGx2L2lyOUpNZS8xMEFDVXlsMjVK?=
 =?utf-8?B?Rm8vbHp6QXp6OWt3QzBBY2RLSWRRNG1OUDR6c1I4UTc3SzBIRkFrYk1ZV3dR?=
 =?utf-8?B?Q0RNelAzRHh1SHRsY28vL1JtRXo0YXVwTGE5RW9Bd2UxMHZ5dTNyTHNwbzla?=
 =?utf-8?B?ZjlBdS9iajhhTVJ6RVcySW9CZVNBUGNZTEJQeDN2K3E0N2JJQ09lblFzcjNY?=
 =?utf-8?B?RkxmeW1PMThTbG9hYWdNSXJVYy9Mcmh4YTVVNHVmVTRoc0lLaEszL0Rtc3ZT?=
 =?utf-8?B?N2RUbTJabnZiZy9oNkZ6c0ZyVGV6V2FYYmgvdFJQN2l4cFpRRVdRQ2tGUzhP?=
 =?utf-8?B?NUdFZHJIM3BLRG44S2w0ZDh5aE9Rc3NqNGVPOXp6ZWpuazZpdWRoalZ1SWUy?=
 =?utf-8?B?dGZyQTV4amJJZ2tCUC9QUU4wMkptYXAzZnN5b3ljeTNDNmc2MU1ieC9DK1FS?=
 =?utf-8?B?Q1k5SWN2QnRzR0kwV2hPRHk0TkxSSXBYa2k0Rm9oZmVLY1AzT3BVUVdTMHZC?=
 =?utf-8?B?T3I3S1grVjdqYzlJM0gxM2Y1SmpXcVJWYzlSWjdaZG9KNGVnY2JBK0h4NWVZ?=
 =?utf-8?B?UkhIbzBmb1JPcUt3U1BHcmFDRi9hbmtBMndEVjVFdzBKZnc5Q1oySDhGQXhx?=
 =?utf-8?B?MzhiblNmVzVocjB6VHJZZWU5QzQ1RUFFNUtSeENqd0xsZmpKYUU1SjhVYlZt?=
 =?utf-8?B?Sk02dGJ5eWsrZ0p4RkN6dVI2azZKQjlKaUJnWU5tNWV6WDdhMmd4bzkwU2lI?=
 =?utf-8?B?TEFwU1FUOEFTSmFuWEhPZzR1MzZJakEvM2pnUTJXNkE4Y3MyYkVuN2FTZmJW?=
 =?utf-8?B?QWtyN0d5czljSWJYeXR3R3ArM2Z4dnJkUFRhQktST3YvT3paT0x2QnhzVWdo?=
 =?utf-8?B?a08wTlNka2gvbU4yM04yb1BWNnI5TFI4VUw1eWFvZFhFSEYwZzNnbHY3bFhk?=
 =?utf-8?B?SXc4RXBIN1FqT2hFVWFiOHY5WGpMZEpVU2NmMHJUNWhzaTF3N0JyOFNUWUdW?=
 =?utf-8?B?cmZBdVpEVFF4bG15RkVSbmhpTkswWFRUTlU1a1NuaWE3UTJUZE9BK1NmUndK?=
 =?utf-8?B?VjlIQ3VacnVneVpiQjBQT0plVU5qSW1KVzhvVEE0R2Q3QTM3V2tYdFRXSkNk?=
 =?utf-8?Q?mw4js89OGkxO2rOs=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27bfc502-5c7f-4c83-2920-08df4ecb0358
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:16:35.6650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eZLiRc2e4NcLT0Xo4RLOsoQYBiMGtfxkDk2Fl6GIH2VQhTGwD593gHpJIsn2LgR6CwdvuDk7PozRNXWPZDDOO+fovO9PkoYsUBydd9Rjhsw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB11991

Hi all,

On 11/17/2026 11:40 PM, Diogo Ivo wrote:
> Hi all,
> 
> This is v5 of the SCI/RSCI transmit fixes originally posted by Biju
> Das. Patches 1, 5 and 6 retain the v3 code and descriptions from Biju
> and Au Dang, patch 2 is updated to address v4 review feedback, and
> patches 3, 4 and 7 incorporate additional RSCI fixes.
> 
> The series addresses transmit stalls, duplicated output and spurious
> interrupts on the SCI (PORT_SCI) and RSCI ports of the sh-sci driver:
> 
>   - Patch 1 removes the code that disables TE at the end of a
>     transmission on SCI, which the hardware manual does not describe.
>   - Patch 2 stops the TEI handler from turning the transmitter off
>     while hardware or software TX data is still pending, which could
>     stall or cut off output. It also covers the TE handling that patch 1
>     no longer does in sci_transmit_chars().
>   - Patch 3 enables TEIE in rsci_stop_tx() when TE is set, allowing
>     transmit-end handling to clear TE after the hardware FIFO drains.
>   - Patch 4 avoids kicking RSCI transmission from the receive-error
>     handler, which could otherwise cause spurious TEI interrupts or
>     leave the transmitter in a state that stalls later output.
>   - Patch 5 skips the software clear of the TDxE flag on SCI, since
>     hardware clears it on a TDR write and the extra clear caused a
>     spurious TXI and a duplicated last character.
>   - Patch 6 forces a TE toggle when restoring SCSCR in the console
>     write path on SCI, so the TXI that restarts an interrupted drain is
>     generated. Without it the RZ/G2UL console can hang during boot.
>   - Patch 7 simplifies rsci_transmit_chars() now that the receive-error
>     handler no longer invokes it, and reuses rsci_stop_tx().
> 
> OpenCode (GPT-6.1 Sol and Gemini 4 Argon) assisted with reviewing the
> previous discussion, preparing and reordering this series, updating
> trailers and recipients, and drafting this cover letter, as well as
> helping debug the various edge cases and proposing code changes.
> 
> Changes in v5:
>   * Patch 2:
>     - Make the commit message more succinct.
>     - Drop unused tie and teie initializers from sci_scif_port_params_bits.
>     - Enable SCSCR.TEIE in sci_stop_tx() on PORT_SCI and call
>       sci_stop_tx() in sci_transmit_chars() when empty or stopped.
>     - Check poll_sent_bits in sci_tx_end_interrupt() before acting on TEI.
>     - Prevent sci_tx_end_interrupt() from restarting TX during suspend.
> - Link to v4: https://patch.msgid.link/20261113-g2ul_sci-v4-0-6815e41d90c5@renesas.com

Gentle ping on this series.

Thanks,
Diogo
