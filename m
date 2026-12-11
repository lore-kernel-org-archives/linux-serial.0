Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796990682;
	b=XjXd8OowCTgpPYDQh5Snbg470UJIk56chj0MZ/Bb9JEyB1qqKBogTLEoZZ7VAqdBH0u3
	 SmTMCwo0IE9OG2TZV7YgzassJxsRkqzCUJ0pPlCH9pDYb7JAKLhTxw9KNZ85iv5Vwg044
	 NJ1838UdEYSVTSC14sl2Pf5MpbSoN4wbXVUFpTE8iz3V4UWoG6On7j3yxrt/UOHnRbw2/
	 nGRFVY2iedbtKMq8lYrxV4njy9rr7Cq7euEk26//XFVMrWG6HzBm1ESDw86uX5VpPjahI
	 8zpN6ayrIXozsUK+qZRPWOR1menfjUw5P/ZGIEF93IkWH5HAK5eAcGACNnv79KEDHVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990682;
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
	bh=NiOsg7m+/vuUrooUrL2DUEb7KIZGFSzvk8K9nAmMm4g=;
	b=nFHobMd3QqsPxgAjkSAZbxThMy67Q1JL7pvHoQMNn5La2NO34a5cg7yiIpSaoX2ng7Ad
	 7VR90rkVWA0n7v4F2wLythyb+gFyOm12v64bufS95HOkWol1vxjr9nQaSG4+qAzc4leyS
	 VkX05tHqbiLsYS2+/gQ6uuxNp5MRQsV+fBFHsLYITGMd/1C2LLCenv3NU0bKdJvMruwT4
	 IwT4zWTH6hN0UR96x/UCVppAjXZ9rGTI8NY78Wzoe/KM7PeT1KrkW/c5kReXO+8cHJZN7
	 raIMuVITfcBITfPWns27xoRxzlgoiuMt7mTidxh8qLKXeOIyc5nTgnOzCNdI7L7QnOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b="yhu04/9r";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.83
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023083.outbound.protection.outlook.com [52.101.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98186606A31A;
	Fri, 11 Dec 2026 12:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98186606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=yhu04/9r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=auCfoh7g+7m3OcEnJ66jhmqJnP4DCzEYJs/Cayzfxcl+3sdZ2TXvBo2glklZNpbHUFl7LV/2ZtfWZEXBKfjjrcCoBY0vy8/H81aK2awzopaQLnM8mJAwKlXW5e31itPWFO7uksu9VmZADB/5hHPqOEr+aEJxXQlrI+ITQcb1MUGHcwp50c4dwsIe9DgVv/iFoQJBuClXbI+dwQ9q0tsrKofQRp8zWBFodqD7yc2YEdl+zWyiMBYoJIm4WLNeK9GHLciYmY/fiWJaAmOVHM6J35+FYarxxat2ZBjsYnpToklD7sIvELQ+2Mo4JSVv3nuyWVV4/Ad/9JGfFMlmF9gnew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NiOsg7m+/vuUrooUrL2DUEb7KIZGFSzvk8K9nAmMm4g=;
 b=pXY6h4vjetO7xaV75zbJE9dqdfzYIXPUmsibv2ZCpa2GbPnAtloyDi/qJifYnYe/cVBV39enZ8ykyIaXOJAocsQW1a7zrvHWPsgRtRzfiBLE4s3l+EJDaL2h6Zq4PfdnQmN035UZrGU+YPAOsyZOyrs9Xlz58x7g+DLq84/0ortekvD2fzH9mc/dCPa80ooBMOEF/WOwtpDQhiOp73oTG0RQkLKq4ee4ugg9xv6KUzVDUZeF1UHA3V0MHRd4ZT5A6hOVvzJxDp6Qkv9NB5uaGsqRS0K6JKrBSi34GRvKXo9TZm2ymFpi344xuMb7BrSrDuARHLcdW0HdchGAIF1JRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NiOsg7m+/vuUrooUrL2DUEb7KIZGFSzvk8K9nAmMm4g=;
 b=yhu04/9rtjAZnYiYOXFG7ANq3mPliITzLikxfFC9kU8OJoTkfAzLmeXKYnTqWc78H4RiEjsnqqq2RHUGSNubKRwSfRDb6yf04RPMWxyy57L9s93CPIyUCH9RG4CWK+8WyEKiduWTLO0HWZnvkgWtdXQNUK4ZiAiV/O4LqsUEHRQwjYVaevas/ZMJGnXjueBm+t6LHyCyurI0Jt8eGrKjQZmscJEuLm22TEeaXQWSkpoZkUQ0qqHfLHiPhnS2rL4uK4ObB0cop4aVVtrMMazobsyngHPK5TG7SMz2DM92bial9Ihi0lCNyCmYI2qZzjWNAfaeNELkmYplnmGvH/tbsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from GV2PR06MB964848.eurprd06.prod.outlook.com
 (2603:10a6:150:38b::14) by PA1PR06MB9094.eurprd06.prod.outlook.com with HTTP
 via P2P; Fri, 11 Dec 2026 12:04:34 +0000
Received: from GV2PR06MB964848.eurprd06.prod.outlook.com
 ([fe80::4a76:373b:49b3:d69e]) by GV2PR06MB964848.eurprd06.prod.outlook.com
 ([fe80::4a76:373b:49b3:d69e%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 12:04:33 +0000
Message-ID: <903f3350-30be-43f5-acaa-fc595f93254b@vaisala.com>
Date: Fri, 11 Dec 2026 14:04:32 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] serial: max310x: fix use-after-free on remove
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>,
 Andy Shevchenko <andy.shevchenko@gmail.com>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120-max310x-teardown-fixes-v1-0-eb52c8b612df@vaisala.com>
 <20261120-max310x-teardown-fixes-v1-1-eb52c8b612df@vaisala.com>
 <20261209120314.0fb7f60439c40f7b768f0d20@hugovil.com>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <20261209120314.0fb7f60439c40f7b768f0d20@hugovil.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: OL1P279CA0025.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:13::12) To GV2PR06MB964848.eurprd06.prod.outlook.com
 (2603:10a6:150:38b::14)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2PR06MB964848:EE_|PA1PR06MB9094:EE_
X-MS-PublicTrafficType: Email
client-request-id: ac61842d-54ea-47a6-b4de-5cee6d7229d4
request-id: 876d4637-bb3c-4a15-3316-08df577eeb4b
X-MS-Office365-Filtering-Correlation-Id: 876d4637-bb3c-4a15-3316-08df577eeb4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|10067099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	q8wAk9JXIH0uV4Biw8LUspvObrE4A/vwT3X8zx/IUDAwc8rQgNKDgxHSYASYrU0vGTAXxdLutXijTiFS2d8YgUR7IVv30U13mlKIo0gUlxfijtDM1ZRIjB1k4khioWzVSRYuSyON7OoRl0jku2zRB7tH8WAe69EOpSV5jcJebR26Fqlbq6YbckdEBefTmMOlKJVB2CnufIOgAOVUIJNo/hibP5IdmYVM9jxYJ8A6V4gXRw9b4ktPQlCeR2ar/ANnyJiK2fX+0q8iiDsp4nIlhr9TY8K+ivFa+NHed97iyClk/+daSNDf2tUJ/0gdZCGcbsuMynQbxF+OaKmjvi3kCDZ1l1HlABB5mnId48lIq+R4Aarldifpe9gQJ9GC2XklvMl7Sho0r9X9Gq/WuQ82kgh4vcfxuMeIvRnoAQbXihguPbtWZ2GMHPlmtlS9tE7N/P4XDi+kmDhI3I9ktsY7sQcZ6dcVMukacfcsg82zMsg4MZ/meP2V4qcTxs+DRChujhEw92oHsQELnMbs5xUYCghbejnDjAvw2/bS0vjEZ+qRhap3X870cl7fc0Di0PFp+6mDOUJCIZAA5PcM31JQRDECHXuU08b7qTMU60TnniM+r5H9a+zexAFBp8/auPfLkEalIj3oig/e/QDh0zGhDTTgaOAPcec+RltKcWta1hs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003)(261026121527099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S21rKzNocnBTa2NJTkNpZjJqMm5GcGVaREh3dzllM2x5YkxXVE4ySE9TV2sw?=
 =?utf-8?B?MGFmVnZQeTh4MGRzMTJCT2RaTGdDTklJZkszL1BPMGx4Wjg5WVdQdGlGV28w?=
 =?utf-8?B?VC9HK1B0WkpkNHZhL1ZCNzZWRUszVkhoUTZjamxCdU14Y0hza2pnVFVRYXhs?=
 =?utf-8?B?d2cwN2pTWVhJaWpqTElwbGZpUXpScGF0a2xNL0toZ3ZZcWRCanNWSWpEV2ds?=
 =?utf-8?B?UDk4SU5WTFIvb2hTNG12SWdCdUJOdGVsaGc5Y3BJMnE0aVpzWS9Ed0xIKzRI?=
 =?utf-8?B?SnN0WXJoZjkxNHE0SnZMZGVsZ1ZwREpRZjBFR2JFVVpZQUtSZGR1NHZFYVhS?=
 =?utf-8?B?S283Nmt5RWl4YUN5VGF5dTRTWGRIcG9QQkVYYStUQ05OdDRSZ0gvcTF3dEdX?=
 =?utf-8?B?K2NqMWRBUGhNRVlIQU1xWHZuYUVFVG9PeHBpSWRPMXkrS2g5dHVWOXFDYWMy?=
 =?utf-8?B?QldHSDZFQmQ1c0VEaXVkVURSRG53NTRwNzdiNnNBbkl1bTlqRHhWZ2FDOEZt?=
 =?utf-8?B?NHQyV0VJM1BHVXFnamU5YzJOOEZZclI5UWZ5NVhlY21odkZ6dFhlbXVveU9k?=
 =?utf-8?B?Qm9QMC9BZklKVXBwZllCYUYzQm5oV3dBck80UHhudmVkMUYwTlNWQk8rMVNp?=
 =?utf-8?B?WmtGOUVmNkxZZGkwRWt0aDcyS0hCNlp0SFpTOHBLeEVLV2J6aHhqYXZ3ZDA3?=
 =?utf-8?B?Wm5MUDh4TVR1aTVQVnp0bFFjR1pKdnU4bFA2QURBemx4ck83eTNOUTMzRkNB?=
 =?utf-8?B?M3dOWVluV2RvNXArRURKVGtPa2svdUppMlMvRExlcFVldklFYmw0L2FOaFhm?=
 =?utf-8?B?UlAvb0NaeHVuUzg3N2E3MUFjaFkwcUJDRUVDOERhb3NleXRHN1dTWVhhb3p3?=
 =?utf-8?B?WjQ2M0hILzM5SWVsVG1GMk83YjAzT0RBdzU2b3pwRmZidCtPc1E0RzRsOXlS?=
 =?utf-8?B?ZFVycWZ0d2RPNUU5NUVkZWRlNE5CQmpZMEpRRFZuMGh2ZGdWTGhxeTJSTnFL?=
 =?utf-8?B?TFZIOUtkKzhuS1RuMmhDYnozQnhOU0tKQUN6dm9YQUwxWFVDOTlYVlJtdkhO?=
 =?utf-8?B?OW9xR3hvQ1V2YmNnMkZuSjd4ZUw2Q2xYZGZScmFORjFJaUVrL0w5ZVJXNytB?=
 =?utf-8?B?OForbzBDeWFhVVNiL3hXNXlTRDJpWkVFK3hwUHdyNkhXVmN0bW5iOEVqYmtL?=
 =?utf-8?B?cHk1NTl5WEV6MzFJU1VCd1I5TzdXM1pSd3JTK2lvUmNVZnFkM3hwdmE1WUZu?=
 =?utf-8?B?SzJPdnVjYXk4WEtBdGJXWElXNGNyTXpiRHYvU1RZQ3NMcHI1MHV5ODJadGZy?=
 =?utf-8?B?WUhrSWZHZXh5bll4RFdlQ1kvOC9qMWJGTTJ0UzlVSlgvbDQrNTc5QnlyRnFa?=
 =?utf-8?B?QU9LT21Xc3Zwb0k0S3dFbUVhSFFsRVVxSUtOZFEyOWhBYmNxN05YQnhIeHVH?=
 =?utf-8?B?MTVRM2M5M1E2MGcvQ3FoRXN0VExMKzFqT2ozY24rTEFrWVZER0xRMVFXYm5V?=
 =?utf-8?B?NVE3YytDRXU3SDJuSS94ZndkZmVXc1JnaDVoM1F3VytuR3N1THo5WDlmd09n?=
 =?utf-8?B?bHlFMmlIY2xSZXFOUllSZE5UN0pCWEhncllzWkZjWXBaWnBmdmtTTk9vci8z?=
 =?utf-8?B?M25vWVN4YlFVVW5NZVBoN2tXRlducGVLU1JKQUlsVC9EcmJyMjVrckJqejVx?=
 =?utf-8?B?cEtUUUpwT3pBbmNTRE5zMjA2Uy84S1BOVkJzWjJjQjlMVnlxUk9nT2J1aVg0?=
 =?utf-8?B?cjBnS0lJQlZLc2V6K0YzNVo5RDVxVlRkR0N3U3JOMHplVjJkellXWnBvL3pl?=
 =?utf-8?B?Q2ZoTEoyUEZxOHNmTWxjMnhrY3g2TkZzdUtOWk5ibmRza2dWSVFocWdicTFs?=
 =?utf-8?B?aDRuL3huZk5xSkRGdUZRamV1T29ZZDRkQzJ0VUhsNjB0VXJxZDF5dXBMVmJs?=
 =?utf-8?B?dWZkRmV0NTduNkVUbFAwRGJsNFVNbG80MGFoTk1ySzhKejBZSmFBMjR2MTJa?=
 =?utf-8?B?U1NoaTJWbWZoQ3F4cWRDdEdZWTlGWURxYjBYbGl3V2NFL29lNjIxWFh1RWJB?=
 =?utf-8?B?U1ZoNDJYL0kwWEpPazdCV3F5T3dqekJEV0hMU2ErZUE1ZnJ2ZXF3RXFtMzBN?=
 =?utf-8?B?YWR3bGNoQkU4bGpvMStOWGJCTHJWcGNhdUkvaldvKzZUcjNGamw0TGtDN0ZZ?=
 =?utf-8?B?MTFpSDRwa3VhMy9va3JndXVWaDR6YlR1cEZZT3hYMDRmTmNTREpWNDFDMWtE?=
 =?utf-8?B?M0ZJVGk1bU5uelBMZXFFdEtsdnhaZ05peElaeWVPSDVKL3ZZNUkwMDY4Y3Er?=
 =?utf-8?B?UXNhY01yK0wwVHIreFBDWVdEeEdaQWxFYnF6K2dVb0VEOWJvUTc3RDVRelFE?=
 =?utf-8?Q?048y1yvPBsCj25Mw=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 876d4637-bb3c-4a15-3316-08df577eeb4b
X-MS-Exchange-CrossTenant-AuthSource: GV2PR06MB964848.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:04:33.6032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1lUadHiHn1w3smHbTMUt9XaGzzYEq0/549IGlzGgIcdloWZiGIhWIDS/eFDvNDp2E+d/OhdfSw/NT53vT6KkfvNBjwouXS8pe+pUp/zNmcs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR06MB9094

Hi Hugo,

Thanks for the review.

On 12/9/26 19:03, Hugo Villeneuve wrote:

> You should really trim down all your LLM-generated commit messages,
> which are huge, difficult to follow and not very concise.

Agreed, they are too long. v2 gets short ones: what is wrong, what
the patch changes, how it was tested.

> Seems to me like you are just repeating parts of the comments below?

Yes. That comment goes away.

> It seems to me like these refactors are unnecessary for this bug fix?
> They obfuscate the review process making seing what has changed (and
> why) more difficult.

You are right. In this patch each helper has one caller; the second
one only comes with patch 2/3, in the probe error path. In v2 this
patch changes max310x_remove() in place, and the helpers move to 2/3.

> Simplify?

> I'm having a hard time understanding this comment... Is it necessary
> with the previous comments?

Both comments try to say why the order is what it is, and neither
says it well. There are two reasons:

- Ports before the IRQ: free_irq() waits for the handler, and the
  handler loops while an open port has data pending. With the ports
  still open the unbind blocked until the traffic paused.

- IRQ before the cancels: the handler can queue tx_work for a closed
  port too. The interrupt enable bits only gate the pin, the status
  bits stay latched, and the single-port parts read the port status
  on every event of the shared line.

For v2 I would replace both with one comment above the first loop:

	/*
	 * Order matters: the ports must be shut down before free_irq()
	 * waits for the handler, and the handler must be gone before
	 * the work it queues is cancelled.
	 */

Is that clear enough?

Best regards,
Tapio
