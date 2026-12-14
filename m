Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230065;
	b=1cjQZmFKhwbp3ilti7iYLT2AWuW3423pWthuQ8TM5McNcUmKAsAkbcDOYCTKC3jZpWs+
	 WiQygGUoWu3y0h+AqIgj8y+IiXw0afRZ9QRoV6UqYAeo1Lkr9BQhxElW25z5XHbObma4J
	 v6qLIa3lJoQAQ1s2GfCcDO82ZbspYbOcoudgXYrmEFQIShyNdmdd0NZdpjOn0FYkc1Rbi
	 oz1B0TlKDwuSDLDwAEgDmLUu+KhX91333kpNew62ENRSgZdgmgX6Djpe5A2nUyt0CXQ7c
	 RvS7CXxvr4BCuSFNWr2tIqogCU9oXHNb9k5Fy2Tt6DrvL++Vdegvw5eM8N8v1vYjcrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230065;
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
	bh=SiFOXWq/kdxzULLgGylgRynAe9OvyP0o8sckLvMrv94=;
	b=R+BvfBWLKMYXjcfw/U5PPFkioXdL3fmWdFWFxF5py5goon4b30BcGe9g0Yqd7RIo4hQz
	 TLoqYb+rezFydzhK287C3KpQJppzbQq8WPyGPYwpOCEyCGqfYdOWNVmfJr1W/Q9zFDx27
	 g4gUMFIijonfcJGRQTIiRC7dljby/HxUguxRqTkgVwOjfn7maJxqNpiByc+r+//ay/dk0
	 prni6cfT/BvCBAaNT8dgI9FHkp8dEB/20u7rMbO7KQQNFIF1XzpNG+kQ00fjIyginfgEH
	 8KJE3dFf5f1hlqfFjU2/1wryAoao3FmwpbcgbH+FLyyjNNWBEmOIJVIp9tNHuuJyIlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=tGFc+Fim;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.121
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023121.outbound.protection.outlook.com [40.107.159.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFCC606A6AD;
	Mon, 14 Dec 2026 06:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFCC606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=tGFc+Fim
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MzHDkKzeRvrG3jVYfNB+yTi9mMqLl6PZnu1LFRphf3gn7WNRIjPZNrwtmTxE5ykG22Rzz+4yqrB8dnFyr5vR4Q5MGLcanHezCIiMNRgEw/dVIbazw2KpOati6BDHiM7eEEZbsCKshVb0nofPR/UOhhW+scMP1qXe02DdyoyTlYjFMzXQVU2XQVRbgHacLgA5+IPHPYpGz8qQy84VmsxToPbTboQCKj4fF80sq1a26zxQ6ZM1o2GpQcaBnlZUgp74j7azENrMykvVlxl719+kuyoG4furJYJnMPq2v9Qa8pqwrHG4sT/O2slO9s/Z70YnEZlh7cFINNcI7k5ML6J7RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SiFOXWq/kdxzULLgGylgRynAe9OvyP0o8sckLvMrv94=;
 b=hyyQYjMcgkVDJtqCQNsDUr4MkX5YGmhb0yq9lIHs3ZUydtyksRe7PPimeExCJBhzcPMMlcF4PXNlvb5/7H+fRalXAn7IOYZakQESMpE8ukILEMrBvcg+TtHauRR1KMs1O8gQodqnktW3DK9t1uquGJPWMBsAOv3HM3sXobPLBeEjftuSUWQD2s9sT/GAwwXRr8uqlsellR27H2583qdANYidwU/G436+G+Wju0txb8JbdU/9kEoIHOZCICVC07aXVukObIQ46OotKC/CQzyRnYI7/woX98hkDpg/KeXAdcNp9QN2+bAfiBwhP2FVDWAB510BP3fySRqgSAVFGIqRzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SiFOXWq/kdxzULLgGylgRynAe9OvyP0o8sckLvMrv94=;
 b=tGFc+FimNP9PTkWRav4gaScDlWrf3B1d443+4Rg7SygzejdRD+u3iColHcj/nMWZ84yGZFvEeL4DJSmVaZqU6tF4ZxwroBxaIP8woiiJQDM4cJtTLcxRCjHugp/GAVAWk0//sua08xWWYqLxQGzQ96Rd1l6pjNnXsXhwvkI+ykkJvGluXHHQ7Lo8Ff8/j31UvRzG0ZhCE6pwq1HT/F8BvGrqMzXRLRNkDv7bodW6rsngtmcApaQcGvP4r7dvFy/C6YGuIFvqJ4bmO9G+1Pw/TsB4zhNM0ywfRpMbGFq+/zeZN2D9l9cjYQKo+wU1lUJmgwA4rWfaMKy2XcYMbVa7iw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by VI0PR06MB9372.eurprd06.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 06:34:19 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:34:19 +0000
Message-ID: <1b948244-06be-43a9-af5a-aa53ec0f5c71@vaisala.com>
Date: Mon, 14 Dec 2026 08:34:17 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] serial: max310x: transmit path fixes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 Hugo Villeneuve <hugo@hugovil.com>, stable@vger.kernel.org
References: <20261117-max310x-tx-fixes-v2-0-b395126fd23d@vaisala.com>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <20261117-max310x-tx-fixes-v2-0-b395126fd23d@vaisala.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GVX0EPF0009E4C4.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::675) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|VI0PR06MB9372:EE_
X-MS-PublicTrafficType: Email
client-request-id: 445cceb2-1aeb-467c-997b-a00dc33a731e
request-id: 4fff46c6-d49d-4bf5-63f2-08df59ac4834
X-MS-Office365-Filtering-Correlation-Id: 4fff46c6-d49d-4bf5-63f2-08df59ac4834
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|11063799006|56012099006|18002099003|22082099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cVI4bTyYbI9aw299L1ijqijFeUx+ZBtory07xXMMWBQYHClXIxl9RgqcizkPUkOp9mdgm+xdiO2Yzpdg+RzvjRAaTpgdjyRjtXW8C6nbXeRrDe32LLXGTgQjq2HbgFZ3MS5yvu8ODMZ6pv2JbQfokUBUuGqtRujxwOxKr6FZ+cUVDlU734xL8a02XqQU3e4Ijm/vRiEMArLl7raZyR8CmqjKV3ZQNUtpGnn4rF33l8m8TqcipVi6ehdXfhJYb1CDlF4wXlReKnjW+6jCOArv83P8+UWYvkLA1LV/4aSQ/773UWwkU7yURB5aLbxaYCmgBU5TlnBRXHeS2uD6bUUHLc5yP14hJW14KjSV6W0IdsSQOncomCBEXMi8ouLbdRD07cNmNFFhyesYi8y7VW5uzljPeR33c2qEAeiKxFPwglNcW+9lwNiAfJQx4bhLOzYxhZCdbPg3dshhKQaf9+z4pDjJJ7Duo0yHfwoq3qhOJ8+dYFKE1TT9h2NVMFE4K/w23wcrtuStbG0Cg6AUajIenl+jl3FK23I7t8hNsxtoxg6ecb/Ct4nFLVuKkGPjCi0E4qpefh5Q3/OYtRbzFqO3zAkdqjkDxIPDhoqDFl6AY1RcrW43HTTLqwrQcIrLlYkeLN2aXtnv1EHHDI5c5UHM6svuBitC3YiUKm2rclWy4Ds=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MlR3M2RwcCtLbXlKOXd6OVlFVXZ6WGp3YWszR29tK25vNGdlWEdGME5NQ1Ry?=
 =?utf-8?B?YnBXM2pNMkRsTXRkWHdjcGk0VTV2TjJmNGxRRmdvcTZSc012R09XM2JmVmEw?=
 =?utf-8?B?cGFzMEkzMmVWRC9hL3JZRFkva2pXNDlIL0E1TktydUYveWVGeUxUT2dobEdL?=
 =?utf-8?B?VFR6SUlYRkdSY1l4M1JvakhZVFhRZkpaekYzNDNYUFFDTURvNjBpUUZTMjJu?=
 =?utf-8?B?VjJURTR4czh0clBzeFpXSU9sMUo2dmdWZDJZTERiaHNXMldFYUU1NDRnK2Z1?=
 =?utf-8?B?bXpPam8vVWZJeEt0UzU4NWpWVkI1MVU2RERKeG1iMWFhTjAzUjExTitxWERD?=
 =?utf-8?B?dHFqV0o2bE9zOEdlRkpZSVZWQXNmcGMwYjlTNmFXS01JK0haZGRvYnpZV01l?=
 =?utf-8?B?UkxFZi9xdzVOckdaVTlNWS9ZTDM1MExUaTd3WXFaNDZaYzdhUUMrYnpoSEM4?=
 =?utf-8?B?cmh0cHhjODhJZmVrZDF4alNnNnVhWE5HNUJ3eTJlZWJTMTZ1QmV3YllGS1d6?=
 =?utf-8?B?UE9vYWE3QTk3WkFRYjg1VnB2emhjV1p6WE1kVXhNT1krY0gvVzAxeTB2T1M3?=
 =?utf-8?B?cnl6d04rcWl5QzQ4WEtreU9QZTRPQXEvbHRJMlNTdjBVYjJWWW5SNzNYdHc5?=
 =?utf-8?B?cDdFRVdVcnBBVGJVSktvcjZTQURINGNoTENzRXRNRnhMMUcvY25KS2FHQ3h4?=
 =?utf-8?B?ZkdzbFpSQTFzQjhvK0xhT2lmZWMwNUtOaEp5SU1IR0FRdnN2ZmdGcXowN2g3?=
 =?utf-8?B?b2hlNEh4YnJjNUVLc2RTSUtQS0NnTENVY0tWK3F6ZkxqeElLVEI5cm52K09W?=
 =?utf-8?B?VU9ERmowZXdGb2htS0RIV3FxYU5XYXYxUXZqZ2NWQzJVZDJHaWVQUmxPRXhY?=
 =?utf-8?B?N2dmZWhmQlQ2UVdldHArYmdWd3RwRXNLdDV6RW50S1d3Zmp2dXpacTJVQlBN?=
 =?utf-8?B?bFBpVnRTZGxPc2ZzdWRoSzZwMFdKdS9iLzVYdlNPckNEcFBZL21ZY2JUVzJY?=
 =?utf-8?B?U05WN1UrM3IzN2lKMGJUOVZkRUdRS2dJMGZyUzd1Q0RyazhTT1MvaGVOZGhj?=
 =?utf-8?B?VTFzTTE1UFA0MTN2WEU0M0RORXNHOGZmZmx3K3RPL2l2dUtxSWpYeFR2Vzl0?=
 =?utf-8?B?TXRtUndMT1Y2UVprYzc1bG5XVTJiT01WOWxta0krSS9seTNPRW9JYVBvK1U0?=
 =?utf-8?B?VndlNWljQVFnQ2xHemJkcVdnTVVwOG8xMGUrSmNhM2FlZzQ1cHdzTm5paTkr?=
 =?utf-8?B?ckcwc2lyL0N0cU0vNVhHVDVqTTI4b0pJZXd6Mm1xQmdZYkZUY0t3QnM3c21T?=
 =?utf-8?B?R3JoTzFXNmFFN0N1VUxIRnNwZXowUURKV1YyTmhaVlltRFZqK2RHcTRpV0Nq?=
 =?utf-8?B?RC9TeXVRYmFXaDFJV0dzdElLMTFqZlJFV25Gck5CM005TDRJS0txSDVscmw5?=
 =?utf-8?B?czhrdlM0NDc5VUhRcEk5ci9jY2hJcWFRczBlK1JmN044MFhNRi8zNmJQZHN1?=
 =?utf-8?B?UlVJRlgyV1d1emp2NDQzbmpvMnNTQTlsQWVKMHR4eEhWcDQ2TTZxendibGF0?=
 =?utf-8?B?VDZZZ3U3Z1Z1L1ZYdlhxOXhWK0NxUWlZcDBsQTVMcnQ1ZlBxWm9iRU82UUE2?=
 =?utf-8?B?N2RtVFY0dDBpRGpDK09sWG1vb0VJcnNaL2ppZEE3Vk9uS1ZMK3RlZzhINERX?=
 =?utf-8?B?aEZYaFAyWlRpWlZGZjUyZmxJb1NFT2l3ZGlvUm5wSFhGTWZ2dVVNeDVjeGZh?=
 =?utf-8?B?WHo3c2NsM2xZVUQ0dmI1OE03RVRKRW1XMEwyZWZXMUk4bDI5andtQ25EQkY1?=
 =?utf-8?B?eC9iQldNUGtKZ1N1dml1NFJvejFMaDhwVkNFWnY0aVNsejMySFFhQldhcFVu?=
 =?utf-8?B?MjhyMGU0alh2TDYyVEs4SjRscW5KQmdVOVJlMGdwMm1NQzduMGVwcjJYRlNw?=
 =?utf-8?B?WFY5cGVPV0xkQmg1RTZKVG91c2x0a0k3U0o0OEVNUWJMTEYwcmdZa3JiVXE1?=
 =?utf-8?B?VEdyVHBqbytDazRQUHljMTVSMnk2UU5ZU0duZTVDbVNtMzBEVkl1RWNQVEtM?=
 =?utf-8?B?c3dsbVMxbG5vNjRDc29tWlVxaE0yUFpUeWg0K1NGK0ZBSS9COW1ONjZ2aTBa?=
 =?utf-8?B?QzRrNGlHbThucEpQOXlxWWxwOXhPOGs1WmNrdENiM0Y1MnU5aWY0cStkWnMy?=
 =?utf-8?B?Mkk1ejRveFlRVW4vWHh5bEtIL0F0YkgyOFFPZlZLVXNpMStaWVlmc2FER3Zz?=
 =?utf-8?B?R0ZITzhnYnFQWTVaWTFsamovV2RCRldHY0grZVJ5WW90akNqaUErL21qNUp1?=
 =?utf-8?B?bmRXS2dnMW5ONlJOdG94eVU5Qkl4SkpvRGc4QmM4bmdpbEFVMmtmYXJ6RXJL?=
 =?utf-8?Q?rcCCgWgaJr6nG1CI=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fff46c6-d49d-4bf5-63f2-08df59ac4834
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:34:19.1201
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8fgALYeumTwxhWJJkwmoV/R3xkiy4jUn8qj/OUj78wezndfuq+xvZoVrAkqoT5T6uhvO0QZ8MVpO0yabg1ms5y9zDgvbjjbS+cdCvMqqDgc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR06MB9372

Hi Greg, Jiri,

A gentle ping on this series of four max310x transmit path fixes:

  1/4 stops the transmit work from advancing the TX fifo past a
      flush, after which tcdrain() never returns. Cc stable.
  2/4 to 4/4 fix 33632215e1bb ("serial: max310x: drive RTS in
      software when hardware delays are too short"), which is new
      in v7.4: data could leave after RTS was released or before
      it was asserted, and a flush could leave RTS asserted.

There has been no review since v2 was posted on 2026-11-17.

The series still applies to tty-next as of today (9fad79584d4d). It
and the max310x teardown fixes v2 of 2026-12-12 touch the same file
and apply in either order.

Is anything else needed from my side?

Thanks,
Tapio
