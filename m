Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500055;
	b=IKeFHDLCKh7wVT4qL76cvtd8zWuNUx1jBNGSiqGke0dFUjzC+buArpIo7q18jjt51fqY
	 2qWKJzhDv+Qrecq4bq44gz7BS6jNyH70Q8biBsB6CYaeTZpb0SFktslmSkGRzqVRZt26S
	 CQWSRmK2Jp5yEAGIC11NC41jvcCXhVGipdwb4s0WIuKerNdH85ZnjYAdYsPeZdCFl0qgo
	 A3Vudy6wznrVuSistu1mTJffj7ZXEwjITCOfCgLzoDc64H8zaay2+7jfaADf00EvPeHch
	 YfkQFaIexXFQaFmycEugIBNljsMZ6kovTFV6CD9tXxSmtS/UtTj32gxu9Q4PYhAoPTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500055;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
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
	bh=ddOX25TXSJ+6wLJnpdmbTyJ1jij17lP8M8hDqhD4YVY=;
	b=xyh3ivXKwu7VCQUf0npLpuEMGdpe+86hFnb5Ye1AbcppjgNqerwXGRed4UA7XEa3aiSM
	 cc5cAEn7qEZpmr1G1PcgzTB2A7Lw5gOJuh6mj/kZH3U4j910S7PBUmDo4XhmUes9et3X6
	 f91jzYXNCbfWrF0jwyFsY+YOnakIrbdws6gChNsNXp4ye/pmNrUE0gyQ7NQ2aJPKesd9r
	 jvCILRdVcBEJxXFrJRLOQYaJFoqrnCmSnU14XnNF4YvSzK0TRxgYgmb5dMuqN0+3Zr4Rf
	 CkNtpVJJGvN5ZCBc3REpZt518ur47Z2WyOSiKQR2JYhuehRn2JsPNTxO3GYYs+4Y7pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=UQJCQYEw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.104
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023104.outbound.protection.outlook.com [52.101.83.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FA1606A332;
	Thu, 17 Dec 2026 09:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FA1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=UQJCQYEw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bciDp3Gu9i5qKXJugW3+dzYTWCtWzJKAb3ZkHTfLEmUwgDwY4Hp/4m1mjj30gPWglQ6fox7NJfmhbWSmMFBRt35vlwctK0x9qWWWGQRXaU7nD4SWG6zqSWMcQ+Q8prpp6TVtw5IdMmQ/XErtRgDTWlzCYZzSX3unfUxi9iVkDVGqPDuzlim6Ag+UdmhFKon10OHKlTBbnzP/mPXPvfFppMuwdGAd2TJ22fZFM4F7haqT83CPIGsAnu8QIWX5J0SBEOJ7GMc2Bfh4siyFyXAe11AkvBdfE/6Xzh6xr8zBtBbm9ukYmaOtHABz9XlTBOQNjjqQFzyz7LLkn1WxOG+QjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ddOX25TXSJ+6wLJnpdmbTyJ1jij17lP8M8hDqhD4YVY=;
 b=ciiMhQestw9b/ri5P/OZN5QLtwU2KFGsek8tbET5y76koG9hEJVVQ/Lmf79YKcgEAObf1UEqC8VBd+68dWajqsf2Xx5JTUMoU+1O642GKQ6BF0mg+hQob/XZVW9asxig3IKtfyf8YBPbw4nQTTSAOUPtcOs8daao9TUNGbibLTEz74JFl2yc3p/Na91eVM0Vmkf2brFsymppayhJWDT6X0wCfOk5Chwe7N4I1XcPSm5GzLNc+0Qo7M1/FQZdxjGrhbtNhVgMTtX+i8NS7XzCrXBDlS/eybhTAVL+eSkzTJ07Ju0j9HJ1SrQoL6Yf8cI2Er+JaqHQdsv7SdVxMTxdVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ddOX25TXSJ+6wLJnpdmbTyJ1jij17lP8M8hDqhD4YVY=;
 b=UQJCQYEwVNgNOE0h4SaLxPUOsBnf8vjA6jTRtUbAjPtbFfrkCtfAiOhgYCcfNK0kvMxeGfaM4/7Zzrjj1ZdD63Vyr7PTett9XA6G0Elcipmvvc61sbJuMzmW9HL5y4Y8pXaey+wBVS5BXfhxunHIbZsTvYWgQlytUq04htM+WKujDprd1iV7bBti9ehF6RIvb2iq4tmVr9D1jxVKO0LXK+1iGoQB1fSoTsQIGOEd0MNdgE5+zV9nsubiT/Spj6VNy7RzhG7Jrt7HVy01DPbcCQFVI/MQWxD16F1zxZwtn92bunjov+Sgx4E722vbzXVkfa9HI932q7KLk6OHIxon+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by GVXPR06MB625319.eurprd06.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 09:34:05 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:34:05 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Subject: [PATCH v4 0/5] serial: max310x: transmit path fixes
Date: Thu, 17 Dec 2026 09:33:53 +0000
Message-Id: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIGsI2sC/23PwQ6CMAwG4FcxOzuzbjDAk+9hPIytyBIBs5Flh
 vDuDhKjBo5/m35tJ+LRWfTkfJiIw2C9HfoUsuOB6Fb1d6TWpEw44xIAOO1UFMAiHSNtbERPsVa
 iZAKqXCFJY0+HayNNXW8pt9aPg3utGwIs1Q8mt1gAyqgEzaCBklUAl6CsVw910kNHFi7wX6LYI
 XgialHlwGVjuDBbQnwJvnuFSITKGsOKOk/f6X9inuc3efqGXzgBAAA=
X-Change-ID: 20261112-max310x-tx-fixes-eba3803195ae
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500044; l=6765;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=5TFmB+xGMN33ezLPbEMjWchj/O51s1nWxrrZqWW3bVw=;
 b=pQvowhKnBqa6bWhxt2Ce/V78+J/Bj0GuNiBK55XGZmlMoZxwjdOU+PG4uCXa6n3JRzvx/1A4B
 S726o8xWNiHD1lIQkIBEoLFbqjZ132J2gQG/E9T02AKKo5Zh0KXhoHy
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|GVXPR06MB625319:EE_
X-MS-PublicTrafficType: Email
client-request-id: 71d7351c-e08f-4d15-959c-0dd45de38cb9
request-id: 9c7cc7d7-05ab-4143-e504-08df5c20e45f
X-MS-Office365-Filtering-Correlation-Id: 9c7cc7d7-05ab-4143-e504-08df5c20e45f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|5023799004|11063799006|56012099006|261009223027099003|3023799007|18002099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261022075727099003|261026121527099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	Z4egMz+Kkg1F7X9qZjQugnUNtNzdjkAzgN725ZwiqBNvQJJUa2Udz+sU4JeSUJFKu4tGHOy2g6A2Vg5qdTlvN4GYxpFmuxWy5K5GmYz4b3GdVIX6pFrsJ6xPUxNzl+dlzhY/M+xYXrV4dkCkzoFXhv71dCIYzk/KrPyRk//FubZDcomJxlj8gEzKOBpaBO9lN816gMrbuk3DuPruu+FxloYFcDoeSaieI4cMvHl4j/hGm47lXMuOHBVVl9Lti0hr2ilYgCubuFEys65eLUmV2WvGKgQbPZkdu2je22V3sbZUszt8h8YZzTrqsG/5sbxhZVcuA4fDILxeJoFF0QvuijSvkdmi2aO5aT/TWXcoWtI/w67/cnyi28AGI8CrZLcO9UbfpQppLiucU/7O9cuG6sNyIfLPzJszvahtcLv0sqzXEHCIiHOGWmqRXXfv03UstA1Nr5ZXNMM+olSLxctMDTuZK2a2oYJFf2LmG0FTK5WDw2Eeqmy457AzOp1CI0wexIVNCYkzIPTfe3KCaGCpXsVgi3+1T7wI/m4eibvi3SD/k/kQKVMZbCQePQ+HfBoHKy40Iy57JbJ2tOPdHhqKlvf8rL9BEJZ/W2HOl/SJxBDMnh0FhTKCEqjM/bU5z1qsc9IZ7zRAYWw45GQynjq38vwZigeuuaTstB9AVMt6ems=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a2NYOTNqT1RVSUFCa1pWSi9lU1NtR01vSnZXNDAyTmRqYWFtaUx0NHExNVda?=
 =?utf-8?B?OXFHN0ZkWHBYQTc2OVFPNFA5Zk1RREcxL0NUNC8zOUJlSXFobDA3WkhHMjFW?=
 =?utf-8?B?SkNCYXB5dDUwTTlvd0ZySlhOL1lqNk1BTkhHOEx3YUk2QTlwVHpvTTd3MUkw?=
 =?utf-8?B?ZnRxVEQvU2d2ZlNZSU42cHlLZ0FRcE1YbzlMYlU0VXB3bzNNNmc4TEl5a3k4?=
 =?utf-8?B?NkVPejB4WVhVRWNjaCtXQmloWkxOcEN6K0tYTjlSVDJ0STU4WG9yeG5LZnhG?=
 =?utf-8?B?eUJvYlVmZk9OYkoyTG95YW5JVk80S0NpNWg2OFdWRHR3NTFtN2M0azNzUndm?=
 =?utf-8?B?a1krMWdNWWhvRUZsaUY3L3R4eWp6RWo5Sys2R1dMQ28ySXUwbFFIN050ak00?=
 =?utf-8?B?YkJqenBWZERqaFQ4VnVvMEZTK215cnV6a01mOXVsZFhzSkpOSHlOUjdwQVBM?=
 =?utf-8?B?OFpPdzFYQXBwdnZJbzF0RGVNUmdLMmF5dlNJV2tuWTJHeitIbWU4ZVk5SmJI?=
 =?utf-8?B?SGFBVk5GUW4rWjJNWjRuY2Fac0NITWQxOXM5amRMRmxMQkdKUENWbjRGYlNt?=
 =?utf-8?B?RGgxcU5rN3JWTis3c2pEamNZSjh1RWdOREh5ZDBDZWxHQ2FiQzNPeDR0NFVq?=
 =?utf-8?B?R2lzVllzNTN3clgzSXF0TWZkMER2OU9MdTBGQTZPN1JzbnJHL2dQU24wc1Z2?=
 =?utf-8?B?WnYzRzlIeTBmbFNqS2t4eXVtVG9ZRWh3SUVxREp6SU5jUHdBNGJHbXJrY1VW?=
 =?utf-8?B?VFp6K0xPVlJPN1VTSi9TNm9FcWYvb2JNdUxFMDdDdWY5S2MvYlRMTTlEeWZV?=
 =?utf-8?B?UG9iYWF0SXVkZHJFWTJ1T1pFWmc4UnNPaHlWVTF4V01KcDZFc0lsbFhybHk2?=
 =?utf-8?B?OXU3SEN1UWJFNlpuQWhNakl4M096M2taZ1VsSXFvcUdMVWdtWERmQTVRenVu?=
 =?utf-8?B?d2Y1OE5vVlVtNllyK21kbHJ1SzhZWkwvMWlqeDZCZzEzVDAxMXhHRjBiaFhw?=
 =?utf-8?B?dmVQZGY1blhtOHZLb3hKOGpFdzRqSFVkU2lwYzFzbXVyVGQ3b1ZsaEV0ZTVq?=
 =?utf-8?B?Uyt5Z05MeVoza2RuSllybTJOSGVucG4veVNtNnhNa2ErN2V6aWlHUTN2dlA0?=
 =?utf-8?B?TFNaVVY3NkdvbzNBSi9VMGdFQ25sWC96dzIxQ3RESEU4YmZSQ1RZOVFxcUs5?=
 =?utf-8?B?Y2pOT251amM3ZUhmOTJ3WWI2RmhweHpjQ3F6M3h0OW9OTitTMlRmdzNVdlJn?=
 =?utf-8?B?UGlGZXVyMnIzKy9UenpEZWJMdDVYbmVtdzFqRC9xNjRKTk9mMzh1cE9CTFVh?=
 =?utf-8?B?YUkrYlBzbnN1cHFFOVRBWi9UTzhsMUhibGZadjRUWlNxQmpCbEdmSzRyQkxF?=
 =?utf-8?B?REh4K01jL0VwaFNEenRob2FweXFETDNjcmlBZ3UzcmxxRTU2NUFXOFFaQTg5?=
 =?utf-8?B?OW9JWUgwYjkwNVIwdXNDRndYUmZIa29ObFc0WHI0aEpXUDdCNG43d2tBdklv?=
 =?utf-8?B?WC9LL3lXb0wvbjcwZHBINVMwNHU1T1luRGRrMGgrWXZEMnJ3WlZ5ZktsSVkx?=
 =?utf-8?B?czU5OTVtMDN0TjhkZEFscDJHZEIwb2J2V1EvS2taSmZydC9wWW9nbitpcTVw?=
 =?utf-8?B?ZjU2L3F3czhsZGlUNlVtSGtQclJONmNKUnYwWUlLbDFSSjlTWldlQ0R3TWNr?=
 =?utf-8?B?OVJGRk9DUit0ek5DT3NpQ3ZmYkVrZnV3UFM2SnAzbjlmdEI5YUMrNXR3NXFH?=
 =?utf-8?B?UFFFNUdnM3E1V0FCVDRDUGFwYmVwMWdOUEtMMGZyQmM3RkhvTUhrSXdqM2N2?=
 =?utf-8?B?NzF1cWp1eTFBaFc4M0dhc2d6bGZLcDRuaWk0TTVtcmNSNDUyY3RZYkxsUDFq?=
 =?utf-8?B?UXhMVk1XM3REeVk5K0tiaVFZcnp0WmtWV1lLbHB3QzF6dzgycU5PcDMrVTRF?=
 =?utf-8?B?TnhnOElBVmMyUDMxbmxMb3Rob0lmV3pNYWpDZGxhNW1QdW1ZQWFnSEwydjM4?=
 =?utf-8?B?VDZZZGZub3FZdXNZZTRwWU14V2FJMzVLUzBTMFIwelJMV20xbENWMGpmbXR4?=
 =?utf-8?B?dG95OWgrbUE5Y2RnOE8reEoyNXdUVHQ5bXd6akFPa0FOUklLdjlHbm1GUGdv?=
 =?utf-8?B?U25HN05KUGUrcU8rOEhSSVlzZ2kzSk1Fa1M2OUQ0RmxwUmlOQ2JXb01Ta3Ey?=
 =?utf-8?B?RXEwaWwzTEtmZzVkWHB2Wk94Smk3MGlHYThWdFRZSkVDQm56MHVLaXRxTE4w?=
 =?utf-8?B?SmdOaTJDdEQ3dXBYQXZ6cml3b0MzcVlER1lhcWhLeDR6YjhNWmJjN29zZ25P?=
 =?utf-8?B?d3BkK2R6cWZpTkgzaDdydTB1aU9QZFJFbTBWWFQzRCtxdVRscTNNa0pYNmM4?=
 =?utf-8?Q?aAf9fq2az6bXepP0=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c7cc7d7-05ab-4143-e504-08df5c20e45f
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:34:05.0829
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P6D+HKsMTmyws0HjvRtqF8n9urzeMF0XjVESyQqGwYaxj56F5HdCzZziYSiTj1rOi/a3mOTtBK07s+XVAgDuE+dR2aUASFZRBNBsLnpu7QE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR06MB625319

Five fixes for the MAX310x transmit path, found while stress testing
the software-timed RS-485 delays that are new in v7.4.

v4 handles the six points of the sashiko review of v3. All code
changes are in patch 5. One point was reproduced on hardware first.
Four could not be provoked and are closed by the code. One is answered
at the end of this letter.

Patch 1 fixes a race between the transmit work and a flush. The work
advances the fifo after the bus transfer without the port lock; since
the kfifo conversion in v6.10 a uart_flush_buffer() during the
transfer leaves the read index ahead of the write index, and the fifo
reports just under 4 GiB queued. tcdrain() then never returns and
stale data is sent until the port is closed.

Patches 2 to 5 fix commit 33632215e1bb ("serial: max310x: drive RTS
in software when hardware delays are too short"), which is in
v7.4-rc1 and was backported to 7.3.y and 6.18.y:

- patch 2: data written while an envelope is closing no longer leaves
  after RTS has been released;
- patch 3: a late TX-empty interrupt no longer pushes data or an
  XON/XOFF character out before RTS is up;
- patch 4: a flush that empties the fifo under the transmit work no
  longer leaves RTS asserted;
- patch 5: data that is only queued when a reconfigure moves the port
  to software RTS waits for the before-send delay. By the code it
  also removes the RTS pulse that a reconfigure with stopped output
  caused; that was not measured.

The faults fixed by patches 2 and 3 lose data silently on an RS-485
line.

All five carry Cc stable. They apply as they are to 7.3.y. 6.18.y
needs adapted versions of patches 1 and 4, and 6.12.y an adapted
patch 1; it has none of the software RTS code.

Tested on a MAX14830 behind a single-core i.MX6SX, on v7.4-rc3. New
for v4, with the five patches:

- TIOCSRS485 to software RTS, a write, a termios change and
  TIOCSRS485 back to hardware RTS without a pause, 10200 rounds: no
  wait state was left behind. With v3 one was left in each of 1465;
- TIOCSRS485 to software RTS within 2 ms after a write, 43000 times,
  most of them under CPU load: the block was never cut. v3 did not
  cut it in 11000 either;
- 2360 breaks, alone, around a write and around a TIOCSRS485: the
  port came back to rest every time and the next block went out.

The tests listed in the cover letters of v2 and v3 were repeated with
the five patches, in one run of two hours and a half: flush under
transmission, unbind with a blocked tcdrain(), RS-485 loopback with
data verification, 7682 baud rate changes under traffic, 12536 polled
writes, 9514 block pairs around TIOCSRS485, 9502 timed flushes, 7009
flushes during a reconfigure and 6974 timed tcflow() calls. No stall,
nothing lost on the line, RTS never left asserted, no XON/XOFF
character outside the send phase.

The last change to patch 5, the wait for the transmit work, came
after the runs above. With it the reconfigure, baud rate change and
break tests were repeated for one hour: no stall, and the same number
of rounds in the same time.

The envelope timing was checked on a logic analyser with an earlier
version of patches 1 to 3, on v7.3-rc7.

Known and not changed here; it is in the driver without this series:
by the code, a TIOCSRS485 or a termios change applied at the very end
of an envelope can arm the after-send hold while a new write is being
pushed, and RTS then drops under that write. Patch 2 closes this
window for the transmit work, not for a reconfigure. The tests did
not provoke it.

Also not changed (sashiko on v3): the transmit work checks for the
send phase once, before it copies data. A reconfigure now waits for a
work that is running before it looks at the transmitter. A work that
starts after that, in the send phase of an envelope the reconfigure
then restarts, still pushes its data; by the code it goes out with
RTS asserted, without the new delay before send.

Three findings of the v1 review are in code this series does not
touch and are not addressed here: the length of the batched receive
read, the CTS change handled without the port lock, and port->status
written without the port lock.

Tool use: Claude Code (Anthropic) was used throughout. It drafted the
code and the commit messages, wrote the test scripts and the hardware
test plans, and analysed the function traces. I decided the approach
of each fix, reviewed every change against the code, and ran the
hardware tests. The code and the messages are mine to defend.

Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
Changes in v4:
- Patch 5: drop a wait state left behind when the port goes back to
  hardware RTS (sashiko on v3, reproduced on hardware)
- Patch 5: read the queue before the chip FIFO and under the port
  lock when a transmission is taken over (sashiko on v3, two points)
- Patch 5: a restarted takeover does not pass through the idle state
  (sashiko on v3)
- Patch 5: restart a takeover at the end of a break (sashiko on v3)
- Patch 5: wait for a running transmit work before a transmission is
  taken over (sashiko on v3)
- Patches 1 to 4 unchanged
- Link to v3: https://lore.kernel.org/r/20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com

Changes in v3:
- Patch 2: a pending XON/XOFF character keeps the envelope open
- Patch 3: an XON/XOFF character is held until the send phase, like
  data (sashiko on v2)
- Patch 4: new subject, one comment reworded
- New patch 5: queued data is not marked as sending during a
  reconfigure (sashiko on v2, two points)
- Patches 2 to 5: Cc stable added
- Shorter commit messages
- Link to v2: https://lore.kernel.org/r/20261117-max310x-tx-fixes-v2-0-b395126fd23d@vaisala.com

Changes in v2:
- New patch 4: end the RTS envelope when a flush leaves nothing to
  send (found by the sashiko review of v1, reproduced on hardware)
- Patches 1 to 3 unchanged
- Link to v1: https://lore.kernel.org/r/20261116-max310x-tx-fixes-v1-0-61c01f180911@vaisala.com

---
Tapio Reijonen (5):
      serial: max310x: do not advance the TX fifo past a flush
      serial: max310x: re-check the TX queue before the after-send hold
      serial: max310x: hold TX data until the software RTS send phase
      serial: max310x: release RTS when a flush leaves nothing to send
      serial: max310x: do not mark queued data as sending during a reconfigure

 drivers/tty/serial/max310x.c | 201 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 164 insertions(+), 37 deletions(-)
---
base-commit: 64a2533d276e3799993c5591b1e657fb6b48c1f2
change-id: 20261112-max310x-tx-fixes-eba3803195ae

Best regards,
-- 
Tapio Reijonen <tapio.reijonen@vaisala.com>

