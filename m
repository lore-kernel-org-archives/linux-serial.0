Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651922;
	b=uIb8hKzgC8aKjI66mRBmDKUWQYM8jz3nQFvEYzZWwWLt0N4cBFDO4z388OisMNgvdDJn
	 ruSxVTmZPVqTLUo93nxtZe+Fwhqtwc20E6XnwOPGDvR9DOqQQW0JyYoM1PuB7WcFtZ0OY
	 OfjfaLGsRAF5quzb83ak3Gf7GqwLacnipZzGP8Kyth+Akg6poCrSmg3R/Vv7i4RKpK58t
	 yev6Zd1N274CZG+LBpDBczq6wsUT8OxyvIKn9xNiqZtuYh8tLClGuC36bGF57Mqo0gugM
	 bCzS7u6zgQIpOImFHz3YrBQYBF1xtz777RblE9OuR7Qqd5NiDRNb2SrJ6CFBKtW8JTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651922;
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
	bh=miVj4rGIdjWWtKPSKKd2udDNEr7GC/S0KdaEZa/WhtI=;
	b=GbsZECkXD57R7Ikm45H//0gFlHLLGlom7ohtuTde2kb6Dl/1r1A1EVlKGEVeCoZlflLY
	 C8agk6m59Kgfi/8g3iEAg8TN2tbJIYd72scMD0CuOhlUtLt/Px/KK1LQfB7vkFT/rKqdJ
	 pLxnuvF+mMHlqy/3Sa5MCudNSv+C5dBbNOGUxsBp4JawyXIP4MSq+riPz5xXsu0rI2DsR
	 4sDtgcAmuPRUEfpALPYBId3KKDcn2wRnpfzpdj62iVeRhksRGACve61DWH9zAwLtkNARW
	 8E93Z7KmkQz2ocUdMMFq0X8wF2GX+0IuEMGQT8sXikkguHBK8VzwB2NxLbIdvkVxnhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=M8xmUqiV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010052.outbound.protection.outlook.com [52.101.229.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B3D606A31F;
	Mon,  7 Dec 2026 13:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=M8xmUqiV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QDnCD1wSWrSLn5bLyNyvolvr50rrZIpYzjjyr+x1gkHdeVhitaRfG3CavnlRLsWc6GtuG2nMHR+poRRb+A8ZrhGXS8hRYlJWq1zOWPDKIldYUT3N3wdqmuCvVxSqbAqW5Nr9cIRy3KhXm8yHm+UnhZ0Sr8KTy9UaM2Uxn4k6r/Pua0WI9AWBhALSONWak6WACIBtBbn0DLWe2/25b6qjOADz6w54a+dA0H/mfL8Wy/WhsxIIrbMLasx3xKp2i9OT9s98AKjQIG4YZJs+BZ8UCe/LxLMsl7bxYQbhk7PLFES8csq+o1E1fSET0g/5sv0TeeuTKNO2Wyih8Ci29go3lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=miVj4rGIdjWWtKPSKKd2udDNEr7GC/S0KdaEZa/WhtI=;
 b=V11GvOdQQe1pha21iJlp5xhtyzVjzKSOUdt24M0nRXbzBVKkmhobWDZl41OS07sk6eyS9waO/o+qiFmcqO0XB3bBCze+iTqkyjS/nZKJzHJQLmlGdFupFS6KTp+ZJD0z+cmQLf21U1m+ZzBkB1/LHWLX/uZ1pIoG61J1O5jJUjuDpG6vdaEizJLuRwrF4j36C9TXDbeT714+rl36X5VnpljGWW0uU1inWTpl+C3Duo2WB5vtFrE4vD/2NnccSL6EEeHdrwm6utFnjwZiKzTs6EyZcY2KquLYMgd+dCLl6AMnYscSgkH9N42Dhy8dIEQJO2oxcf0CoBs04slQZZhXBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=miVj4rGIdjWWtKPSKKd2udDNEr7GC/S0KdaEZa/WhtI=;
 b=M8xmUqiVqMFRpsMi7MWILcUGIMI4ZhejepMxPCjZpQ2mJ85CSpMZrPsNOUnDIdIONdgnzuy6We8VzOjbcb07Ba5oC95pQNtIhs5POmPK+mS/76WmY0JT4I8f+rqMrxQLf1zbwmlQ/vRjbpT4piMeAASsDY2NUXEJu/KzxRWHtkg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by OSOPR01MB12345.jpnprd01.prod.outlook.com
 (2603:1096:604:2de::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:58:33 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:58:33 +0000
Message-ID: <412959f5-d316-45c5-8297-c9e5a9373e6c@renesas.com>
Date: Mon, 7 Dec 2026 13:58:22 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] Fix transmit handling on SCI/RSCI ports
To: Greg KH <gregkh@linuxfoundation.org>
Cc: au.dang.jx@renesas.com, biju.das.jz@bp.renesas.com,
 geert+renesas@glider.be, jirislaby@kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-serial@vger.kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, stable@vger.kernel.org,
 thierry.bultel.yh@bp.renesas.com, wsa+renesas@sang-engineering.com
References: <20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com>
 <20261207121639.20449-1-diogo.ivo.sx@renesas.com>
 <2026120723-womanless-preorder-da29@gregkh>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <2026120723-womanless-preorder-da29@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MR1P264CA0073.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::6) To TYYPR01MB15118.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|OSOPR01MB12345:EE_
X-MS-Office365-Filtering-Correlation-Id: 619d03cf-ce8d-4a73-91a6-08df546a2e54
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	KO1A+Z1+BbNu0XOd8VfKEFYQbXcmSJlOmqKOhirH/oDbkSFjl6bK9MHSGDQVUrlC5c4ZhMo4bpvMgdvmBp0NZXu8pCtYRntUF6SB3i2nX44uk9nwQsbSjdoQuxUwI5CjjUzABPkIHW6RnEP/sg4OqlcYYtYvrauT83rsnqubn0ZTa8LQWeVlf87HqGhd0STJYRORlTGIKAv23QVL1rsOOenKdNyklKaMWrQwWoevMLeRmr4wy1UYSKM3anh7CYCKOoKqGXfBcvefPFGx3Ze+eunfK/sT60LKYOU5ayiRBPf/7LvM6mvifA4bbBWDEZD45R4GFZ1TeEkinfKAS4NCt1Z+6VjUQn1Xl4XSzfIbb+obYntJROlnG4TGQtKY21Cl/pMODPZe4Gjf7thnb5mBx0+22KwkxWPPx0+0LiVHfAXKnDH86P11ExT7SEDDiRno7fBCQGG996M3YLNOfe/WlobuxIhj02zns5UvJUqt9yD9smUTExTazziFOOfz6IEoyuiGmPM3ARtmn/+IScnVdsJdOmlLhp1CneyZumcX5TzqDD8PYnIKrX2n4COQatxv0KCbiBuER+YZG6oB+yUDKOQktEuH65vi3h9uQSLp6S+a+zSAfzXsAv8zKt3HEsGy3dCy0/q51MJ3pTptNGRWdkwNcb9aGCyaX3orF+IjFHE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHhVZnhoYm1pS0ZDemI5VGNzZDlkOFg2T1dZNE9PYnpNRU1BblcxYVZPQzdR?=
 =?utf-8?B?S2V6dHd6YS8yVEY5NmFFRytReHVTTmYvSFI2akgxRXNlRkZOOEtTb3psZlRx?=
 =?utf-8?B?Vk9EOHYydmNRZERuOTNuTlhCRXJ6NHM0dEpPbjdSY05YckZ0NHc2M0lVaVNp?=
 =?utf-8?B?TGx4WkRzZUhFWnBFNmovamFTWDNjRXgwU1gzemRvZndpZk9lWHBJNFJGMTRP?=
 =?utf-8?B?bnVOV21BeVZya0NnWXROTE51djJPeUdQZ0QxOGdKd2pqMHpSL3QzTi9sYi8x?=
 =?utf-8?B?a3Mya1J6bHozWkExNGhyMFVhK3ZXWFNTYVRQeWdFRm80MnpZcHRyeVl5K2Ev?=
 =?utf-8?B?TTZXWFBvL1E2dm9KaE5iSFEybnhEZUIwUitiOGY2Y1BzNjhqMnQ1VE0zRHBi?=
 =?utf-8?B?R21RVVkxZjByYmJ0NVhqT1RGVzZjY1Y3VUZSa3IxTk5vbXdwdE1oTUZJRURw?=
 =?utf-8?B?RmhhY3hRanJZY1hkVk1jT0dvRVQydjVyTGJDSHNKaVNtM1RtbDBvR0h6R3JH?=
 =?utf-8?B?bWZQa2ZpYms5R0thQlRHMUkxZWNMNFFmcEpHUVp1dkhWMUNTcTN3dytoSjJP?=
 =?utf-8?B?KzhqRDYwUTlHenBvSXJ6YytZZ0NLTS8zSUJMcTQwL1RjenM0alhaYnQwVzhW?=
 =?utf-8?B?cC80NmdjemdNUHptajgxRG9aK0c2RUxKT2RRS09qQ2VRem5seTJUeHVSTlhq?=
 =?utf-8?B?cVUwVFZiUkVDSHNLQ01QdVhIdVdkQmJNNE42VXk1WWdxZ0U1ZXlKK3AxelVF?=
 =?utf-8?B?dXIvTjQ1ZlpFNktCS3ZjVHpNUVdmRDd4SXFZSjBzYWYvYlZwOWVOS0NRZHQ0?=
 =?utf-8?B?RzRoOGIxU2hSVnNNM3ZhQlpHQnhMQzE5dWp0aFZiU2lCOFJmK3FTYXQrTjJj?=
 =?utf-8?B?QndGZmtob25pS0thMitvWjFZMkZaZXhMa0tqRTJaWWJ4Qk5FWU0vQmpzS2Vm?=
 =?utf-8?B?WFo1a3haa0wxbm1kbkVCQlp4dzk3MGNWcHh3S3ZBR1piNXB0dG8wTzExUUdY?=
 =?utf-8?B?RGczaVU0Z0JrOVM3VlR0SHpIQUF3dElUOU1weWFaTDk2S1ZRSHdiT0hiWDRw?=
 =?utf-8?B?VHlhc3dJRE9UR08yZ253VWhHUUhXdTc4U2xwb1JGYkRqaXh5amlYcUdkejlQ?=
 =?utf-8?B?YkRVWjlXaTdZVkNNc0JERWhhLzZEaGliS0dkVjhURnc0K05jM08xOHcraFZo?=
 =?utf-8?B?TE4zS1MyNFF0N0NkcUNUZVhid2ZYbmtvZDFIS3Uzd1JVUDlmTVdoSE85Q0Vs?=
 =?utf-8?B?N05JZjBBU2xROVJQZDF5Vy93UU10QS9tbGtVWkpQbWcvZCtvWmF0WEp5MTFG?=
 =?utf-8?B?WVY5Um5kZG85enh5Q05kYU80cFZuamVKcTg4dTgzNzl1aXFCbXNselo2MDIw?=
 =?utf-8?B?MjVCRnVNT2hKQ2VyQnhwV0I2dUpTR0dxbW4vUFl3Z0ZjNmZqcFZuZ3dqVFFK?=
 =?utf-8?B?NmdYR2tqR202WlJVU0ZPUVpvcU55Rk9xS3Q0eUd0MnZBN1lBZDNsSlR1U0R3?=
 =?utf-8?B?T3p6amhkVXpXUnFOOWtFV3IxQzBJdzJpWUVRVkFIcU1xTFNaY1lPT2NySVR0?=
 =?utf-8?B?dlQrSEVRMzEyUzJqUlplOFp4eUllTWVBU0tCT2hNcUQ2amtoYzE0ZWYwSEhE?=
 =?utf-8?B?NWtiNzJnaDl4UEZSRUZ4WldtSzJLUks3ZmswL3hVVkpsS3Z5dHA4T1J3M0Zp?=
 =?utf-8?B?bGRNSzJCUm1mbzJFYWlzUHJSZS9VdnV1S2h3V3UwZkpvMjRTVWMvbmpyM3g5?=
 =?utf-8?B?R0M5N2JGWHAvWk1RbFBDWXNHaHRXeFFmbzB2QlhvT0pHZmEweXA1dXdTdjY4?=
 =?utf-8?B?OWV1Q1dCdEdrdHVKUCtHSW1QUHlyajFnU2lRLzBvV091Z1YyN1hZSENqMXlR?=
 =?utf-8?B?eWE2QlZ0SjVVamdZMWJnOWIrN1ZORDB2OWtQM2xkcld2NmhHVDF5SDRMYzFp?=
 =?utf-8?B?T0JOK3MzU1M0cTBxMk5hbzRkaWxnc3JVNzRSS3hwYzlzZEhWVTVhWHBNZzV3?=
 =?utf-8?B?eDF4Q0xnN0ZDMXEzblpaMXdlcHMwN1lJamRlMDJmamNWUmhsbUs1eWROSnVr?=
 =?utf-8?B?cVVYWlJsamw2RDE2eDB6eFFRdFJxNnRDT2QzQnJ0SldHMDVZV3cvTlpiQnUy?=
 =?utf-8?B?R1N5U3NsSlo0SllVM2luYTB4bTFsamI0TEcwT2hCL2c2elRSb0x0SXdxNm1a?=
 =?utf-8?B?ZU5XMEJUSVJiSGxpeUVZT0VZRURkNXBzNDNHWDFPczVMY2VyWGh1WkFQT21R?=
 =?utf-8?B?YitXM2xsNUFQV2d0RUhsSzAzZG1IVjYzcjZLaWNoQ29qK0IvdEttdDNNVkRJ?=
 =?utf-8?B?WWw1MVFhSWdrcjJLMUp5aC90Qy9kQkRoTEJzeGxTaXVLOFd3VHlNdz09?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 619d03cf-ce8d-4a73-91a6-08df546a2e54
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:58:33.4384
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hCEczBLGaxK2yQC5eUwPYiDWraX1ecCuADCXpxCHBhJs1CqAAfFZW0o8qMHEIjCGAW+xzk8zUYAk6+iBEYjps1WPK3arumMRYpyvEaoBQpU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB12345

On 12/7/2026 12:22 PM, Greg KH wrote:
> On Mon, Dec 07, 2026 at 12:16:39PM +0000, Diogo Ivo wrote:
>> Hi Greg,
>>
>>> Hi All,
>>
>>> This series fixes several transmit problems on the SCI (PORT_SCI) and
>>> RSCI ports of the sh-sci driver, seen on Renesas RZ SoCs:
>>>
>>>   - Patch 1 removes the code that disables TE at the end of a
>>>     transmission on SCI, which the hardware manual does not describe.
>>>   - Patch 2 stops the TEI handler from turning the transmitter off
>>>     while the xmit kfifo still holds data, which could stall or lose
>>>     output. It also covers the TE handling that patch 1 no longer does
>>>     in sci_transmit_chars().
>>>   - Patch 3 skips the software clear of the TDxE flag on SCI, since
>>>     hardware clears it on a TDR write and the extra clear caused a
>>>     spurious TXI and a duplicated last character.
>>>   - Patch 4 forces a TE toggle when restoring SCSCR in the console
>>>     write path on SCI, so the TXI that restarts an interrupted drain is
>>>     generated. Without it the RZ/G2UL console can hang during boot.
>>>
>>> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>>
>> I saw that you applied this series to tty-next. However, there is an updated
>> version of it which can be found here [1]. You may have missed it because the
>> updated series does not strictly contain the patches in this v3, but rather
>> adds 3 more with more fixes found in the meantime. This is relevant because
>> in the updated series [2] we address Sashiko's comments on Patch 2 of this series,
>> both here and in v4 [3], which were found to be relevant and eliminate bugs
>> that this version of Patch 2 still has. The updated version of the patch is
>> here [4].
>>
>> So my question here is what is your preferred approach to solve this? Are
>> you keen on replacing Patch 2 in tty-next with the updated version found
>> in [1]?
> 
> I can't replace any patch as I can't rewrite history.  So either I
> revert these, and apply something else, or you send a fixup patch?  Your
> choice.

Makes sense. In that case to make things easier on your side I will send 
a fixup patch bringing patch 2 to the form it has on v5.

Thanks,
Diogo

> thanks,
> 
> greg k-h

