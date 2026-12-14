Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229303;
	b=EEaAbM3LGfpU2b/bwo+ESIazWTKj/gSH/m/rcEYaw+kmYyi7C+o9RTqpn5/zul4ie7S7
	 2AYDlA6K6MJGTzqpCIHtX3eXgnb1fkP21T5AHQFqhY1o756uXhJY2qfX8KNuyY8WMjhTV
	 q3hALIp11msxYZepnWdylRZbu73kfsGkIiAJYyfHKQbjz8W18lz8hpW+8xQgh3xYJ3Jnw
	 qX3DgsZ4YpHJOZpX8GAMrqhiz6xadzwDVxxX0KhPUFhmt1dehUvqFYyG2CWQQzu8cvkz3
	 6zUXjR1sWi1vjGIVgAKmJjCpKQLYwlYLzzjHotX52KtA8B1ys9VMflDuDdNKHPh5dsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229303;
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
	bh=xREJuKOGVMoZqQfzvM9b+pXaZ+g/waC1rVEb/RdaKXw=;
	b=qaPxY7TB2hQUaAavYxXQiB1BMLKYRV+JxFVYpZ/vIojTnrVJ5qmD6oC4NdU15YEwgWoa
	 +CUxteKORWSn6fcJdB/Q0rzBzvU1kAGFOd6cDeaOB+LkvOU/eZK7AX77zPDC0lsPCeijS
	 e3Zk7Gt6fxjP45ABjSvZjBy0hmTPFv2943BEwoxms7SbxwZAiHGHjVrnAgoZg2fYHFF25
	 2qIz3/6ZaBOIz7UEUzWcHVSczuzdM/WSD7gzYfPSw5ru0wuCayj9hKdlAVZL8VD3cYsbU
	 waChZ9CPNoX5oeNPjw9SwCE4O/yn3BRA0od1NACs+tFwXxt8pStexfIQTCEK4u+1vTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Q68pElV4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.117
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020117.outbound.protection.outlook.com [52.101.69.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F682606A31D;
	Mon, 14 Dec 2026 06:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F682606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Q68pElV4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JN3CBCy8YncZXrMMtJjdcweIlWZmQsM/SFS2OyrSz023YNGV5BKkKy6un+NBtcOb5krY53cFkWoIK+auuFWfXl/kcRuhYQwjZoV4IQKzAuwagZdo6rPomgvSrW53aRBY5bsFuU+PaNLIpLqOM689XOtGSqkbGJhrJHkW4fW0XHXqUhTVBoXW29DV+n4bFSO+NiEHOA/X9Sx7mFVzHlfrr8SSGOQgus3iwUGDNtnZ3b2xlYVqksqcUwlTZ8WEPtqwHilBNN9NkQlTZBTF4GjEgzuK+ANXRlCDKFOWrPJj/IlvRwm6hfilucCBiTzX8vQP02/vAG8OLH5VIEnlFn1xbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xREJuKOGVMoZqQfzvM9b+pXaZ+g/waC1rVEb/RdaKXw=;
 b=xr8FbF1r7uXTkIoATWcLn+3T69qUN0nU+QqLz/YIN005bTPwJUbwnNGhhpyT253RKnEbkEgBZwMBntlnZplGJNhOpwFj+c5Rf1I+vub4fR0bpJG9z2g/Qxb8WHO7dKCZFyH9khLn5zOWIqsXkzHT0HZXJcUp1cVvGWaRDHot16ZrHupbYNnL1Pv/qBLDv/nvCWXPqNirGqnQaoOQn0ckaJf+ifGV/YRbtL8/55f79CcjVdUkWqmfKFnpUnxgkc0LvvYloyrWUdL6+ImZkNHN2Q06WtQbaVFLn943Acyv0P4ucAItnA/b2A2vrZPeADL5sdO8AVCRRfrwe3PIHr6hsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xREJuKOGVMoZqQfzvM9b+pXaZ+g/waC1rVEb/RdaKXw=;
 b=Q68pElV4GQoMIJQ3NVn9u4lL2mux+DbYsfdie9BFZJH4y/W6VdmROZyFo54ZRLahXk6m+me1vXO40ZliUCfDkkm5jn40RNvCbIEya75ntZ6/0d5JTj/i7XidTZBt4H+8M9H1M2eXFYnTSG+SmQ9Yjc+KYGOr73dgoWf66YnNsRZO8eyC75TeK4C8EORvQkTFdyWLDsMfVA0VBQdGIa1+PCn8OfaIgoyW0n1xXg7JWv/tA9bv4Eqmov5+Rk5Sjy65b5fn13Z0Yj8GaXqrRG9lrl5Ls5fNqfCBptcK6VIo+eGy5jbR4u3f6YXeFSIJFOFBcpLIQ8Z9ovhGLMcrmwRpOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by OSKPR06MB10051.eurprd06.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 06:21:34 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:21:34 +0000
Message-ID: <41ad5a64-c981-48e2-a54c-17d096bd865f@vaisala.com>
Date: Mon, 14 Dec 2026 08:21:32 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] serial: core: two fixes for the port removal path
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
References: <20261116-serial-core-remove-deadlock-v3-0-899237225221@vaisala.com>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <20261116-serial-core-remove-deadlock-v3-0-899237225221@vaisala.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GVZP280CA0035.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:26f::12) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|OSKPR06MB10051:EE_
X-MS-PublicTrafficType: Email
client-request-id: cdaf2ac2-1851-4aa1-bb3f-2063c608acb9
request-id: 5bf8c657-9482-4d39-488a-08df59aa803a
X-MS-Office365-Filtering-Correlation-Id: 5bf8c657-9482-4d39-488a-08df59aa803a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	u9wuT/HSfRe+43ZZDX0fBouoXt8ZtkvOlXqKXwxFvsHwHltNYQd40q8q6ai6IhIW1IX4bM/iUqrVH1J2lp5fNQe0Owyj/oS/xHYSIt7f9EfvMc25xw/O8dh60i1HtQ74RZIilLKMlEmxiDt1s4iV9C3FiFmcZRlDC/NsRADbJ9MiiNqmRo6bhG2oRQnpZ9uP5rNNX2ZHSf3c6gKio1xB370Xj1G6NsfcBP1US1D3RuTIjNFPm32p15DtEVKl3Emc1wy+8ubbjrujA7Ets0OeISFmhWbE47dHm+PskBgFBHX3J6Bro2SnxO0hw/rBhdaJMrQD1Co09ZaZHfi4pnmDnDbKlYbldV6Wzxlry0SABJ6Uo/wYYNJwKMqVOXoGJgkr4gbH03oTiAl8yT7BbTzy7f2Y3wcCf/PB7ezCIrX5VuuP/ZoWHqC6cOA16J+mY9rGuioE+QFEkKbOl/jtTY50c9zftjtbU9D5BHJnJb+uj94eqYB/o5/fgbgnysy07MLwNxQVRUSIfhLahdQH2hV0/eiQ4QTVEnkSN8Ji/Av826V2rCv/exHGBnNY5lYcdSm6A81Jp/O+jV2qexHmkWnbF+Swxb0UbUVrqxHppB3Vw0wGFHwqjrr4MzN6HjhI7UVvOMRMwaTU8jV8LHtvQRRAiHX5zwX13mucO0WKx9I224Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWdRM2FXSkZFZW84Z3ZoYmt0d2I0YUhSNFd1dmRERHltNi81WVU1ZWFtZGgw?=
 =?utf-8?B?dFBZaVlyNUZOQnFVeWdrbjhQVm1UUjRSRndhR1lETXBvU0JmUnA3MGxLL094?=
 =?utf-8?B?L3drQzJtZkNVNE92UXBCN2IzbE9vMm5SMTJiTnI5K1JkejFabEZaZGcvVWw5?=
 =?utf-8?B?emFTQnAyTHp1aHE4OENHMU1KdC80c3JwbXkwV0Z1bExqWkZIcm1LLzRyWkU5?=
 =?utf-8?B?aTRyc3ZLeXZkZEF5K3g4Z0JYY21acXFrZnQ4SkRvdXdnTWxiRUpNM2FEeEZp?=
 =?utf-8?B?M1dzR1VETTNrK0xLSU1zTVkvaHVpK1NncHRuMUd5WjlFTS94SzMwOTBLYU40?=
 =?utf-8?B?VVNmcGtuY2Z5cWZsQVcvdFg5STQ5SkREbWhQeVFzRkFqV3ZFM0FrVkJvdG1P?=
 =?utf-8?B?dVZXQ3pDN3dvTHJEL01OdWtScXlnek9LazJ1em43Qm1PNG9hVW5STEQzaUlQ?=
 =?utf-8?B?TVBDb0RuSFpkT05jUkNkWmxZVjFSc0p0SVlkb3B4bXdYcmk2ZjFBTmNzQitt?=
 =?utf-8?B?ZlpwZEQrVEpTZUE5WllRbU1mV0d5SjVZMXNTcm1hV2UxRkFjcWhOUU9wNGtv?=
 =?utf-8?B?OGJ3Z0k0c0huUExFNUJnOVFlMWZ3SjVjYXl3bGNEWitvb04xL2NNYkhsd0Ju?=
 =?utf-8?B?SFlKNnBCVWkvYVdaQnB0M1lNUHYzOUJhekxldkZDaVpOQXczOU1UVnluNmsw?=
 =?utf-8?B?V1VwY2tQcGc0YS96cDdSelEzTEZ5WDhocHhOc2FydVlqdWJQUDhZbGdxeG5W?=
 =?utf-8?B?UGc1Q0xEallkVEhtNGFTMzJiZWRtQVY3TFBiTE1BLytleXNwWVh2Mlk3WExK?=
 =?utf-8?B?NUx4c3hxdVhqcmRsUEdhV3I4YVczTzhhZmJQb3lkekhOSXhxUjdTTk1TbU1B?=
 =?utf-8?B?eHNoOWV5UEJEcHVxSXcvWExXWFhMTWJjRG9ZajdGWjRjL2hUMHdjYlRzQkJN?=
 =?utf-8?B?WXRVQWFxOUdTUlpQbVljWXlIenoreDNsdmxyZGFUbWZjUjdoa05nczZva05x?=
 =?utf-8?B?WFlmNEtheDRtcHBCV0gwRVFzNTBVU3IrRU5DdmJia09QeUI3aGVuU1crL1lG?=
 =?utf-8?B?NnFCTndPYUl3VG01V3plT3U3TGtGdG05WmE4b3JFSFVuV2xiL2NwUGZ1cXhB?=
 =?utf-8?B?M2U0WTVWY09JdThjUzRaTytTbTF3M3dNbHBhTFkvb3FCT3BDcnpnYzBCNjNx?=
 =?utf-8?B?azZydmR4bVhMOWh2aEhUaWNzL0NaV1RDM3JkZkp4SUpQczlaVnpUL1gxNHhl?=
 =?utf-8?B?b2Npc0dQRWk2QVlHWEJsbThyS0RvMWs3TlFSd2VsT1o0M0g1WVpOR3loREFP?=
 =?utf-8?B?TnJrZUdCN1dVN2IxTTl1ZjkzNUZGVjY4cytNbWZHS2s4SmRQeEtCb3ZhNjAv?=
 =?utf-8?B?YzlpOTZwWU55R1BRR2dBR2RWQnFEM1JteXpoM3ZCczNmbHJieDdjNCtFY2c4?=
 =?utf-8?B?OEpZZmFiQVczcDlQRjBhR2Ywek11NTkwTTFZcHBENVR6UzRrclg1MzJ4S3c1?=
 =?utf-8?B?NkcvWUR1R1p4YmJZazcvbEFrU0RqOWUydDJLaUUzU0ZlOEhSeTdLWmlVeWVS?=
 =?utf-8?B?c1V1b051Mk85RTAraFJHcUo1R2hqRXZwNHN5MWhCVkpteitWaHB5LzdLZ3pL?=
 =?utf-8?B?c1p0QnZFRFp1K1RlZWFXaW5RY0diYldxSUhIY1lRNnpMSWJQVlBOZDNKeW5B?=
 =?utf-8?B?N2hLeTBEcVFZcDZDQmFRYVV2Q0RJaHpZNVp0bHFvTkl6d0xOWnkzUFNQOXhj?=
 =?utf-8?B?TE9zVTVXZkw2cWEzQnd6K0hVbkFQSm16ZTBZOTBjL3ROY1BmTVVTd3Q5QndX?=
 =?utf-8?B?aGI0MUpSYzBqc2RNS2JxQWhmTk05NXVZU1hOaDc5YzJJWDFOMzNLRFBoampx?=
 =?utf-8?B?UGNYTkRiNGU0ZEt6cDlKRDV1ODRtVXpNMVUvTlU5alVQcXJQS3A5Qi9tTUNi?=
 =?utf-8?B?Nkx4YjZCUGtzVjNnSUxBc2tNS3BFYXZrUVdhNWdtWlVpc05qK2NNSURZRmh3?=
 =?utf-8?B?aURpM1haQzgyQlhCWk5pWkd5VUZYbk5wUUZ4NWRrYjRORU04YUZxc1JLRmxM?=
 =?utf-8?B?MXNqWU80UWZpd3BwU2VEbnB5dlllTnd0WmJqSm9xbFJzTEh2NXlDQXYwUVFs?=
 =?utf-8?B?Q0htenJSM3kveDZ4NVgwQk5uM01Jc2I0b1o4cUE3bW4rc0toN2VJTWVRN2Ru?=
 =?utf-8?B?VzFJUXZIMDVYQnJQdGxJWkRjWVVQenViTVBDYkNDSU9hbHdWNURKODdNMCsw?=
 =?utf-8?B?REdGbC9vVFNWKzNYR3RZNGxMNlY4VHBaQ1NKTldFTEtUSnoxRElzeFpuMzdz?=
 =?utf-8?B?elhUZ2w5cTczYXZrVU4vRXk0elJzRVdDaUVPekNkQnJmQ1NUbUNMQUpaMU12?=
 =?utf-8?Q?LgWUQemO4kEIVWNo=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bf8c657-9482-4d39-488a-08df59aa803a
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:21:34.1741
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4Q08cvOGlGCNUDXJhxPgIzvqAt9ctlPrNyZuC6bSGgTaZmUxembcLtPYjF9mCapxMTJpfBi7QScz/+ScJZbe/Kx5OM6d8n4dArlbQflz4X8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR06MB10051

Hi Greg, Jiri,

A gentle ping on this series of two serial core fixes:

  1/2 fixes a deadlock between port removal and a tcdrain() in
      flight: the removal waits for the port's references with the
      port mutex held, and the drain needs that mutex. It is there
      since 8ca59f7baee7 ("serial: fix ioctl hangup race"), which is
      in v7.3 and tagged for stable.
  2/2 fixes a read of the port after its last reference was dropped.

Both patches have Johan Hovold's Reviewed-by, and 1/2 his Tested-by;
there has been no other reply since v3 was posted on 2026-11-16.

The series still applies to tty-next as of today (9fad79584d4d).

Is anything else needed from my side?

Thanks,
Tapio
