Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500056;
	b=ib9K6znA0p6Zo/zD2if2pTHyrUQL/rrH2j83a8bn2b+V0cX9SXVDx/n5cdMAyPx+P3mM
	 pXituLpcxm6z6HX0TMOzzpk6iYKeRwawQh5WStL9nsXELHby14MYObAb9DfPDhYsbrdvD
	 76u8GtTUZzfkmTQ1IjpNuBhj1oSVH1oICzlL2zIO4BAwanYiL/FvZfD1ifM50C4YKVjjc
	 E6lfHx918cP4vQDVf5BY0xIdCNMkuaS9/1/pxYAwKDyv9NwHqdAIsbT3o0c1O662OqJQl
	 4hFlgNtoQWUVJNpHChjn/nL3jtFpnuyZDGZXWd63aGzjWCZWZGINpYOw1/98W4bnK5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500056;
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
	bh=BmWtciuicJexX8pYpqorFd4RIEk6AszzUVYCz2wdNq0=;
	b=rUaHrFKWDjkhO1D4zF7vteaXVqDXy366Ev5RrWd2BH3FVWEZjVfL9QU5KdZMgHPQE4CZ
	 DlCA2JpVxfSQKw2OnBm7GXyqN8Es3Nw6BE08UcIPq0l9KtObmp9btbOV7PHeh6Yw94LFZ
	 /SGGBSoJRY3ou/RnZQ1Xilbg+/PJ29+tFyh1qayNxOsPso+yPDlvjnMs444uDXdBeWQ1j
	 12md2rIwPLAj1ANV6UHt4QVYFj7ji9+vHvTm3IcGKaCKsAPIEwT4tQhMR0yQn8IXAsz37
	 Zrk4K12rCq5+VbopBsurg+BFXkR9wTEEt4EnJilaez5djJIXEWE4TC0LPEAJmEe24MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=ekfArGpq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.132
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022132.outbound.protection.outlook.com [52.101.66.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FB8606A337;
	Thu, 17 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FB8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=ekfArGpq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nNkSiLdjHqnUYEAkXS95Eg9K45wewxHERTv/qXNXSbsXhgC+wqyROp/AF2X5CMaR2Smw0A6sSvzLgd2K0iuBKXgMIXc118RU22pa9We9Raq0r7UYHWL3AX0ILt9PjPmLYQ6MS89JNJpAhH5BesNbKYficGUSsxD6ER8yi51FuiK24i/4mD+drcqVcneLm76IhgD3CfRZlOU6Cn4jwfErNSNrKE/hXf1qnvWNbGeHbTBKAuSMOXU747Xw8RepXmiVJyC864CewIx+SkRqMRkgsXwHEEUlnL9sr9KjENNSR3YqUj2QILqgBI6QU61P94V/u0XAo8U+V94BMlh+A8XyAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BmWtciuicJexX8pYpqorFd4RIEk6AszzUVYCz2wdNq0=;
 b=BAUp2SP1xPHgyyR+pghwDqIOY44fBdDtt1KR6tXhy9ap+xYFDdnwDElLe6WY0PmEDxzmqytb3T/q0scJCySBSGANrh4+u0l9/rQ4rA1MrmZcVJnA+YcME6XTVzPcCafGLpRbksLokH8X2U43e77wBmgvbidRU2IEkIwKEqBIBjj2i8PH9JwAuhgdQGzyD7bDcNzhTA8qAQcK81onlllYDn07zHyRxrtfMobtgH/0vNWgtmq8Yas7AqxN0N+uCIsHxP1pVQCpa5gi/KxgPZ0B2f76aaAJeLXRtykE9pmyM4GxVKG3yQ/NnBFtgA9R8VgWyihcCrpUezzhrhLbntqXtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BmWtciuicJexX8pYpqorFd4RIEk6AszzUVYCz2wdNq0=;
 b=ekfArGpqmWmh33jvE5G9tYh5yGqtgGpeoEXmiut2V2D4uG9SWmgd8l+g2oxGlehtsDB2rtbaNfZ3yPwZNmblWrWKI+b+mi1KjkKw7UfwA1ARFvp30ToQKuHZfTbYLq5RBoGErtmJdWivnv8W3p1Ulo66SZ2jOqfjORTAfbYmMAjXY0/BhvQwrSeckrxlK0u40v0EN/970E4Y1rJj7VOYw+jrbSOV1n0Vr9m7U9cnY9h6ZU5tJyXLDgRK5nN31Si8WGl7duaOGmQctHltVdvq4Dy8IgOn4jHRhivRwE68s2epyhAvCFS0G5YnC+DQneZcLEMiVjYWqQzjKU2USJ+W4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by GVXPR06MB9280.eurprd06.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 09:34:06 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:34:06 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Thu, 17 Dec 2026 09:33:54 +0000
Subject: [PATCH v4 1/5] serial: max310x: do not advance the TX fifo past a
 flush
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-max310x-tx-fixes-v4-1-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
In-Reply-To: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500044; l=4626;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=S2OvnDxGJPvlk7qNOgsAQ6p/zqXur79MioFYLRixn04=;
 b=eWziRC4VjEeMZAq+doaGxFD76N0srOqZwdknEhctJ6fhuagyrfo8oL6PEt2aJQ/f8S73Ok0na
 GOPW2iSgJz4AJMBBBTGnzvFamBNQGWcWCgDjSLo+0fS7q+3Qoxgz3Z8
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GVX0EPF0009E2E3.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::418) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|GVXPR06MB9280:EE_
X-MS-PublicTrafficType: Email
client-request-id: a5e88686-d303-45da-9c12-b8056cee9827
request-id: df48f830-6045-4ef4-7d77-08df5c20e4ac
X-MS-Office365-Filtering-Correlation-Id: df48f830-6045-4ef4-7d77-08df5c20e4ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	eUv/laJaCxNolZbiv4aELknSM893PnRAcx037cdwYm5VEc2PRUOvisxbt3q2tVW3Gwvj5ht9jY/SFCLYyc4xY1Iv4iebpE/rx1X6TeO3OV2JlPhgkKtb3044MonfalHh5Hr5s+073JBdFxdgIGrhBRVd88MqNyrlZwypiTDVfxpqAhJgI9k2pIOzHpaWddouvIrOfb6efhXX550eyTv7lqZfYO4ePBxJI9ECg10g7cgrnHQrEs5zRCZ42pdrQNpCpHqUm01rDmipeRLTvuptbRG2SD9HFq3Mzuru8M7s0YLbdrCVI9rXn5U06uOi1/RwqfxXr20CzZyfjTZecqEcDJHEtHVyx3lBBGh+Wk0Ghj6SmrMOfRd6xMkszDwTrvSY3NznKWyUneWvGmuBETZp+90a0WsR2xdFGMhCbw6GqhzFk8/70LquxeUb0fUyaiDRGfglx082QDzPnCkxj3ix9XZmkE+cL0FMe+szsj/95PJFHhJrMZDsP9GCANpR1hvSf6tkE1CMkvI+ehaWxyamkkuM54RoVmVoquJdcaNwMPggjDOXB5ix86cv/dfVQeSafPeqs2mB5QXPu0OOkWQ5DLGr/1Xtlxg/wTcM/8GBOPz8dx2zw8a1RseLvuWwBO7TsTKeV9WkQ8T9OpOgxaKM1mP0wA558g8hlldj5qWASr0xWfEYgbd9HA8Fltzkw2H4scEALLZ4uUqHddisWPV0sGzVkKzjhe3sYvBoe+WXHpU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QjJBSFdmTGl3RG95ckFNYXVGSUNjMFRhclg4MUgxY2ZUOVNmVUVFbDZPcHNo?=
 =?utf-8?B?RTRnbkEvMXp6c1RGOXBCT3E3a2hmV1JBcTRIOGppZmVhU1M3Q0hvT2NLN2I5?=
 =?utf-8?B?aUxDNXdNd0VRT0ZYZEJHSkYzMXVvM3NYU3hBbUJzZjliczBsdU1zeWpORnlY?=
 =?utf-8?B?QTljWFI0QXFoMm42UkIrTmlkUnNtOTBDSVlNQlJlb3RBSFNRZldHWUd1VTUw?=
 =?utf-8?B?QTBvOEx3eThkaVhSODlXUElZaE00dzNYWDJlMS92YldvTThTayt0SzliNWcr?=
 =?utf-8?B?ejJxMmR2Rjdta3g2YXdjZHV3UklPMGlKN0F1Ylhuc2Nid1dyTGpYbzU1cmVr?=
 =?utf-8?B?UWhSaktqKzFIcmtMV2JCeUVIN2xycDBNZ2VaVGZ6V0cxOUdaVzZHeXVnS09W?=
 =?utf-8?B?QkIvOTB6bHVqNDB4cG5RVElMZ2phcktINlEvQlQ4WTJDWUtJNWt6eFRyWTF0?=
 =?utf-8?B?SEk5TktIQlVCSHgvV3VBVklzUzBnR3Z2VS9ZTC9HSHBKSEZYc0U0ZWJCUldL?=
 =?utf-8?B?M0RRbUJJdWRDYjA1dm1JTGR5THBkOGVrdS9MN0EwWTNBcWVteXBOaGZ1Umdy?=
 =?utf-8?B?OFlrd3FjTlZ3cEJxN1BiWDJVZTRZMWtoYUx2U3YybVBJSmdTbVZwVDhMOWk2?=
 =?utf-8?B?TW9ZbDFCVWswY2owcEZ0aVRHbVlBYXhsREdjOENKcEI5bVdUSnhmaUFJRWdL?=
 =?utf-8?B?TXRQVC9SWlRTajFGWFFrRlhocU5uVzZsQXFTc1VxTHlUMXQ1b1ZOb001aFJI?=
 =?utf-8?B?bFNXR3EyS094emN4UGFMOGs3aFMveDNsU0V5d0dsTUtsOWo4TzVQSmNSbHRk?=
 =?utf-8?B?Z1dKUDNkOERFV3RrVjRlMlVwUmU4d2hYYldNUnVuZDZ3NzFmd1RINElNSUc4?=
 =?utf-8?B?aEMzK3NIT3Y1WUMvNU5SQVErbnN5WXZxNlZmUDVNS0JmZ2kxengzZERJc2xV?=
 =?utf-8?B?TlRkUE05UXpwc0ZuWjBEeUdsQ09DY3VrcitZdHhqVkI1MzhDRGxmNDVXMHVi?=
 =?utf-8?B?a0tlR1ppQUs1UVQ0STBoU3pEaFVYY0ZZSXdoN1pma3o2RFVpNTVNbUZpa0VM?=
 =?utf-8?B?cHFJQlNLM29rTStZcHRPUkwzWlN0OU1tMlNZbnN0MmZjeHpZNU5TVDdKRytt?=
 =?utf-8?B?ZHVZTEtyODh0VHFjR2VTckdpN1VnVmlTNUlVZkdkaExUQldGYnNveXpqbkoz?=
 =?utf-8?B?elQ3d0psNFVIYjM1c1Ezc2hvQm9wOHRtUGtxMDhBemhnVmcvalppYUU1VG1Z?=
 =?utf-8?B?cjd5RzZ5elFWT3BEOE80OXRoTHN2d0xqQ1BLMVh0Uk9Xdk9oMzFBc1ZReXM2?=
 =?utf-8?B?R0MxK0JvQzRYbmxaOCtNd2piT0Mxak43RHl1bk4wZzN3N21ZTm9Mc3JGdHJo?=
 =?utf-8?B?cXNZUW9JTVRCL1hhODhKb0RhSWhQOFYzTnE0eGJGRndManRJSEJ4STh2bWE2?=
 =?utf-8?B?cDJNZ3dmRWV6bHlTTTY2cWs4TGJ4OXlDRm5NWUxHbXZHN3BzME81anVGWmdp?=
 =?utf-8?B?VkhjVndSZEpoOHM3OEIyN2RFWWhLU082ZHYxRExzaTNuaEJoc1ViczJMSTNV?=
 =?utf-8?B?L3hyejFVM1RtUnl0b090SGN4R3FnU3NsTkFRYWZubkV5L0tIak1OcENjcjlH?=
 =?utf-8?B?S01YNnFyMk4xU3VnR0krNERCTGN4RCtyWlpWQW1kODRHNDRlR2g0TGxsb25T?=
 =?utf-8?B?RE92a1RWSmVETmc5NjVhQnlvdEhKUk5LMDFUS0FCVzk0YXB0eTVUMGNKN1R6?=
 =?utf-8?B?UFVLMTZVdmNDNHcxYVVMUDFiWWVmWGFDRzJEWUZqM2k4QUdjcG1zdmNBL0ZM?=
 =?utf-8?B?aU1DTkdvWExybUFCclphQWlmdDExQ3l3a0Fuc0N2K1NESVBSQWJIcFlGSm56?=
 =?utf-8?B?dDFkZU1mUGkyS3RpQ2k3WkoraUN6blpnYVJxV2ZoQXhRdWxsK0Z2Y3k0STho?=
 =?utf-8?B?YjMxZW9RVm5xdStocGplaURIeERrbk8vb01kNkVQaDVZVjB2VE9VT0dxZnJv?=
 =?utf-8?B?V25qNzh5RGJjVXhBcWZIWEdzVmZycmw0OEdzZ2FJaTBCMzF6WkY5OXc3VmVS?=
 =?utf-8?B?bUVnSnp6WjhPbmo4UDFKaFUvVXE0QjJHeEJlZGk5T0N3YkNBdUp5SmV0NmVk?=
 =?utf-8?B?dUQ1SjJwaEVKd2h0UVZvR1BOUjNnajk2endJd3FvcGVtT2RYMC9xdWtzTEQx?=
 =?utf-8?B?Rzl3eDRvMGlTaGxWM3lGdlhZaGNvblJuWUpCNmIwQ0M4MVEzR1BYdkRRUGds?=
 =?utf-8?B?Vjg3YnZwb2ZTY1lsNlpCYSt1Z1d0WENaak85ZEQ2UFJ4TU9sOEQ0UFBIZEw3?=
 =?utf-8?B?dGRQY0NydzdSSjl5cnFqTW1OZkxrSFJ6d3NHLzNrYXEvS3d0QVhudEY4a2Iz?=
 =?utf-8?Q?ydKfpcGMVMqwj0eE=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df48f830-6045-4ef4-7d77-08df5c20e4ac
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:34:05.5637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ilPT3ZvnaivY81DcsVl2pxDM6I67zwjqeS7AsXEMgfLUQCes1NF4HbUCbM66pSL9aRYf0kb3o2aCVDXjPWTchjpjZ9tKWKlVTDFsVkIaFWg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR06MB9280

max310x_handle_tx() peeks at the transmit fifo, writes the bytes to
the chip over the bus, which can sleep, and then advances the fifo,
all without the port lock. If uart_flush_buffer() resets the fifo in
between, the advance moves the read index past the write index.
kfifo_len() is the unsigned difference of the two, so it wraps and
reports just under 4 GiB instead of 0. The fifo never reads as empty
again: tcdrain() sleeps forever and the work item keeps sending
stale bytes. Seen with a tcdrain() in flight at 300 baud when the
port was hung up by an unbind.

Copy the bytes into a per-port buffer under the port lock, send them
from there, and take the lock again for the advance. A flush_buffer()
callback records a reset of the fifo, and the advance is skipped when
one happened during the transfer.

The bytes stay in the fifo until the chip has them, because
tx_empty() reads only the chip FIFO level.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 46 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index 39f6457e45856560dfd5369325e0a1ff81ef8f18..a70f6531ff4695612e9e039d29178f8131b588fa 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -317,11 +317,13 @@ struct max310x_one {
 	bool			sw_rts_during_tx;
 	bool			cancel_tx_delay_tmr;
 	bool			tx_teardown;	/* envelope being torn down */
+	bool			tx_flushed;	/* fifo reset under a transfer */
 	bool			rs485_pending;	/* rs_work not yet applied */
 	bool			tx_break;	/* break_ctl() owns the transceiver */
 	enum max310x_tx_state	tx_state;
 
 	u8 rx_buf[MAX310X_FIFO_SIZE];
+	u8 tx_buf[MAX310X_FIFO_SIZE];
 };
 #define to_max310x_port(_port) \
 	container_of(_port, struct max310x_one, port)
@@ -911,6 +913,7 @@ static void max310x_delayed_stop_tx(struct uart_port *port)
 
 static void max310x_handle_tx(struct uart_port *port)
 {
+	struct max310x_one *one = to_max310x_port(port);
 	struct tty_port *tport = &port->state->port;
 
 	if (unlikely(port->x_char)) {
@@ -931,23 +934,41 @@ static void max310x_handle_tx(struct uart_port *port)
 		return;
 	}
 
-	/*
-	 * It's a circ buffer -- wrap around.
-	 * We could do that in one SPI transaction, but meh.
-	 */
 	while (!kfifo_is_empty(&tport->xmit_fifo)) {
 		unsigned int txlen, to_send;
-		unsigned char *tail;
+		unsigned long flags;
 
 		/* Limit to space available in TX FIFO */
 		txlen = max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
 		txlen = port->fifosize - txlen;
+		txlen = min(txlen, sizeof(one->tx_buf));
 		if (!txlen)
 			break;
 
-		to_send = kfifo_out_linear_ptr(&tport->xmit_fifo, &tail, txlen);
-		max310x_batch_write(port, tail, to_send);
-		uart_xmit_advance(port, to_send);
+		/*
+		 * Copy the bytes under the port lock, but leave them in the
+		 * fifo until the chip has them: an empty fifo with an empty
+		 * chip FIFO reads as an idle transmitter.
+		 */
+		uart_port_lock_irqsave(port, &flags);
+		to_send = kfifo_out_peek(&tport->xmit_fifo, one->tx_buf, txlen);
+		one->tx_flushed = false;
+		uart_port_unlock_irqrestore(port, flags);
+		if (!to_send)
+			break;
+
+		max310x_batch_write(port, one->tx_buf, to_send);
+
+		/*
+		 * uart_flush_buffer() reset the fifo during the transfer:
+		 * advancing now would move the read index past that reset.
+		 */
+		uart_port_lock_irqsave(port, &flags);
+		if (one->tx_flushed)
+			port->icount.tx += to_send;
+		else
+			uart_xmit_advance(port, to_send);
+		uart_port_unlock_irqrestore(port, flags);
 	}
 
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
@@ -1094,6 +1115,14 @@ static irqreturn_t max310x_ist(int irq, void *dev_id)
 	return IRQ_RETVAL(handled);
 }
 
+/* called with port.lock taken and irqs off */
+static void max310x_flush_buffer(struct uart_port *port)
+{
+	struct max310x_one *one = to_max310x_port(port);
+
+	one->tx_flushed = true;
+}
+
 static void max310x_tx_proc(struct work_struct *ws)
 {
 	struct max310x_one *one = container_of(ws, struct max310x_one, tx_work);
@@ -1732,6 +1761,7 @@ static const struct uart_ops max310x_ops = {
 	.break_ctl	= max310x_break_ctl,
 	.startup	= max310x_startup,
 	.shutdown	= max310x_shutdown,
+	.flush_buffer	= max310x_flush_buffer,
 	.set_termios	= max310x_set_termios,
 	.type		= max310x_type,
 	.request_port	= max310x_request_port,

-- 
2.47.3

