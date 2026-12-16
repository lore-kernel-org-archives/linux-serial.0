Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.143
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405398;
	b=idkWdttpXgXwBC0sMZTNJarxWu5klzewePd3375QNxxSJaOQZUCNh2zAc0wCIx8kZHMp
	 fC9p7vetV/+LknFpoRDubfciTvfwj7X39l98w55l8QxNH75ZHGQgIwnFFyLKnHQ3Ap6gs
	 u21ir/+TKxA+694NsjOu/JZZQYcX2JMl13c25SnhYEZ9XHtYOfTTPxOc6z9BvEnd2a6jf
	 tBswbr0YxHREEnuizJvyPuyH8KTEEGoSwjEVAGO+ShQQSXbsjo9Myrdemc+39K353kpKx
	 9yp0wpkB8u9AFTxmBudOTGahkBAqroJXvas3weWc9fUMbqHbNMG/qgAps2n8SfZzS8A==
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
	bh=b7jBuGzBvpbrqoJXHIFL/9/2GShmlv9Xn0AfhyXk394=;
	b=LwQZPUHsGu9EUCoVpNyHHm7DlQjmwsG8sWbGt/aUcB+ZjCFYCIik+07AJEwAhiFUNwv/
	 KQV0rpD7UDB9xf5y4KcZYZCuqjX9s7CkoKSA9y1yRLA+k6IMQ9StZhxeeOPuSE41iq/kd
	 Dj3b+fompwjk6+b+o2WffkGTMUw+64lO5ttK567+H1lGhnd9jrBC8aKroxlFH3W2l7puE
	 q6BJ1CJTIRWS+C5pd8/kUH4R5pbtWRimqv1GzcOrFIWW4ACTGa3H6Dw4i1Wxx1kitfOCR
	 pkepMHUMat9BDK/ZixwxUgtl12O7LfsW3RYXHeg28bV6LgvTGQaWX0HYeXrPn7gPU5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=KlFKHuV2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.143
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023143.outbound.protection.outlook.com [40.107.159.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7C4606A322;
	Wed, 16 Dec 2026 07:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=KlFKHuV2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QL/LgGxh8p87si+5mfyxv9nK/2Scn3pNq640UIwDrkmZBEE9BsFmDpB2KopCYU/e00jqreoRUSA1D+e1TflFfn8mcD1QoOG7U9P0x3peMdKp1fLOYUxrSm4v5Z+9sIS2VsNabx4I2E0M1qVCpSv7x7VJ1h83MQLnihd6qJ+3BUY9VRENg5NKxKHOpJt0MsCCieQioSHBy4xynqmk9iV2Ike7z7FjHmTo4pGtCk8DZrTtQuEo6MWFTndUC99++EKi4VJbNvb9z5xXsDPQj8xMS95eMIgJ1+yAFeIlDftVExKPkZi74CdiNi7YSZVjupE1jaN+SLb5aYjNeADrxZ2lpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b7jBuGzBvpbrqoJXHIFL/9/2GShmlv9Xn0AfhyXk394=;
 b=It9uKtnDzhKUPcuLxffFXyW0xJRQZ9QkEtyCxZkhiyduZnGqr6OvGEC0Lyx9FLxJINtR4rHhH83E6MwWXjsxm1561IfH47x8HvLjZh1NX9wXk+lcVgxYSjynSPlbFgLSpk6a/pcd9rj6gu5GzpadV6nQjjHY5DztBxJXP/xoDUxAlKlw96ALIFklMLO4khoVFnMCfEVrU6eAp8OL4mNYKXGvz1FE/X6isc1qRO6YFI2JjxhTSkQYhjCJnys7r0Mn4osIkCzRibnG7ojbKCT4HPWyrWEZFU9H/bt6yqxELZXtWJa408UCC1MW5MCB9SSQt9QP1dia12DFJGrfy2LF3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b7jBuGzBvpbrqoJXHIFL/9/2GShmlv9Xn0AfhyXk394=;
 b=KlFKHuV2HFskcGO8z2OcbxQ9Yj8O2n9DqDMQfZcnQMuEAo7jpEhghK0clvgDEYOwnxBMDW3pcoaFAIKTD53SB5mRbVIWtFVMBBVR6mZSK/frJXfu9dohix/N54NtTZdz23lNeNIxcZGqyJ0XmSC/fRRA1ssyPKci87TD8Js/w4DLdEMTC82YC4RfIO14xwoLvRWITrCx5OoHSSGzBPBM1bxf4kliqQKLKyDyYc4fqPB/7XrvQLTnIGqocoLr2FhdSSwPs9ncrRw9Js9o63wu3UmTmtOIfaR/pulaoagOQZsZvwcxFlUuXu6vZbRbLzdsbtBTrJ7xqfjjLDcmxrDj9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by PA2PR06MB9657.eurprd06.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 07:16:31 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 07:16:31 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Wed, 16 Dec 2026 07:16:22 +0000
Subject: [PATCH v3 3/5] serial: max310x: hold TX data until the software
 RTS send phase
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-max310x-tx-fixes-v3-3-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
In-Reply-To: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405389; l=6882;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=f69ZXDF0QHCkIYPH0gnPz4t/4epVu+5AC9cMzPmEhqA=;
 b=3IyNe0Gp1QG06tvLREiDmp7PLCyt9fk+TH+eXOEyuZzfmOMM073t3iOpmcOlixlQmcURMFtgV
 9+Hyvz9LBKeBHbLEvYhIcd6/Uzz7PN3+zq3Gpnp9ZF+fVXWmdcskqEh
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|PA2PR06MB9657:EE_
X-MS-PublicTrafficType: Email
client-request-id: 81dd8b56-7826-4848-bba6-9d844e8f36dd
request-id: 16dd3fd1-1018-4b41-4b15-08df5b44828a
X-MS-Office365-Filtering-Correlation-Id: 16dd3fd1-1018-4b41-4b15-08df5b44828a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	qguUkyKawmt5/YCbMutH28M8L7FHMRm0tq119eeVU+xThNaTPJ5+z1zDkPpyLFz1EQFfTTF3+/7PozLrT91EKAC2siYNCjv3KurGatT26cRVToL8LfOl589tdv4CVuoMrPZYoygCobdp0sg1PigbtR8lgrLd0b9AXILjcSd+Rnt02pHZfDAg8a+sH+LiM1yvqk/E1IdPd7D19YDG/wXSYNxjhS0fhYB4BHJwG8nDKmrp5nO6Z08im7V+CRpb1ETPSYUuLYGOC4+fbcFvqwIcVYoe8jdDTmUww550kWpnyk3VR1+1iS3ZCX5e7glaw/+2Yq4ucrdz97+jW2QBP0hvXiMAF6tIDY0Hu0C9nHsgAwwyQp4TJQPDLzMGWnj9gTKFaX24u1W/2PaUVOSDEl/is4fpexFOt55JNc3TRn8R+28i8gYqs/Y6g8vtMTMQvUajwkaHpNEo+JZjTxlyF5V37kOgtMIFUh2sDI2rP6TVnV+3fCDihwzQcZTtdNdntxviHjE5ula2qcm3eLXBjUNYG+QhBtxERjFHyGTRjyhmT44T7i7vr9RLqd76giRRC+hlbCh8MCgpvIp8UCSwG7C9wxLoh0cUR4XaqONkCg5AJOJg1dKjhNfoSm8O0LS0X/0JtjkUDg058uIZ1zz1bzD9ggrdMzl245xOd+94W9qC8IEQpOxwVNXKJK/lGTtCRX9mK2aqNSzHPl+zfIspXgYGNrZ8iOxMwD+PL64t+6OjDUc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZVVXVjUwSDZMUmYvbXh6MWN6cnNOUHgyNGF3MGQ5aW5UM0NaU2dXOHMxeUgv?=
 =?utf-8?B?NHFadnRHWnM1ZGw1Q3RPREZwa05CUU5qUXIyekVvOU1MQitNeXBVQzA2Z3lZ?=
 =?utf-8?B?amtTbkNnRnB1REdab3htTHdydnVrTHdZTnNHL3p0SStBS2Rqd3BlWjBEUFZF?=
 =?utf-8?B?TTRjQ0ZsSjVQNEZkbFNiUm01N2MvaHBjbUhRRkZxTTZ5SjRQWXQ5dmlQZzRH?=
 =?utf-8?B?aXZVOUhPWWZXUFBQaGR6Ym1nK3dqYm43M1FCOG5KejBBWmVUNjkxc3FiZFVt?=
 =?utf-8?B?cnRqakRWTU8vY1ZZdGN4U043ZHpPNTg0WUJlODNLcGEyaHRiK0kyRlhKT2VQ?=
 =?utf-8?B?bDJmUmJyZG5aWHNzZXVqaS8veUtQRjFadjVoWVhPRW5VUDVyU1hoNVhBdTVG?=
 =?utf-8?B?ZXhubmt0TlpwSkJSS3E1VGtPTkVzZXJvcksvWXBkRjc0dEVEV25CZjFlWlMr?=
 =?utf-8?B?NzU2UFBwZlRobXpId1BCeklnemljWXF5R1hKbGxMRDlYckFld3JUQUpxMUh2?=
 =?utf-8?B?UkRuS2JhbTRNV2JoMWR5cUtocG1wbWNlY3NIQURUb1RFMEZTbnNMRGViMTZJ?=
 =?utf-8?B?NmMrYXY0dVlxZGVkYVV1eFFVRmh1TlpKZ1k4dXhnTjdUZWZuWmYrSXJ3WStl?=
 =?utf-8?B?ZmxPZW1ycklnTEFrQlZXUzAzdEdtNzNwSE9IRmxiNWpFY3lqdVdBd0tpM1Jv?=
 =?utf-8?B?eHp0aElyR3dGU0hGNlZQbm84NkNKeVRGVU12em1JNDh6elpGMVJlamM3TWZw?=
 =?utf-8?B?THFYNTg5UGlpNEs0WmF3am9iVXV5NDU1TlV1WHJXVS9vNkdPNkZ2dXFCb3hZ?=
 =?utf-8?B?RVNTMG95Slpxc1ZhUEs0UFRKSC9CcmZKNDhzNkVlbkt5TVRyL2Q3Qk9Gais0?=
 =?utf-8?B?eVRaM3BFbFhBZjRzNjJ5dzVUUHJTQ3pmbUtML3dSUW9JaEIvZllBSFdObUxj?=
 =?utf-8?B?ZlNBejdaMngvQ3pRQjExS2pySXByYStJYldxWjdGbkdQYmtkTlRpL1QvR2xE?=
 =?utf-8?B?eUY1UTllTDUzdThJeXF3K2Vwb0ozbWJYaC9tQ2ptZ1N1Mlp6OW1LQUZSaXZz?=
 =?utf-8?B?YU9xblFESm14b3pFVEZsb1h3WlpMcTArQVdvNHhNWVAyb0J0dVhZMVRUNm1C?=
 =?utf-8?B?MVdDZjdlMEYvcEhYbVJkeDRMYWxEU1BpaE1jRGYwT2JsWmRSN3B2SllITWJz?=
 =?utf-8?B?VnNzMnFqQS9PSHhjMkoyNndNKzg2R0F4eFZPZTFxM28rQzB6LzlDc3ByQytJ?=
 =?utf-8?B?aHpqREdicS9rWUp3T0xKNm9DMmNUN1dYNi90OW1UZGdUb1Byb0F1djMrYmR0?=
 =?utf-8?B?eWNZVG5CdTZxaHFPMStKWXFRdDVVWmtjU2tId0t6U1A1ZlAwemptYnAxb1Vx?=
 =?utf-8?B?dE5VUjh1TVQ0dGp6OEJibm01T29IamFTSnVQNmNyeUZ2YmptdFZWVTBaTDJ6?=
 =?utf-8?B?Z2NMcjVZRUFBaGlrd09WVWl2RnBWczcwRnV6dU9VWHVBUEtiUldFaUQ1YmVD?=
 =?utf-8?B?WEk2MkVIaXU4TkdkcXdJdFZ5aXI2dWFDWWR1a1JMVjVjdGk0YThSa3BOOXVR?=
 =?utf-8?B?d25xMDhxNFNMUzJRZW5pR0REb0ZRdFIwQXcxYWM0b25WbjZhMkd0K2pVUTZx?=
 =?utf-8?B?TmhNaGdWMnZWSnp2aTJ1c2N0RVk0SkJ6eTUrSTJ3cVZqOXBGRFRCTmtKNzBk?=
 =?utf-8?B?UEY2blNsQVUxT0pMdVErV1pWVWJYajkxajc3T3IvWXhFSTlCeUVyRnBwc29I?=
 =?utf-8?B?VU1KOWIyWDltSTFCNS9pZDg3dTB1MlVFYnBXYUdXZHlwNWxsaS9TdkdWUjFy?=
 =?utf-8?B?cFRJSUg4Z2NMV3FKdDlvRmdpU0EzUkc5QlBaZlRUeFREbTkzcmY4S1NHYlEv?=
 =?utf-8?B?RXZRVDBLdG1tU3Z1bklMWXY3VjVHZ3QzNU05YW4vblZXVW9QSnZDdVJZdU1j?=
 =?utf-8?B?RG5ORitjYkVkaWxyZkg2K2pFK1F4djZXaTZnd3hObm1mUk5lZUVteTlVY1d2?=
 =?utf-8?B?YzhRZ2JDTndkMTlSWWJ2Rm9wcnNpTmYxOW1ZRm5jcmR4TjBTTVZqVkduMCtn?=
 =?utf-8?B?L1hKYi82eEtQdWlrTWk4VUdpQzVCaWNBMUwrSTRpUmE2N1phK3FVcnFtOUZ1?=
 =?utf-8?B?ZjBQUnpidy8vVHlVeGl0S2Q4UVNHbFNPcU5GUmgzemlzUEVNaHRpdFRSc3dj?=
 =?utf-8?B?ck9TNTVjSjQraDdrOGN1d3Yra0RsZTBoOXA2RkMyNTJzMkZMb0dBTmNvV1Qw?=
 =?utf-8?B?UnRDTm9KcGV3WG5yd3FBanE0a0d3WGlmYUNuRU4rSGN1NW5CckNQZC9wM0Fv?=
 =?utf-8?B?NmtqTktkTHhjK1VBU2JKRWdveWl5WHZDd1lsMGNndXdvV0pGSnlqQmpJUWpm?=
 =?utf-8?Q?0LyKW8spcEdUDezI=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16dd3fd1-1018-4b41-4b15-08df5b44828a
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:16:31.6375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UvHYnNTXZCLoMEI69c9BhISxiIdTSCkjhl8UHe43jRqmyZ4gxxAXwHP2rnhAjm0D+cmDJbpFstkNw8PjaYEg7hjIwe/MrjZeZ5wrGvzZO8o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR06MB9657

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
set_termios() as rs_work does, through a helper for both.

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
index 171f88797ebf8a36e76ba94bc1e47a84f564cee8..41fe3c5211273a50f51f67dfb7d171328a27a391 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -926,6 +926,17 @@ static void max310x_handle_tx(struct uart_port *port)
 	struct max310x_one *one = to_max310x_port(port);
 	struct tty_port *tport = &port->state->port;
 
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
@@ -1079,8 +1090,8 @@ static irqreturn_t max310x_port_irq(struct max310x_port *s, int portno)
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
@@ -1316,6 +1327,28 @@ static void max310x_set_rts_ctl_params(struct max310x_one *one)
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
@@ -1365,7 +1398,10 @@ static void max310x_set_termios(struct uart_port *port,
 				const struct ktermios *old)
 {
 	unsigned int frame_bits = tty_get_frame_size(termios->c_cflag);
+	struct max310x_one *one = to_max310x_port(port);
 	unsigned int lcr = 0, flow = 0;
+	unsigned long flags;
+	bool chip_tx_empty;
 	int baud;
 
 	/* Mask termios capabilities we don't support */
@@ -1484,10 +1520,19 @@ static void max310x_set_termios(struct uart_port *port,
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
@@ -1520,26 +1565,14 @@ static void max310x_rs_proc(struct work_struct *ws)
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

