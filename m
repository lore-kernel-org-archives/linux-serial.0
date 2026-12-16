Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405398;
	b=do7QF99tlCKGb7z0LyDquIPWjGC7jkiMuEfpwIU9Mp8Lxjk1PdTbVx9lchPl/pSirDAv
	 iTbCNtd5vegkeNgqaUbZjOkp99ibf2kb1/W+hbkBwx3OwfQ/KgH+T0qUwZfLS1jsVpoZ9
	 X48jjZlrI0kLPNbsoZMdngMSIpjYDTCavtsXnwacprxwADraL0fQJx/YHOF5WBJBIi2Nm
	 OCvLav7t+G3tNOOGFOtyS9wW4Mp+o+SWWhEbp2RQ+D6tnIbPs5HQvoHzMWti5L2/7C0Ad
	 ifgxif1I1PJfYrBY1x0VTa3N/POuzIwH8pT7lLeXaTb9xmwAPB4utMQ8YejXgTdCl2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405398;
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
	bh=O3qcwMFuv+bIU/7sN4whuythkzHwt8Ap6602DQf3dkw=;
	b=ucq9JXYic3O/OAtTvN9qCpsx6AQge8HFEi5D0U7nQHLIExAZY36mEjX6DvcItvP6acNv
	 9DRucyD5spPrNQC10Ci/s2akNgQVMYBtesqqlOin9EMMOX556LBXWKy2IdtgX7siHafMC
	 wiaibllGBkTiJfySjGw5SPzBg3q24P9ADY/wUIQg3zxkore7iUwWn670Xb0o5h9rggbUg
	 mJLnkh7h88kSWmtHzwoMeyVVB9vzSbGEzPFCcH6KvQo1qnCEZYjz/SJQ+HAD4IfjM/51H
	 m8fzNc9WjU5O88qDEzRMj4/vN7nRYhCObkQShSykYwOqZ4LK90PRGTSaWL9XuQAk2QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=wrHY97dv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.141
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023141.outbound.protection.outlook.com [52.101.83.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441A2606A682;
	Wed, 16 Dec 2026 07:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441A2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=wrHY97dv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xf7p0QHr1MEcoDWWqYPUznLvtQAXOHbxoFXO5x+zchsmyFLINYrxQoWctruMRtr+vGlfk/RMdU9c/lxtmH9IOS2u/1X2E9C1LQgpheyce/WTpvpHL6Dyo0OWwlKfuxUF26qhe/k1G3dHLrIg/8wUDyUBv97rN+I2ohvQSUVJk32ItFi769i4IO69Uen4w3ru2Q9OLqgIW/mrypAmGEHYswgK9A9GQzbmO1HHknYxCT2XQm+j9qCcdP5Ke5VJzG6qAlX5VdEUNtHWTUvZ2VEOMcJBzfMU8tsHMVEe5f7ojFJ+fip4Ms5lwlH5MTjUxErJxlioQaCufsufFqzYqMopcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O3qcwMFuv+bIU/7sN4whuythkzHwt8Ap6602DQf3dkw=;
 b=wJExltSHnr1rduPrpVX9fAXML0Y9R2vnnevtBf2SnCEeTao5+LbFh0Y//0M/oDZD70tE/uPnLzFVYQBs3veTkIwuKMpRVEzHkhCaAq9oi8FNd78Bxw+F93M/rgXZv9E43PVANnquwq2EcS2TJWmZcHoIHMc+P5YU2nXjlCKnuQ+5YqoM/x7rX6QQS0WZoAqUYe8mF7iUiu12h6eRgCO/FRjrJVInrOB8OjQax9il7ncA5MQc1GWuSCVXwEwek3RRUccKmeo2Pi2VYPdIfgR22TqCAzeIQmEXRiAZGjTXaL1NFWE+oF9VZUxDkP17g3lwT1Be0wTvQ3rhsQU3QYEdsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O3qcwMFuv+bIU/7sN4whuythkzHwt8Ap6602DQf3dkw=;
 b=wrHY97dvZbbSRWMslXdW4M4cQ4JcLVr0WBGd6sQp/0OJqht1V5TuwXWKKyXZ6ZxOU76IWsfTDats/WS7WRBxIwbST+LSv/KiXQKKKU0mEpsBrHhHvkLtszgWHUxwKotW78cV/TFKvNVLoEGdwmtPQEE9a5BEeYoClzP8FeS8IWjIE3o7nYOXn/lVEI7MaEW3+upWblChgzSsRhpm61GOz6K2FBG6dpyn0navD/KkCWAkP6yonaNxBe8hYfEGaNu9n05PtDSXThnbfKgSwio9fItj95yWQfiujTLr2nXV7uoxJszp7Kaao+mqvoI4zdbf4CcTj4mAOly7Aq/yK/nctA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by GV1PR06MB9493.eurprd06.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 07:16:33 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 07:16:32 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Wed, 16 Dec 2026 07:16:24 +0000
Subject: [PATCH v3 5/5] serial: max310x: do not mark queued data as sending
 during a reconfigure
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-max310x-tx-fixes-v3-5-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
In-Reply-To: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405389; l=4342;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=DoHhToLCdQydk5duKpS3fNYxCTYLKjxP9bJ+Wg17Y1g=;
 b=fthZco0HhAp2+Pq+8O9jyB3tdWBUKPNNQ8NiDY89Fc4dDqTf+VnrRH9DpOgdWxkieaTqiBJgz
 /XSmr+oDdKSASQ9GrGjv5kFovxhQfcgdQx9r7TfS5tmwU+C0cHiYckQ
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GV3P280CA0092.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:8::10) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|GV1PR06MB9493:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0c8af22e-122f-4d95-8439-7f9c5f5ac637
request-id: cd8df4e9-eefd-4952-c7e6-08df5b448349
X-MS-Office365-Filtering-Correlation-Id: cd8df4e9-eefd-4952-c7e6-08df5b448349
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|52116014|23010399003|10067099003|261022075727099003|261102123227099003|261021123027099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|11063799006|38350700014|5023799004|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	26vXkaErfgxi6GFhkeg3RlIgblQDtAAmcEFbTb8GIYx6gffB9RBZZxlCp7meNoa1sCBfKkIJjQvYfqyxlvoiC6mPCOZ6H/LLnJUtrVq5K2nc2Ac+jhUlnxe573aSfsPZH5WiBAnTRYS1cvZVe6MXqH25ARXLwiYFCRY2oOX7Xg4eCXBxZa+bOVlWOVWWP7TG80bR+AkdPagF1onlVWknKPMsYcFqZcXhaOsw/wZJvhyNJSJQ30U16zM1l+dtpNbVP9rbVgvr7bDdcS1jKiOguybRjfIit3T2B1vc2ovlauDUXL2/BjXrGuJI7HCixevOx098x0+EYD/+bqyWKHScYgu8vgH/Smt16EcS6Urs3B/oOIq5dvpt++UM8bvXC1atrjPOS1D3rUFz1j5RWPjiC9u5I1ly9OcoI5CKWj1+BmJb/3+F7ukPkHDriJ10cnGnq9UzMRziZuTVYxjyLxQ8BK10MJ4ETiu5jLOYZBNmmJFSJU6+RFLqZO4xINBfNG1j8D4crwwEJ+ZFFnBqxgwMYNukYkC+1ZgWACrdCptOu1GmD7FhflQ71zWMKchNomWfv+jcz57PHbODBi7lrzTiNIbm5WL6mj5nWmwWMG0IBs+hIbVvxHGLum5jdHfrQYm/Oif0qB1snaBOpZASvG5DIQe0xE0Eax5Rd80ActaVktY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(52116014)(23010399003)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(11063799006)(38350700014)(5023799004)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TGowVG1KSm5aTHhXYVNuRG5USmlkUStldXFnZE1oZVN3cCtGK3Y5QnFYSWUw?=
 =?utf-8?B?WHh2TTA3b2FnNEZFUXQvZzFEaXdsTHZQWHdxUWxJeGEzOUJJaldVRm5XVzRv?=
 =?utf-8?B?K3VMcTkyeHB2dU5xV09QR3dLOFpiVTNvTVI0ZUNJL2NhOWdyUnJvNlNSbUVM?=
 =?utf-8?B?Wm56RmdFclltZkpFZEg4RVRRWjZUV1Fva1FYZXVRNUFuQnBtcVByZ1BHbWow?=
 =?utf-8?B?WnBCdDBRN3lSOGtoWDdpUXB0K1ozNzZibUd4QmJxODJXY2NRL2M4ajNRSDFr?=
 =?utf-8?B?d0pINjYxRUNLMmIvRE5LU1o4WDM4Skt2dERUR0Z5NjVXcFpwaVNFTTNpU0Zi?=
 =?utf-8?B?Q0pSWHhrU2JBRklURnVYeVVXV0hJVjZBNVZWeFNxczdPQlhWYW8vUmJCQnNP?=
 =?utf-8?B?eVpJVG1hWW9WWm1SV1VBRndsaThZL0tqTXlXVmxzSnczRHdzdUVKOE9CRE9R?=
 =?utf-8?B?b0N6OGY5QU9GSEZOTEtUUUlBdEhHSjYzZklpTXZ0K2daTjc0QUN1OGE0bDFh?=
 =?utf-8?B?cTQycTB0VXBiWHJhYklKL2lGdDIvYnRENGRBb1A0Z0JWNC83TUR5RmVISHZ1?=
 =?utf-8?B?MlNEWUZzU0RuaUFPTk8rUjluNHRRSjQzT3ZNaTNwT1F0MEFTcW5mZlZIeVZn?=
 =?utf-8?B?cXZZTVE5ZXBTT2xzc1Vja3BRQVQrZnQ2bnRxTzgrdUhVTE5PbEJrVmtkV3Zt?=
 =?utf-8?B?a25KdFlJQktubWorUTM4MUw5ZG5NUEx2NktrTy9TRGtQL2QxKzdtaFV2S2o4?=
 =?utf-8?B?L2YxNFRVVDZ5MS9uQnVodW81b2E5UzVkZERHL01CTlA3WFJyVXlsdUNJVlQz?=
 =?utf-8?B?alZmRWVsME5va3BPZHV5UVI5NlYxZGVOcFFMcmNBQXlzVVpMaExHaVk5a09x?=
 =?utf-8?B?N3J3ZVBobncrbWsxOXhjcWVtT2pPY0JNS0Vkdkg0Z3lUVmU4Tlh2dzl5ZWtU?=
 =?utf-8?B?ajRHeVlWZm5GRks5anhFTWRQcWdCOVJ0YURhVHFvTWhnVVJxeS9TUEZNYmtq?=
 =?utf-8?B?aXFYWkNvVGhWSEM4N2Q1Q1AwcWRvZ1hpRm5VY1FyR1RIWnZzMUYrVVllVHhq?=
 =?utf-8?B?NXBLOWxxSDU1eC9kVFA1dmZsbzNrYW1VLzROdy9Gemt6dGFOd2FHdXpzcWRH?=
 =?utf-8?B?Ui9CYmI2R3hXbzlJYUpNRHRFMCt2WEVkMTdmUEF6aWFrT01QZTU0Slcvc0xY?=
 =?utf-8?B?Y2VtaE9rWm0wWHEzQXFXMUoxdFFEWXRrQ0ovRnY0NHY1aUJNVW9XNjRFcVlR?=
 =?utf-8?B?T0U2Ty9XelNHQndReFNsWmY4N1FXR3BWbUZtWjlaS3Y1VWRHTFBUOHhnbzBn?=
 =?utf-8?B?OXlTRmk4SmQyNG4xWFExc0Z2U2VwZSs1c3ZSaWFPMkxBdmRISk9ENk5zOFNC?=
 =?utf-8?B?M2pOOHlVV1VOYTlUTGJHdGVlbkJqelBVeS9yQ1FHVWRtciszTVBUM1FtTnE2?=
 =?utf-8?B?aE10R3VuTHdsMGxxK2FwZG15MXJSWnhLR1RGbVhRdFVNeHptcVA4Y3lSNlYz?=
 =?utf-8?B?RVo2czMvNStuMFBaekFqYS94K0hld214TE1kemxLRmE4RE53eldRQUZFcGlK?=
 =?utf-8?B?bmFhMmRVVFk3ZThpaUQ5N2x2dVVUZ1c1eitCSXJkNU9GRTFnTks3RXlJZWx2?=
 =?utf-8?B?M25tb3lJUEx6NEpuN1d0dHFsY2hmYXN3R3FFOWJ1bExjODZnV1pyUEJVbGV4?=
 =?utf-8?B?aTlpcWlEYkJYTUpNRUJXMUhmSGUvclMzaEhiaE5pU1RLN0NIVDd0S2VPZmVj?=
 =?utf-8?B?V0huODEwb3k1c1JxL3oxR0g0WDc4NTBIbmxWWlNTQ3RZaUszYUR4TGVkQmU0?=
 =?utf-8?B?cFVuREpFTk9yVHZmOFprT1RMdFBlS0cyR0h0R1RvSVd0eG1JaC9kVGxHZnBl?=
 =?utf-8?B?cjR3SVlTZ240SElYTEpmVTRLc05zS3Z4K1FaVnQ2dEZOekIwenJjSHZhcU5Q?=
 =?utf-8?B?NzVwQStobHlPZHV4MmVQWEg3YWsyMUE4dWRNUUNOS3NzS0V2TnIxdStqZXlN?=
 =?utf-8?B?cW5ZejUwVk8wS3R5aHN3UnJ1NFVqNDgrYllodTYreEZxWXpDMkRJWkNxR1d2?=
 =?utf-8?B?M0MxMUc4R0F0WDQwS2MzUk5RSmZxZDNNN3QzT0NzRi9QZTNFNGdVQkNpLzI3?=
 =?utf-8?B?RDdqTURDUTJwUFBTSE92M2Q5L0xpdHVhRFRCcExMbklYZ3BDSm52MkZRekh1?=
 =?utf-8?B?QUVkZXVwYy85ZDIwVE9HY0J0d2s0NGdOcS9OWG9MWHpRM1FVRFRDZjF4b3pm?=
 =?utf-8?B?MVpJbUNFU01reEY2R09vTEQyQTA2V2xMd0MrcnZWSElSKy9IVmsxR0lURHdT?=
 =?utf-8?B?REdhZUpuY3M4alpGWDJRbDdPSXpFRXBFOWdUdmlnL0JKY1p6UEFiTFRjQldV?=
 =?utf-8?Q?II5GAZmliZC/MxcE=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd8df4e9-eefd-4952-c7e6-08df5b448349
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:16:32.8920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kdiqfprb8QSORVCcLY7nVVmgvtCYLSW31iiWkMDqGqOQ1xY6r8dchNantzCuuSbcU60o/8LBVGXAmXMwVbwQmFYCNFeuUVf86cXYW3eOS+Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR06MB9493

When a reconfigure moves a port to software-timed RS-485 RTS,
max310x_adopt_hw_tx() enters MAX310X_TX_SEND even if the chip FIFO is
empty and data only waits in the transmit queue. Until
max310x_restart_tx() starts the envelope, a TX-empty interrupt can
push that data without the before-send delay. If the queue is flushed
in between, the restart returns early and leaves the port in the send
state with RTS asserted.

Seen with a block written just before a TIOCSRS485 that moves the
port to software RTS and a second block written right behind it: the
second block was pushed without the delay in 428 of 3370 such
reconfigures, and in none of 4057 with the change.

Enter MAX310X_TX_SEND only for data in the chip, and hold queued data
in MAX310X_TX_WAIT_BEFORE_SEND until the restart starts the delay. Do
not adopt a queue that is stopped. When the restart finds nothing to
send, let an adopted envelope run out.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261117-max310x-tx-fixes-v2-0-b395126fd23d%40vaisala.com?part=3
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index d62ec3c3b4d116e78cf08157f4df646e5670c386..81a364e36957bb7a93baeec76c31d40456da7a44 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1197,18 +1197,23 @@ static void max310x_set_mctrl(struct uart_port *port, unsigned int mctrl)
 /*
  * A reconfigure can move the port off the hardware RTS path while the chip's
  * auto-RTS still owns a transmission in flight; tx_state does not track
- * those. Take such a transfer over before auto-RTS is disabled: enter
- * MAX310X_TX_SEND, so the caller keeps RTS driven across the handover and
- * the normal drain path arms the after-send hold. Returns true when a
+ * those. Take such a transfer over before auto-RTS is disabled, so the
+ * caller keeps RTS driven across the handover. Data in the chip is in
+ * flight: enter MAX310X_TX_SEND and the normal drain path arms the
+ * after-send hold. Data that is only queued has not started: hold it in
+ * MAX310X_TX_WAIT_BEFORE_SEND, where the transmit work does not push it,
+ * until max310x_restart_tx() starts the delay. Returns true when a
  * transmission owns RTS - adopted here or started concurrently - and false
  * when the line is really idle.
  */
 static bool max310x_adopt_hw_tx(struct max310x_one *one)
 {
 	struct uart_port *port = &one->port;
+	bool chip_busy = max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
+	bool queued = !kfifo_is_empty(&port->state->port.xmit_fifo) &&
+		      !uart_tx_stopped(port);
 
-	if (!max310x_port_read(port, MAX310X_TXFIFOLVL_REG) &&
-	    kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (!chip_busy && !queued)
 		return false;
 
 	scoped_guard(spinlock_irqsave, &port->lock) {
@@ -1216,7 +1221,8 @@ static bool max310x_adopt_hw_tx(struct max310x_one *one)
 			return false;
 		if (READ_ONCE(one->tx_state) != MAX310X_TX_OFF)
 			return true;
-		WRITE_ONCE(one->tx_state, MAX310X_TX_SEND);
+		WRITE_ONCE(one->tx_state, chip_busy ?
+			   MAX310X_TX_SEND : MAX310X_TX_WAIT_BEFORE_SEND);
 		one->cancel_tx_delay_tmr = false;
 	}
 
@@ -1351,8 +1357,19 @@ static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_empty)
 	lockdep_assert_held(&port->lock);
 
 	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
-			      uart_tx_stopped(port)))
+			      uart_tx_stopped(port))) {
+		/*
+		 * An adopted envelope lost its data to a flush or a stop,
+		 * and nothing else ends it: let it run out.
+		 */
+		if (!READ_ONCE(one->sw_rts_during_tx))
+			return;
+		if (READ_ONCE(one->tx_state) == MAX310X_TX_WAIT_BEFORE_SEND)
+			schedule_work(&one->rts_work);
+		else if (READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
+			schedule_work(&one->tx_work);
 		return;
+	}
 
 	if (chip_tx_empty && READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
 		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);

-- 
2.47.3

