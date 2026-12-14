Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230444;
	b=Mmf0AXj5JOZc6hsMF0NEAjuT/d4rWvdpaeW3YpXW9UvZU05QWfF0daO0GAeBi57VFeAu
	 5neAoHu0WjDuTzfzg197sENhi66/YbqChHNucZGNwBRSN3RprsW9gHGfX6IvWSgve3Ypg
	 dSCJVunmMKNsr8z9SMH9tEIWbmNPBUpk5/OS6j2wODN22Q2gZnymi0BhTGSOhzAG9OY2/
	 bmxxRR8+BIir5Rqlj+l2pRfCN6HIvGZlCouWZ2kD4GCsSOkkheawjZpCVQZ7KCXuaCXOH
	 t5dO13MCUra3iX7H7ikWS7yP7KNM1Gs/PAm1UT2ZRMdhe6w39QvNZ8l7fmaJtVBZSrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230444;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=3q2Ub0/YGWEXn/IM1RNf+4Mae/wIsTrXwSLO9t85xGU=;
	b=m2oIyFBsVOQ7K70yE5gTUH5ieCcBztTXc22NNh2k/iKQcjt/VUUvin8K1nRpe/DGjTA8
	 LERQGFIADLvFRXzjDCR8hhp1cz/H/tblBrRePSYkO3AT1o+eeOfmEXPM20jqMDeWp1/R0
	 Fc+xbVVYtmobZVwWu5u7C2zkhDt3TByqJAsm3IJGo/zrFsqGvgFQ6JCmJCf50oQMcYI+1
	 W/W+KlbKk/d5di0QV902n1bLBA2fpGgpwv2DBWL5B4Gtqy6KEoUj6kzp0ZfNADxKjGeIc
	 nrSVMuWLHBPbTB2JvT2tSjyrZ8bfaBDgH9KHDtsONkcGN5ZuI2XtTwVKgGuqCMS2vJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=RbGteefZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.139
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020139.outbound.protection.outlook.com [52.101.84.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F7E606A31D;
	Mon, 14 Dec 2026 06:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=RbGteefZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bUgYTBqF5nSZSoaTzb4lIEy8VgKx6uOh+SVviUQfDxTIS45ao4cdZQnsnpZxrqvX0Ja8EwrFR8xWUjPGAmI1oBLbyCFUGWP1Unz+A9mBZ8/q3O5qChF/cEjDWO6brnMVQj4uG7GJL6TRmmMOIUUJOHkbRZqURBz5+twXLBTSC2KoiIBGCjqG3iRF2prWmqtB00gKgl6wq2hQVqehiAf1mskCT0Kfn58L+v5JOkwObaGpEpy8wFoSN0HpBQ6645Iv0nrDdMJW9anuvN5lE9aqxo8sAyJacghsCzlLZJ6+pwV+mxQVOrkX1NX2k/pv92pX3hDGmwXACC1RHILZsPCetQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3q2Ub0/YGWEXn/IM1RNf+4Mae/wIsTrXwSLO9t85xGU=;
 b=aZajK/nhbVlg+Y4dfVEBauhukHB2QJtr8sCud7HgS6jWed2RDqny4IznxDBkp0uGN/AJNJCJzayHiobvVL2uCaIsZic3mZDpd6+takZV2i2e4fk6ct6HvYMlGevjWtX0dquQYvkPU1N0a9L2s7/f+I8M1xwYXDHP/5I/QZflWUVtl1f80amgra1jRMCTCvb6hM22g0iGcfaf3DTZyKpMERV9jeB0wrSBPeXPyDIS4Ic+C/UmWisOZq7Mz14vFsGcUtVL5omqGMxAqJ3icUZjTpltWs0uMUZz62QoTVfSTrlVuFz6lGQi699oLAXRePxSVUZDeDsN8+km+0+LClg9DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3q2Ub0/YGWEXn/IM1RNf+4Mae/wIsTrXwSLO9t85xGU=;
 b=RbGteefZCP89IAvbieaAfbL/rverudaKVsa5Wn7mlrmUAa0LcZ+snv+vX82VjVIZFKwtKlgWFe1S8hbiRZfBMKwffDcvJaREqRlzUrohIQ2PkjU4/kveuPBgeWRW5lWwtVb4neIZZqIqCRWcxH2cDXc0UNb0KTMdY+rkY5qXWzpiq/XlPcEx6XCaAmVqAbchIfHEOWqj76n5nKTGqp47ULVCKqBKuIAPeWjPt95+4cf53l+wF3fegkCnsjJYjviXSJYGmr6IGHOeBBIolQ5kyFob6kEt+b69iTBYZso/T8xFqzN81KvZYVHVT5Mm3bmomH6JDbZ0MkH//h7zeYP3cw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by PAWPR06MB8916.eurprd06.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 06:40:37 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:40:37 +0000
Message-ID: <b89579ad-93c4-4f32-a4ed-e92d5f7f2924@vaisala.com>
Date: Mon, 14 Dec 2026 08:40:36 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] serial: max310x: look at the port once after enabling its
 interrupts
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Hugo Villeneuve <hugo@hugovil.com>
References: <20261120-max310x-startup-irq-status-v1-1-aee4e1416cf6@vaisala.com>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <20261120-max310x-startup-irq-status-v1-1-aee4e1416cf6@vaisala.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GVX0EPF0009E4CD.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::67c) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|PAWPR06MB8916:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3461cf82-1d85-4979-912e-3c6df1578c06
request-id: 93bdcaf5-bfe4-44e0-1da8-08df59ad29d2
X-MS-Office365-Filtering-Correlation-Id: 93bdcaf5-bfe4-44e0-1da8-08df59ad29d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|5023799004|22082099003|18002099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	S015R8cldZFT+bxIfNhWVbaUjVqwHZLvfpNhbzGbrFoXDmEvJKf7dXjrq+Q4ni1LljMkjR4psQfEWp/szvR3K+4lGVIKFbQNgQT0BWYyJtQb7/XWW2c0JgZPVsKl4pjjoszvofHu+JqZG/i8XMPEGIzlanyPe9BjbwWiHsDgbsuN/JxPd42jBZ6hwVqYnV0NPtJuJWIEvuD64WwX1HWnkssHhwcegyQ7SgF9tvUoGZOUgHiOB1euJzsPGBjx8K6Jtw2YnxWbfWeOi6xdxpzviive8x2l+PXDiSRi6vqN3TDApuoqeI4IwPVj20pSLNj6SD6cWTir4tHd+QSKQXnAJ0Ja94iof81R0BK/77ncQphV7HPMYn0fFefZlz7FJGS78jaFrOy2qFYh8eLq022pNjzi+TePI0qI244PKe0vpfdZcOwjsqB151yEZZDn04h/t0rfJIJwrTrsAZ86u24ELNn1BrN5Hl5jgqrB6JbNwyydAOT7tI8YJ3Tq7pAB8pHalN4rRnbAZT22lIrca/5eNdDecCArj4PZDgDG2qGRX4l9ihnh6lsmhgWoQQXETafAufo9A3yfDqhCQSFFgw7aevSxh0n/UVPS8jnAF+xeobKshDK9VpiGBDYgT/Xskb8wMMpcbeUHFpDfBEor5Loqjz7NHn8STgqmqlse9o1tDdg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RGR6dVQwMkJPRERTSjdiZzdja1F0S0ppaXBZL2NBUDZUejJyZ2JOYmtVcGNo?=
 =?utf-8?B?b1hPSWZIZHhjY3UyUm94N0wwVHc1ekxITnRvNC84bi9sKzMwWUk1ZnFrcUNM?=
 =?utf-8?B?WWJTMEw4TEpiVmJyVjduWjlOMHhON0pxdXJIM0FlR0U4K0ZwUFVXbVpYMnI4?=
 =?utf-8?B?bXpOSTFPdGIwZXlVVnduaWczcXNYOGI4SnNpR21WZFNOVXBYalVIYkdTZ2Fn?=
 =?utf-8?B?eEdxWUkzRHZwdFc5dWlSbDloM2ZSNW1CLzRhSmdnMnB6V1R5Z2tSVFY4MFlE?=
 =?utf-8?B?T0lkRXRCL3UyMmMrc29CcVlvZmdNVUl5V3hzZzcxdVozU2tJMnAyenR6T3pM?=
 =?utf-8?B?eThxSDV6QlRzSk9idWxRc292Y2F3dXN6WGJsY2hDbFNSdi9WNzU2UUhZMGM1?=
 =?utf-8?B?U1dhVFdBcFloVWUycENCMjkzKzQ5bmR4WTZjZFZBYy9YSmM1L0NVaHFGOHdk?=
 =?utf-8?B?WTROQ25zYi9QRThPTVZJMHk0VGdmdlQrSzNSR2JsbXBaNk5MN0dNdi9LSHI3?=
 =?utf-8?B?RTJ3bE9WTGIyTGU4U2ZlMEVhN05RR0IvZ0NURW1aR3RkSDQ1SWxCVHN3Q2hM?=
 =?utf-8?B?M1RmM0RrSXJQQmxvT1I5N25SSFp3cUFUM3BvZEdmR2FZWnNvdms4ZUIwZ2s0?=
 =?utf-8?B?QUFSMTZOQWNBWWNoa05qb29RZUlaV3MzODNnWmVOSTlQMGt1ZW5PbUVjc2tN?=
 =?utf-8?B?akp4bnBrbmNtSXFXVTFiWThqWStZRFlhRHM0a0JwYWViTGpJaFBFZjR5TGl6?=
 =?utf-8?B?OS9LMDdIcnZGYk9ScFN1Rkd6MkgrWTdMOXB4OU02UzRIbHVTVnpqT2NBMTkw?=
 =?utf-8?B?VXBtQlVSRXF5bW9EbFNTKzlVSDJmeWZ5ZjFodndSS3A2ZEV0aEdZNzlHUGl4?=
 =?utf-8?B?dlpObGx0Q1JVNjFsWVUrWjhYeEJLQlJDcWVwNHJCZVFNWXRROWNBZVJUeXA5?=
 =?utf-8?B?RG5IRlU1NnA3dzZaVmwvNW5Gb0oxSEY5L1hId3NadnNVT2h0Z2VaREVFRGhY?=
 =?utf-8?B?TUpSOHA0RTV6bGRUV2xRT0NhMW9oNnFPV0k1UUw0YktlRFJWVzRab00vSnRw?=
 =?utf-8?B?MDIyTmZJcmJ5VHJWVzlnTzREczlKaHlpcDZHMmdCNnBVR1NaL0xrMS9CRURp?=
 =?utf-8?B?ckZ5blVuL0xZTWZabVJoWmhHNHljVnFrMytseHRJS1JMRU5CRC9wa0RyeE5X?=
 =?utf-8?B?anNGMjFndDJrTWY2V2xLMSt3SDhtS29uU3lQUTNZYTdqRmY2bC8weUpadXF6?=
 =?utf-8?B?ejN5VS9EUnQ2YWlGYU5YK3YwRDJJaXhnN0Nxcnh2SUNJcGdTUDh3WUZycWcr?=
 =?utf-8?B?VTRLQTNLY00rTG9aTkJ1SEg5Z3RITlhwbHBRNVppRncvbTJZWlNDRDd5UWJs?=
 =?utf-8?B?N3hpZzB5UnBYZFdUYXNyTEx1M0VmdmxZVjBiS1d3eENQckRtOTBscWxXSitT?=
 =?utf-8?B?ckF5bzFYNVdwaVhzWkQ1U2lhZEJKN21Iamtad1c2UDRxZlorMks2K3lHdzJi?=
 =?utf-8?B?bW5FZ05rRThPRXlDa2FycGlBQUxyTzNyNWdTTEhkMVltVyswcUM5RGxFcDRG?=
 =?utf-8?B?aEliUDQwUnJXMDgzN1RIWGg5dmVtdmhTUE85MHVwUXVKQWxMWnE4N2RybzYy?=
 =?utf-8?B?Z1FiNmRidk9Za2xVbkplOExORUQwQytFZEhTNDJGVlZSdi9sdUVKTGJxOWNI?=
 =?utf-8?B?QjE5Wk80bmNiWHQrbWtiQzBnSXA3SjNKTFVtdHd5V2poaFQxNEhLNXRMZ1d3?=
 =?utf-8?B?c3l4dFhEQ2VSWkZUcENVZmFaeW1wTzdZMU41WmlLRXVVK0hBVG4zVFdwckkz?=
 =?utf-8?B?U0hORHI1VkFtZlJLdGt0dW5GWnVvNXRJbXB6OVIvZkE2b3NyUGZqUjhOd3ZH?=
 =?utf-8?B?NGhCZFF1RXFxTHRrVE1ncmhSZ0ZyS28xclNnN2h3eFByMFJoYjIxcUQxakpn?=
 =?utf-8?B?bFpLUk1OQ2dScDZzK3FCbnZZVUNvMEtOV1ZHZ0tiTXBlNFhnU3hoWTYwbHBk?=
 =?utf-8?B?OFVaZHpDOXlIc0s5aHdPVEdWQVZKbmhjTVFONjZVT2lmOGFkYWRWUVF5L2VR?=
 =?utf-8?B?UXVoZHZsVkdXSTJIcGNFcUtjNmxhMkx0VHYrUTRSL3VUR2Nxem5qYzFEWFk5?=
 =?utf-8?B?WUtzY0prdkRqNVgyUWEydForamRxNEpaa2YwZEtrZ0ZjTVQyZFBzRS9CczVu?=
 =?utf-8?B?S0k0dXBTY2xmamFUZWlORHgvNXNxMmhoK1ZWaHF5aEZvZ2EyY0ZNbXRIaUU3?=
 =?utf-8?B?YVQxdlg5YjZqMjlUbWtVV2NsSHJ1TnpBM3F4eGVrVm1wOHl4VEtNS0hMRDFP?=
 =?utf-8?B?QWpiTzdDemhaM0ZYeGtqTlJWakkrS0l0c0FFdStiNVovcHpUSWRad0txejhl?=
 =?utf-8?Q?RJrpl2XWeJ1f7pHM=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93bdcaf5-bfe4-44e0-1da8-08df59ad29d2
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:40:37.6393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rgcfihWrdqYN2yeMq4d5ORF7OFaZo1wBEVS7UB7FsP0roM29NjO9/MTkR+dFNLW1/lvlRg/PiHc4+ScFsDMu7WdIQchtY7jUOh6AomPCM0w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR06MB8916

Hi Greg, Jiri,

A gentle ping on this patch; there has been no review since it was
posted on 2026-11-20.

It fixes a port that receives nothing after open. A character that
arrives while max310x_startup() runs sets the receive status bit, the
status read at the end of startup clears it, and no other receive
interrupt follows. On a line with traffic 14 of 48 opens at 9600 baud
came up deaf; with the patch 0 of 603.

It still applies to tty-next as of today (9fad79584d4d), with or
without the max310x teardown fixes v2 and transmit path fixes v2,
which touch the same file.

Is anything else needed from my side?

Thanks,
Tapio

