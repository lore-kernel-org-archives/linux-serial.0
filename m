Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797923488;
	b=hB6CMutb95la5FVBQ4Vl28gm7JZHXUU9p2zjPvUi6UPZgAOwAeaOz5hbrAcFAo1aCvDj
	 1hMkJrKiLx+rjQcv5138RzX1d0HWpy7hCzAhpz7jk4rEpT0Vg4/9BW02tgLMw+Cc1axL9
	 4EfBIsQIQXuBZmYwl9YTU85nGsC6VOy63aUM4y9odPAt1JPUJu5gZTGl+xx+/9bI8obsl
	 MuqU2a8rlXrG0xIR0njUyZe/k8S/nqvYfVhLNdMaFeOepskUGxtAXz/Zj6QE+g4nREjTl
	 Eq6FaMh3Fsz5Gzq2rMLoQsao0Kd14on2AAwh3FrlSxKvV6hDRHgoVdRJLnyuRJyI7qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923488;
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
	bh=+dY3Pw7AJ8qiJRWmQtnYn9y7qTmLTmFVbvVAHUGfZOc=;
	b=vbPnP+CO7JVPTeCK2vN5A191l5KwcxycqwVNNAFXTUpXGBSU2kfQflnDYhl4KHCjluAA
	 hIxmwnhpVGExiOOVRoPWO3p21kypexA/r8V+3FiwmuW10r5VO7fpdZVleiNm062u6KU7s
	 3oUk9sciNkRsHJhkeF3bFR5LHC2yWSh66WOYqsYeTOUd9HIFEFUXvVI8rK+Jr1YnLAjws
	 4R7jEov9RhsKV0T0BcCcFNQLD04ztIJdIyq4qeEvRDOX18SHGe3252EakrmMGi71u0GDM
	 skmsaaPQDD2QJgBzjUBd983amVC//equsffPHwv1IHqaf6uz48aZHsE0QhoibsfXzSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=(null) smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b="tkdC/vFH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.126
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023126.outbound.protection.outlook.com [40.107.162.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4655606A336;
	Tue, 22 Dec 2026 07:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4655606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=tkdC/vFH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hbuQGrL0M3a88vFQ0ftX3DqmQwhvM29JKmq9kVmayaWyRkBpH4Wvo8NeW8pd4uuQ2Tq8/tLk6c9w7Xa6dP5hvWkSoXqmc5f5J+1sb/MnnZxzx9g/Lmf07Wo7H2M9r5NOAAqNCimv049xzbjXCZCeW9p9uOZJTQCiS7MMy+DLIyBF1rCA0WXSWIpj2p+AHfIhK9mLHPSJy2I3E7u02R6eF9hRV0uSJP9+3GeoCEP4DxMjI3/IOoxXbq+/V60pE25JC6bhM2UvNeLW3B25YuzqF4jHO4II80F6rSO3szGbNHkriHqDBKyK7lxuDMrHXrPbASNBKnNdmLs9wxVEaFKdPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+dY3Pw7AJ8qiJRWmQtnYn9y7qTmLTmFVbvVAHUGfZOc=;
 b=tPzknm/DAuzWouECz7ipSZUIcJFP7aY93Zjg2yIkh6fEOgqedmPkJrzR17hR5dcHLKtl2GhpPd0pP421dn10GfvasrcQlaUtgOaPamGkPTlBDWvYvbl6rxmICUvsbtrRqpqr+Lrwa3QJWd8sYAfkjipw9f5Xmncen7v9CCn7l0S1iufwDejeI/Qv2pOnlNe/EYtJN4C9UHZD7MPy+F6oUDGte9AdpZJfBufikAjlm7h+NM+caxFJaZpSquXXV7xnpBJ/SjLys9dzSGbgncFxVOSd2XvcayzE00bq4BtGI1LV0bjzvUAF+wAwMNuUC+06OHbHjftD4Q91F7axEKOs7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+dY3Pw7AJ8qiJRWmQtnYn9y7qTmLTmFVbvVAHUGfZOc=;
 b=tkdC/vFH5ZIGHwMeCS5Vl9p/2cnKdbxpOwCZlyavQsgNVzd8ducqWdUCup86VOnGp5E/hro22DjA2MpSPSz613SXHzmwvTrbeBVwEzdZqMhT3Ts2N01/KJCnu9GEhixfQCeV3ntKjKYwpdLMdu5lEN6rsmiDOz1wxOJSwadw/7xj5f4ia0OkP4RNoKY1gaLWrXHyZmi0BNAjAkbz/zz6Gcll0Mx6wTxFc0GkfWP6IeQvbJ7LDGDvGFBuPL9SzqewFLceGG3gPOUuCGzmY6z7XtXPDX8GiQEF7r3J4cXbiJY9wSzcPHF2U/Qf+1xRzt0uYuWxGhCHCsYf7lRYhOpDiQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by PAXPR06MB7967.eurprd06.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 07:11:21 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:11:20 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Tue, 22 Dec 2026 07:11:12 +0000
Subject: [PATCH v5 1/2] serial: max310x: hold TX data until the software
 RTS send phase
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-max310x-tx-fixes-v5-1-30a909335c9c@vaisala.com>
References: <20261222-max310x-tx-fixes-v5-0-30a909335c9c@vaisala.com>
In-Reply-To: <20261222-max310x-tx-fixes-v5-0-30a909335c9c@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797923479; l=6986;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=2C4rgrL96c8T2laGucY89KKKXXFqiGdXG+ag7OzQe6U=;
 b=D8U9+DDIVV9jEYH+vsyW+z7X1kHS9SJXi8vrCrVsVqarmi0IK/tH/Ht8e62W+tSonde6f5/gp
 iducDfcIBLtDLCl+h54NgjDqhIeiIyynX6GWFYZpsmnF32BkjY8Wn7B
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GVX0EPF000982F6.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::1a4) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|PAXPR06MB7967:EE_
X-MS-PublicTrafficType: Email
client-request-id: eda1c7fc-4053-42cf-93cc-0f9403887866
request-id: 9bd5ce73-020e-41e0-07ee-08df5ffac798
X-MS-Office365-Filtering-Correlation-Id: 9bd5ce73-020e-41e0-07ee-08df5ffac798
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|56012099006|11063799006|5023799004|6133799003|38350700014|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nkdg9bRrfM1EjYo5Vnc6g9Ln7RFxEzG4McB9xtEvdwtnP+JDzR9NRDVjL6/wFQlMi3VCbsLJeiaR2b4Ew3XmXrO/qYu30j72eZxcfHArZsczkx4nxGqqIC4kcGxpBmA+XblhOmjSHXeXiInWXZ+J1yvtDuA2QDkCIa7guWnkeSLAz9YQtnA/+0pO6Q4cUmATFeFw+d78933gNn8IcXIkU4p0i+S0Ho1Ba1nmwg43PAGckspBviwRHoAlFMpmB8KaunU6INGHS2UFTx0YzWvWJ7TC58V5yo8SHaHYE71yalwHAkGqVrZGl64kax1GDqQRX9gkLPVICiuOUOpsa5G/MmqQsZHU1Yrc0pC9jHU3wILpgiiXcsE4Lu2AwWae9t/hEoPrNq39jXI9ybMlb1vTmjELrqA1WxMRSusMCp9IItt1tLe2VmXoNIqYQNclWwggjhTZ9fi85Ndxke4khV68FmATwiqNi0O+zsPRfD/1hqH77AkY6uJA6cmbWAR+hHCEvYOcDaoEHuJxmT6tZh/6FyeTQER8tHxWyVxHZ6aPJNLiKI9pPg8Jqo+2TMMouFoIOSwMYzws9iSFogmQX9BHm4sbby3iHKSxlRHZRpPvEKj/GLNb25yFE/HZDFA6VGO4E4Pd6Kse7k4OGvATg2c5Qz/BpTQRZ9QwcefGvAawbrhRbq2NLqTaAFESnZeElkPe3398/eVlaFgiECtalgIyxvW/f8RWxrBcWZtT6pS77wI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(56012099006)(11063799006)(5023799004)(6133799003)(38350700014)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SFlYT0lSMEhmOFZwVDFwQllFV2hpZlhzQTFnMGdaT2czbnRjN0NkVmJ1dUcw?=
 =?utf-8?B?dlgzdkFOcHZ2ZDF6aENYaEtJa0xqZ0F3ZVY2VHlTV0VibFVHamJGRmRYaUVo?=
 =?utf-8?B?SFBsZkN1SjNLU1h3anQvSmFaUm9RZ3F2QTZ0b0k0MjFzZlVPbVZYQXptKy9t?=
 =?utf-8?B?azlBUy92cXJNNjA4S3d0VnNySTNnRWN0YmE0MmlKUGhGVkZFRHBQNVF2L0xJ?=
 =?utf-8?B?cnc3bXBxdmJrYXlzOHFVUUxvZlQ2QUdXdmJydHM1ZWlJekhoaWp2MS9yNFlR?=
 =?utf-8?B?T25jTzhrOEoxbCtYL1JHSmlHRmNGa3N3ZTRxektuOGJSUU9pdXRBSlBtbVZh?=
 =?utf-8?B?NU12Q0k4eFVkTDBJRGRNUHREUFBuQ1ArTjQ5Tjg0QVRkNS9KWDJNTkxUbWR6?=
 =?utf-8?B?bnNod2tJbWFyWC91R0hUOFdVcVNlRnZnMzM3RTY4bTJDUTdNcVNRYkluWkcv?=
 =?utf-8?B?SUQvSVBqQUp6ZS9pMjl0elhJNSs0OCtscTJOb1ZySzRtZm81RWVEa2FiQm5s?=
 =?utf-8?B?dUFQbmczbFhZeVg5SlFtYkdXWjJwM1hVK0V6RzhyY3lBaVNLRHBqKzJoV2V2?=
 =?utf-8?B?TDNoT3hPSnRwVmo0a3FhaWpzS1NBVnNDRWF1SjBac2Rpc1IvNFQrT3RJZU9R?=
 =?utf-8?B?czZXOWx1TFhiUXBnaGhsZUxzOE1LYnRLTCs4aGFUNGVxQ2ZMc3FoMDc5blFN?=
 =?utf-8?B?Y25mWlJHTDJiOFJhSjBhNGUwK0VuT1NOU2VXTGw5RVc0RVYyZzREemdWMnNE?=
 =?utf-8?B?aWkwc21aV1FDTWNjcnpySTFNN3U2RWNjNFVHVmlDRHhVeTFrMHg2RDMwYlJl?=
 =?utf-8?B?RHo0VnNlNTJudVphaXNlSWdzVkNjb2JPUGlpdEVqOUc4REVEbThycGowbGk2?=
 =?utf-8?B?TkZURzZxbXdzRTZxMGtjSXZNaS81RjF5VnJGYStzYjVXMmJneHZzVkFscVF6?=
 =?utf-8?B?T051RnBWRVVDZUVpcDhwSytFekN2clZIaWl2SDhWZmNOL04rdDFjbFVqbld1?=
 =?utf-8?B?Ung5WmhGSThXL2ZReFUyMlUrQ09WVUF1STNteWNTWjJJUjhOU3hjMWk5SUJ0?=
 =?utf-8?B?dWxJNVN1SUNqWklhdnNCdllSUC9ZSFlWT0EvWW1aRWFoMlVaVEZlS1hpVnRp?=
 =?utf-8?B?d2RpWjZyRkU0YW00SkM4K1RmOG1RM3R5UklwNE1SN28vRXM5TnJ1eHpGbkJF?=
 =?utf-8?B?NXdsTGR1MzM1S2prWFp3VXBaekxtWCtaenp2TXJCU1MwbStBelYzRnJNSzht?=
 =?utf-8?B?MDFnNXRyNmV4OW0xbEJJTEVnRlNRNjhlUDFaamQ4SnpqaFpJOGIveUM5Wmdw?=
 =?utf-8?B?TVp6U0NONktYdnRDTmhhbm1ialAwbHIxTW84UHhuT1pxRnNxSVY1TTNrUDhr?=
 =?utf-8?B?VHJaaXYwSUZqYWFBYzRQY1ZMT2JuRktlb3BYUGdlUDZJNldXeG9sc3VrRFVM?=
 =?utf-8?B?ZlZ2L3hLcG9hc2J4REFlZUFEUjhSMU4yRW56a2VEREtEK1VpdHR5YnBwdWZv?=
 =?utf-8?B?MXErbDI4U1VKM2hSWGtSYnVoMXF3SGRaSUprTVcrZ25KU0p0MlE5QjQzUi94?=
 =?utf-8?B?eEdBOUxibzVET0FNczFxNktqVCtUVno3empwYVZnS0F1cHN0dTZJQ2tFbnFI?=
 =?utf-8?B?TCtjTXpOREQ0S3ZkZXdiSXpKWDNXblBlbDBDK0RwbXFjU0pEelRWUG9lQkEx?=
 =?utf-8?B?eUMvRVhBWEg3RnV5aUZsZGpKR1FpSFcvMjhiRVNHR1p5S0gwbm9IUExoVU1R?=
 =?utf-8?B?aUwreldHZWpiMTBoZ1JOSUtNMHFXTGpaUFMyT1VlSTExdUFwT2lqaGgvbFkw?=
 =?utf-8?B?Mkc0cS9oc1p1ZVAxdDdJTDl4WmpzZUMxRG8vR0NhL3BuNUFSSVg5YVRGSEVI?=
 =?utf-8?B?WTNyZVUyWDhCdFRpanEyQTQrUk9LN2tsWDN5WXpnN2ZSdzlRWGFHY1BFM3dZ?=
 =?utf-8?B?dWFIdHFaVHJBK1BMMGFSNGFlUUxObTkvQkdaUmRUTDNZT3pQNlJwRXJlenVJ?=
 =?utf-8?B?WmQ3MllGU09zdlM5QW8wNzJIS3EvQXpYTGhDWGFxTlRoeFdSWmdPYXhZNWVM?=
 =?utf-8?B?U3psQysza0puVWlSN3NpZ3Ryck9keS8wTC9yZmE3QlJCQXg0dksrNFlTZWZv?=
 =?utf-8?B?cmlGbDRSa0VnMzRNYnhLSFBCVEh3TlF1a21oT21URjBwN2Q0VzVIRjkxZWh1?=
 =?utf-8?B?d0pZVUtCOVhtVmNNQkU2VGFhc2lFUGcxMVhzLzZDZmY5NlJXVGdmVGdrbXpw?=
 =?utf-8?B?WmJQZ2VabUF3b2ltaDQwY2FtR2dHL2VuQW50YzFBck0yeHRBWGhwV1lyQUVO?=
 =?utf-8?B?WkdXc0pnZ3FURWFxcU9UT24xMUJnMXVwYTlPeDhJSTFoWDJVMStUMldaN2RR?=
 =?utf-8?Q?2rcY0rh4znwNDIUo=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bd5ce73-020e-41e0-07ee-08df5ffac798
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:11:20.5480
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ktMpyNOR6QmlxO83s9jlTP33flZIDJsQCrAFVmWs+1slXBL0Ny7ojOdY7pw3aHWtxpiCeRfYyd7MiCqHdLw98Hglpij/CD9kOdgC8vOSrbU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR06MB7967

On the software-timed RS-485 path, data may go to the chip only after
the before-send timer has moved the envelope to MAX310X_TX_SEND.
Nothing enforces that: max310x_handle_tx() pushes whatever is queued
whenever it runs. A TX-empty interrupt of the previous envelope that
is handled late, after the next write has started a new envelope,
pushes the new data while RTS is still down or in its setup delay.
The head of the write leaves through a disabled transceiver.

Seen on a MAX14830 with a 20 ms before-send delay: 25-byte writes
every 20 ms gave 33 to 88 such losses per port in five minutes.

Return from max310x_handle_tx() while a software envelope is not in
its send phase. The check is above the XON/XOFF write, so a character
from tcflow() is held as well. The timer schedules tx_work when it
enters MAX310X_TX_SEND, so the data leaves as soon as RTS is up.

A set_termios() that moves a running transfer to driver-timed RTS
adopts it in MAX310X_TX_SEND without scheduling tx_work. With the
hold, a tx_work that ran just before the adoption has sent nothing,
and the queued data waits about 0.5 s until the serial core's runtime
PM calls start_tx(). Restart the transmission at the end of
set_termios() as rs_work does, through a helper for both. The helper
does not restart a stopped queue, so the restart in rs_work no longer
opens a second envelope that would send nothing.

A set_termios() between two FIFO loads of a software envelope is
restarted the same way: RTS stays asserted and the rest waits for one
more before-send delay, as rs_work has always done for TIOCSRS485.

Correct the comment in the IRQ handler, which said that a stale
TX-empty interrupt cannot push data during the setup delay.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 73 ++++++++++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 20 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index f9898e6f7d59217d70c586bb95d9b86c8de31527..d62ec3c3b4d116e78cf08157f4df646e5670c386 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -927,6 +927,17 @@ static void max310x_handle_tx(struct uart_port *port)
 	struct tty_port *tport = &port->state->port;
 	bool pushed = false;
 
+	/*
+	 * Outside the send phase of a software envelope RTS is down, still
+	 * in its setup delay, or about to drop: a late TX-empty interrupt
+	 * must not push an XON/XOFF character or data out now. start_tx()
+	 * opens an envelope and max310x_tmr_tx() reschedules us at
+	 * MAX310X_TX_SEND.
+	 */
+	if (READ_ONCE(one->sw_rts_during_tx) &&
+	    READ_ONCE(one->tx_state) != MAX310X_TX_SEND)
+		return;
+
 	if (unlikely(port->x_char)) {
 		max310x_port_write(port, MAX310X_THR_REG, port->x_char);
 		port->icount.tx++;
@@ -1089,8 +1100,8 @@ static irqreturn_t max310x_port_irq(struct max310x_port *s, int portno)
 		if (rxlen)
 			max310x_handle_rx(port, rxlen);
 		/*
-		 * TXEMPTY latches on the FIFO becoming empty, so a stale
-		 * interrupt cannot pump data during an RTS setup delay.
+		 * A TX-empty read late can belong to the previous envelope;
+		 * max310x_handle_tx() holds the data until the send phase.
 		 */
 		if (ists & MAX310X_IRQ_TXEMPTY_BIT)
 			schedule_work(&s->p[portno].tx_work);
@@ -1326,6 +1337,28 @@ static void max310x_set_rts_ctl_params(struct max310x_one *one)
 			    MAX310X_IRDA_RTSINVERT_BIT, irda);
 }
 
+/*
+ * A reconfigure is applied: restart a transmission that it left queued, on
+ * the path that is now configured. A send state without chip data has
+ * nothing in flight: restart it as a fresh envelope so the before-send delay
+ * is honoured. start_tx() can drop and retake the lock through the uart_port
+ * API - callers must take it with uart_port_lock*(), not a spinlock guard.
+ */
+static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_empty)
+{
+	struct uart_port *port = &one->port;
+
+	lockdep_assert_held(&port->lock);
+
+	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
+			      uart_tx_stopped(port)))
+		return;
+
+	if (chip_tx_empty && READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
+		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
+	max310x_start_tx(port);
+}
+
 static void max310x_break_ctl(struct uart_port *port, int break_state)
 {
 	struct max310x_one *one = to_max310x_port(port);
@@ -1375,7 +1408,10 @@ static void max310x_set_termios(struct uart_port *port,
 				const struct ktermios *old)
 {
 	unsigned int frame_bits = tty_get_frame_size(termios->c_cflag);
+	struct max310x_one *one = to_max310x_port(port);
 	unsigned int lcr = 0, flow = 0;
+	unsigned long flags;
+	bool chip_tx_empty;
 	int baud;
 
 	/* Mask termios capabilities we don't support */
@@ -1494,10 +1530,19 @@ static void max310x_set_termios(struct uart_port *port,
 	 * taking over an in-flight transfer arms the after-send hold from
 	 * the character time.
 	 */
-	to_max310x_port(port)->baud = baud;
-	to_max310x_port(port)->char_time_us =
-		DIV_ROUND_UP(USEC_PER_SEC * frame_bits, baud);
-	max310x_set_rts_ctl_params(to_max310x_port(port));
+	one->baud = baud;
+	one->char_time_us = DIV_ROUND_UP(USEC_PER_SEC * frame_bits, baud);
+	max310x_set_rts_ctl_params(one);
+
+	/*
+	 * A tx_work that ran while the RTS path was switched above has
+	 * returned without sending, and nothing else pushes the data it left.
+	 */
+	chip_tx_empty = !max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
+
+	uart_port_lock_irqsave(port, &flags);
+	max310x_restart_tx(one, chip_tx_empty);
+	uart_port_unlock_irqrestore(port, flags);
 }
 
 static void max310x_rs_proc(struct work_struct *ws)
@@ -1530,26 +1575,14 @@ static void max310x_rs_proc(struct work_struct *ws)
 	/*
 	 * The configuration is applied: release any TX that start_tx()
 	 * deferred while the reconfigure was pending, now on the right
-	 * path. start_tx() can drop and retake the lock through the
-	 * uart_port API - a raw spinlock guard here would unbalance it.
+	 * path.
 	 */
 	chip_tx_empty = !max310x_port_read(&one->port,
 					   MAX310X_TXFIFOLVL_REG);
 
 	uart_port_lock_irqsave(&one->port, &flags);
 	one->rs485_pending = false;
-	if (one->port.x_char ||
-	    !kfifo_is_empty(&one->port.state->port.xmit_fifo)) {
-		/*
-		 * A send state adopted without chip data is the deferred
-		 * write itself: restart it as a fresh envelope so the
-		 * before-send delay is honoured.
-		 */
-		if (chip_tx_empty &&
-		    READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
-			WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
-		max310x_start_tx(&one->port);
-	}
+	max310x_restart_tx(one, chip_tx_empty);
 	uart_port_unlock_irqrestore(&one->port, flags);
 }
 

-- 
2.47.3

