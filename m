Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797054728;
	b=OMgKoxG/smoAD8kzVdSvzGL6YfvvhSGcyBgLyRU5CGGXGCUwlhWKzc8PVGHCljXJQmdU
	 3rTnIC1rJ6GoEKOtxF4gJxDGhnGyheLrK3W65c54CnvjS7TkR9J5xszQVpoQ+C8A/U6Nc
	 MNUGNfviw5hT0LAG8vG0IFjlF2LAAOF9gLgekFg+1lPnXg2wSMmD6cYy88x9UQB0/tc+0
	 zafAh3fd5WoW+Kn1mfukBxl8ZuWZJl9cm7DM8Uk1z0R/maPvYXtl9oAz9mHft+G1q0Zfc
	 lhVU1/xu7Uj44whY3izkMftEO+AJ6Qdt8E3pTgX90fTmLxjUVaMBCula5g9RyEdm5EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054728;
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
	bh=ECQ2YSbTf0cir//ogTX5OBEIKjvXWVKBmr0q2eDlKLc=;
	b=zrYQRjuoHMjrEC116Ro5qpPB8S6TbOqOEe5q4zeZAhY57A6yFV5kE7qcw8BzA6eJkT+x
	 SOK0r7QaNIKEKd5vmIPGuSG4j1/V+aap29Lwc5JyTt5NZNTNIsxRfSj/75SDbg/Z2pgrp
	 6esg41HQWEyHtKITQgNKutb5mukQgSXwkJJc9OpKLTa3QIjPwpn1FpYH1KqtkVJxanqq1
	 NfV7pdRl1dlbkhjpToIbr+GkzJRHX+zyHE3PiVop1O4TNBWswD/1ZUnLe7HUADNS3t5+s
	 bqoMEXkJPb4HfFhmP5ijVh/qmoP96Xl5K4p7gzfFWOqUSi5iHcRB77d8Mv60b6+LGBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=sNpY0TAH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.109
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021109.outbound.protection.outlook.com [52.101.70.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F49606A338;
	Sat, 12 Dec 2026 05:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F49606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=sNpY0TAH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pAqq0+2TbnlCiRXUUB0DbxzQ8n3keaZXS8lIivZI9x8POip2W+Cgf9ReTFrMoMHSY/OHKmERdjp/A7lyPoQlGWpImbChSvI6aw/Sy2Ycjv77OOqgerb4PBTb1dqHtlqW+1TaiNuIY894CEWCafk5quk5ad270OsSvXKJUx4cWB8JAANGihDBXghCa4BcFRaSyOs55rhHJlqCsZUgHFUA6PVJdTEI7YKlvzXm1eBQqtiwuyBjs38hBGeTTCMcoPzkDN3ae4Gk5qRiVdj6hZUF8ajYl5VBOlQoAnuHrfgoJUiSTI/kfcVhgGujgnRzVEeAK39BEIQE9txxtER8EOlCtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ECQ2YSbTf0cir//ogTX5OBEIKjvXWVKBmr0q2eDlKLc=;
 b=DP265VDykuPRVJTkUm51syLS/pgAoJMNZfOSPihuZrYWHFOBCChfonODaVZIjK9qsIUgGY5ZQM6j4tYAuPvyrMC/cyQA36JhvKd4Yfl/6whnRF+xJP1xwKGqSbSbjJNoPLBnXncGeyD2LKYEQYkYEXBr5Mx//GHR296Bxelan5aROH+JT2pq3ZPs4YwmKSs5/BKziaa34LdvpHpO51uDibWjijzWLTXWWCyXWZm5yrS6tNsmPS3g2gErqBEr8kdpI3khnI49ChgFRslxkVHvxU5OktRcy0gF/9a7EqdbLcZufedMTKFvhQkCt45yUC7f+RZ/RwqrYXmsUDtFpcfjhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ECQ2YSbTf0cir//ogTX5OBEIKjvXWVKBmr0q2eDlKLc=;
 b=sNpY0TAHKE2GrN5NPjcfXDzBi3KBXNBcYhBajpWgDrM4+kDjncBAenSJHdK1yXRl11XoFomib7LEmVvxq+/zPWb22tji/GvQS2jWucQSbQKdrKeFYCoOeRmFuqwSc7TGN+EvbMEKBwabKd8yYjvwKE9WMkw7PIXJT68eL7GR2tWeuhIqdD/6zmLUTDfg029zRtwV0BOE17WJl4A4fLOWHQJ+7ckLdBvYVS8qD5z3bSh8yB8yce817hfyTMxcphlviH42SlBVglWeRmDCYyGhoKmBZmxUqUVhXTBrKuVtE+lSY0R8h1JiTvO5WcvGYr1GcKhGs4GkME8EDqvfv43/lw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AS8PR06MB7174.eurprd06.prod.outlook.com with HTTP
 via P2P; Sat, 12 Dec 2026 05:51:59 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 05:51:59 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Sat, 12 Dec 2026 05:51:50 +0000
Subject: [PATCH v2 1/3] serial: max310x: fix use-after-free on remove
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-max310x-teardown-fixes-v2-1-32c637efcc40@vaisala.com>
References: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
In-Reply-To: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>, 
 Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, stable@vger.kernel.org, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797054718; l=2712;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=BjpXeMoHoR8L37hKkgv8BCRv2F5+svpz+QcvDglCtO4=;
 b=rux0p95K8pJK0MzyHOK94IoKH5rGXUhBGjHKW0+Se3JDBtrviHazJXou/OP87SaLVG/qKSLuP
 1WnwwMIDOuUCS3YYAQ3Pu4k47Zo2Uv9IwuYUlET/NfUuNh7JBy8KMZT
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GV3P280CA0073.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:a::12) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AS8PR06MB7174:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4b6ddfad-8bc4-47f1-baa0-e3f1b8e67da7
request-id: 96d1a842-41e2-4e4f-b095-08df58140989
X-MS-Office365-Filtering-Correlation-Id: 96d1a842-41e2-4e4f-b095-08df58140989
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	VhE1Xyyx95E5TelhJn1/Kt/oUd0i3wpYI2G9xZVcv7VNXKHhpPhkpyJyF0lfBD6/kEB68lhg8tQb9D6wkfu1KbVMiLPrAP14FaZAaaLRs1gEEBKZSak8FCc6ptQYo7LzLwuyzQzKw48sicmHexeuhBqmpfMFemgBis9TU+hwXTq5dYoKlj7UrAuC+FUI0x2u+QQh4OLvKHhfWejw9ENuNjAfg25y0MacWjAfX/5O5E4WOVa09LJgIKRkatUc3ahR3UJInco3Yqj2FGrIs0S8fabfg3GPXKssGcsiNwleP4WsWAnkcj25RU50EKQhtgEMwXNBWhzC8fJRGT4WTdbaZyX4+09uhm3R3jnz8DidvCHdBfia+D9w25x1oyknj51bLRyaxPn8u8S9W13+4T6Kcj3M+2IHEInG/NWxb0+nWMaJm1O3VF8glM/foXSssqzsBe2mKC4jv2jdBztPKsSikmKhSeBUC5nHW/ESszmrAieamIqbJ7hpx/8F+Nc/ocJLuVBWuJTgXkqARyYyjGRgsaiQTm8abqkWRFRjJvspkfjt9Kf44nou3gN7woV0MmyoWee8bA9FwiDHB73F1JzKDcYPqokiINvrRMYd1ATFjcn7KZp6qG+Ywv+gXd7IG400oi1rIFhGfZyYH7Evs0Gad+zO74Uk4UIVPomC3hFDA2NIWvEtzLlI0edl1+D4r1DcrKpjm4uekbpMlaLCaEMc5iRUOZJqQoWsglTW0XWIzO8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXhrOE9CN3NleHRmNFByZkhqb0Q2Y3EzWU81T3ZFb0xzUVFRdW5LSzBNYm9I?=
 =?utf-8?B?bUF2UEpQR1VSNExWMUx6dzVHTU8vTVk0cDIrcWMxSXAzQStibHhYRVhlTkxt?=
 =?utf-8?B?RU5MZTkxNVY3Vk5oY0t2Rmczcmh4eWhVV1RPNkIrOGN2TkVNOS9qSFBtMzdq?=
 =?utf-8?B?dUtUWHhNdFZWZCtET3J5cE42OXgreWFJRzFkWlpJK204aGFXd29YSHc4ekRU?=
 =?utf-8?B?SWJGR2ZtWUdYN2hBTG1KUWJYU2FTUGcrYWZaSlU5cE1KSldaamJzMjc1c3Q1?=
 =?utf-8?B?Y2NUaXpNN3FuZDh3Vmpjb2c5b01OSE5ubUtMZElXRmxnN0d6Z3ZTN1VpL1pM?=
 =?utf-8?B?Ui9lS3lPWStsRzJwRmNUeHozZTdFa0E2ZThSYUVLdzRCVnVldVRQbGRVS1NJ?=
 =?utf-8?B?THdMa1hzMjFKbk9pcjRCV0NkNitCUExIOVBMNXNIclFRbkxoTHEzeUdUQW1k?=
 =?utf-8?B?YlZzb290dE9TMUtZdTlVYzZUMHlLRWhlaTYrR1UzZlhNS0MwR3pEM2luUjdG?=
 =?utf-8?B?eWl2cFJEZVlHVTFUZWlvTDRidUhqWXZ3QkZzRWJXNnJHaFIxRVc0Nlh4Y1lF?=
 =?utf-8?B?anVGMWZQZDYxZTM4RklqcTJrRG9GY3ZDaTcycVgzVDZZa2t0UE83OHJFMFRm?=
 =?utf-8?B?R0xjZmhZZG5LdWhRVllNR1Q2M1lVRHhmYkZ5R0ZkUzJEY2JXTmZiYnpFOTBG?=
 =?utf-8?B?aHVoMXYyMHUzS1Z4OWNyUFVPYklWblIyalN1NHdJMTdDZXpPUVJqUzRTS0dG?=
 =?utf-8?B?YlZxWWFMRU1lb1hSMWtZUGdkTEg2czRzV2FTajY0aGpoV3c5UEg1bjN0ZEdy?=
 =?utf-8?B?Tk5EdGpNdTJRTG9iNXgzV05ScVlCYlZOZWVlYis1d2lJTjRjd2VaZVZDYi9m?=
 =?utf-8?B?djJwcmp0cU5MOHAxcHZZSEI4Zzc1NGFGMWphU3BocmhIOGRYbVlhUzI5NDZK?=
 =?utf-8?B?WTZ5RnZYZmdBTVJSTlV4MVcxdGpFb29BN3NOY21PdXR0cWVsRVhCRWFOOXRT?=
 =?utf-8?B?bEdhekZqSnY5MzNDWUFHcmVIMllHTVBxUVlmTE1UK3VtRUtWOWlXS0hnRnFu?=
 =?utf-8?B?dTN1UUJwUUpndE5MOUNXK0RnN2l0c01xREdUdEFpOVlYVkR5SEFad1U5Qk9z?=
 =?utf-8?B?WWcxbW1zbkRwZmZndi9wMVVvWmV3N0hkY2pwWkFISGhJUkdIODVpU0RRZzJh?=
 =?utf-8?B?NVI3MnhqSERqL1hkS2NVcFFxVkFWZFd6cU82dTloTE5zN2V3Nm05alErdng4?=
 =?utf-8?B?VFpwZTA3d3JzTW4yRFoyNjZFZitKd0ZEK21Fc2RYdjlHWXhhazFsNUNmNTVY?=
 =?utf-8?B?U2R0cGxCSjBjQXNKY2tyKzFFdHkvZHBHZnNkMGtBRUR4NHdIbnMrVkpEWlJ6?=
 =?utf-8?B?VllTemxEZFhaNnRxOFBCazk5TW15YittbXRaQ3pEZ2wvYjlxSXEweDdUYUVD?=
 =?utf-8?B?WVNzOExUZnpQcEdEZEpId1pidGVidWxCdmNBN3pvaUZqdEkwelhmcUFsblBC?=
 =?utf-8?B?T3ZReFQvbUY2ZFEvSUN5emlnOUtXeUhXVTFnenc1TWFoam9rNmFVWnU5d3Ji?=
 =?utf-8?B?cTEvd2Job1ZjZVdwZ1JhZ3h6MU5CUU1IcFUyTCtKbkZjMng1RzJDRE5aMDk3?=
 =?utf-8?B?bWtkRXRwdUpxWEx2RFB1bmZibkR4YUVGSmRJMitzV0ZGWnRLU3dTQTg2d0tn?=
 =?utf-8?B?RWluK2FkbkxJVUxITi93eTJCVFRxL2VuMit6RVdoQkkwSmlaQ1cyQ2M0Z1I1?=
 =?utf-8?B?SlRoYlpFdW04MWQ3UHBKQ25FU0ZHMG9Fc1pPTzZBUng4K3Nka2k1cVF3QkRM?=
 =?utf-8?B?L0dCWmV2TmtnM0djdU1FTDBGUXVRSHFIV0RXdjBlRENTdXREWkR3YUZ5MHQw?=
 =?utf-8?B?djJSWllyQXBxS3U4U2RJRDZXSWFoYjdOZ2VWTEJzamFrbnp1V3RJa3F4QnNX?=
 =?utf-8?B?bGg2cmxZa0hjSThYc2hRMkhhaG9YNE4zci9KVlV3aFRnc3p3NHdaZ0R5YlpP?=
 =?utf-8?B?anRudDdERXFqQmNWd0kwRVgwbVpaUlJkSENLcTRCZnA5algwb2pBcmNaZmRM?=
 =?utf-8?B?L0JXeTM4RHN5bWtYNU80SWQ2TEVqWFhZSDBrZDJOZG15TkZJSXpFSmFZRUcz?=
 =?utf-8?B?b0tGa2crMWk5QS9nWnBiaE1Hd0d0RDRleDEzelRhUlBqTVpxRUhZS0p5alR1?=
 =?utf-8?B?UGZwWkpTZFBuTjRwSnJSdEQ3T0J1QUgrN3hQWGxPRHdsVXMyUllmdmVuZWhZ?=
 =?utf-8?B?OXNHczdsUEdpQWs3dG9YczJIMUtwcW14N1BBeURGK2NaL1k3a2ZXZTBBVGxY?=
 =?utf-8?B?bDVZcjZUTGhHOXJGbVRnV2lxN1FkdXdjTW9GNUdWcUt3QXpVWUVEMWZNS1Ra?=
 =?utf-8?Q?MT45IcZ3emMzrHKI=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96d1a842-41e2-4e4f-b095-08df58140989
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 05:51:59.3233
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Gam0q0KGY+V0Hrvz9vOsGOpAmMdmWI9XAfP82vLMzKFx0CQFCzqlRaTQ+FWVK/Lw0OuUSzpQK4H8K7EsaK/Q0cF0fN5efiXNz+8SpqHfYLU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR06MB7174

max310x_remove() cancels the timer and the work items of a port and
unregisters the port afterwards. An open port queues them again until
uart_remove_one_port() has shut it down, the hangup done by the
unregister queues md_work itself, and the interrupt handler can queue
tx_work until the IRQ is freed, which devres did only after remove()
had returned. The work then runs on freed memory: with the memory
zeroed on free, an unbind with an open port oopsed in
max310x_md_proc().

Unregister the ports first, then free the IRQ, then cancel the timers
and the work, similar to commit 36672c8d7d14 ("serial: amba-pl011:
cancel RS485 hrtimers after freeing IRQ"). The ports go first because
free_irq() waits for the handler, which loops while an open port has
data pending.

Fixes: 10d8b34a4217 ("serial: max310x: Driver rework")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index de8a1f05cf30ed121e5d62140f2e8dccb851a4ed..354563a655c6496a7aa88cce0b4dd9c58d3aed07 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -2068,9 +2068,9 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 		max310x_power(&s->p[i].port, 0);
 	}
 
-	/* Setup interrupt */
-	ret = devm_request_threaded_irq(dev, irq, NULL, max310x_ist,
-					IRQF_ONESHOT | IRQF_SHARED, dev_name(dev), s);
+	/* Setup interrupt, freed by max310x_remove() */
+	ret = request_threaded_irq(irq, NULL, max310x_ist,
+				   IRQF_ONESHOT | IRQF_SHARED, dev_name(dev), s);
 	if (!ret)
 		return 0;
 
@@ -2093,16 +2093,24 @@ static void max310x_remove(struct device *dev)
 	struct max310x_port *s = dev_get_drvdata(dev);
 	int i;
 
+	/*
+	 * Ports must be shut down before free_irq() waits for the
+	 * handler, and the handler must be gone before the work it
+	 * queues is cancelled.
+	 */
+	for (i = 0; i < s->devtype->nr; i++) {
+		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
+			uart_remove_one_port(&max310x_uart, &s->p[i].port);
+	}
+
+	free_irq(s->p[0].port.irq, s);
+
 	for (i = 0; i < s->devtype->nr; i++) {
 		hrtimer_cancel(&s->p[i].tx_delay_tmr);
 		cancel_work_sync(&s->p[i].rts_work);
 		cancel_work_sync(&s->p[i].tx_work);
 		cancel_work_sync(&s->p[i].md_work);
 		cancel_work_sync(&s->p[i].rs_work);
-
-		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
-			uart_remove_one_port(&max310x_uart, &s->p[i].port);
-
 		max310x_power(&s->p[i].port, 0);
 	}
 

-- 
2.47.3

