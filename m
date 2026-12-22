Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797923488;
	b=MK+VKnNwFQMJQ+gFQI1U3xsgnhjZroloEC0Tce8u8+bgUJEJVgbdX50w6GGhu0LcjsKv
	 1AOBatdXH/ebgyJC01xdiBEoQ9fOe6bRXnPJPq52ZOV0meob9W+l4rfvVEZmaP4c8QmGJ
	 mGczj/Yl0T9lXo8aB1vghwWu65bb2m32yBZImEOiiZemm+TFSwFBJw3Z1yKpUJMnfL3mQ
	 7R8gWYikjhSRjUOSsjJTl8wN5AX+kvwXGGJuEriFJ42iq0TSgdpR0/rOce27kNS/GOLVc
	 WZ6McpZ4F0kY7yJfRggg29jNQD2uhWjazmWhtaQXd8Ljxpr+SAzR1T1NZ41sSgLQHyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923488;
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
	bh=1UZQZTK49xVaTOhv99pv88AsM9rFtOppkOvJEWcmVTw=;
	b=ptb9eABZ7XcaaGn+m27/DQpG/RWRkZu5B+dQWxLnDVHwsYZ/uyyQnoWAXfOGa6vOFNNY
	 M2YmYUVdSAVwGZ8gv3Jt9tmjcoz7wOKedU1Px2tphvhmLU882AkuNmYeazJg1Q07y8XSa
	 oMvW/K+LBNVSnJjsNh9qwUzVbpxdukeJeAqOl1x2ZjGFcehCAdqlSWN2KH9hSwwj2pkI5
	 8wIN8kJjAvCHJRR5IzXQsGvEJ5ABa88VHw5DVSf4s9MTSfrP1DRgKaHNtDQwP+L3oiIzi
	 9MO8P9Ht8rOvEMQhtvbekEyOwpOH9NiZMeUlqVjAVGQpkW1pABD/+d4f5VMvHBUxuTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=(null) smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b="P/m3pIBU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.104
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021104.outbound.protection.outlook.com [40.107.130.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B5D606A337;
	Tue, 22 Dec 2026 07:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B5D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=P/m3pIBU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nWfUSt2gy8S0rPCxteYPihr/6Zyj7C31x6OynANrHTXcqcFteUpqg5yJlulacOpxur1UNhIiyFlQd1l/AYM6Tx1vZnQEX6Y6pUFOruy7bVtZ29vaFNuAeYjRaes3Um1kAkagmxsF8NjOQYSXJdY+y5odCKNk0/Kps5n8N+T/ZiNW3WjXylBxF3DO5i2JuFeGB2wVC7J+FvTRrDcqdxEDBJl4y+WT3FKconzYA04d4nvcoR0crDTM78KimVOgtAOAigZbl7UbyPgetgj9M4d2QPugwVD1UHvvQU+0XIuwu3QvAFistA070BprnK+V7GFVI1n5ZJtij1X+VqUwl+46Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1UZQZTK49xVaTOhv99pv88AsM9rFtOppkOvJEWcmVTw=;
 b=k24/H5wZJrwBTYIhjz7SdHQTYUioRrOoOK020y730BLzL8s7uZHwriilXghLz3qQ/rlXeU7r6yoXMt/GQbnX4/RL528uJu3shOm9XmwjQHJ2OQe2MH62tmGiYkRJqjGU8voSuqUB+4oWZLDPfHSveLbm35cZg87a498MbaDckClFtnEjfDZIHlpC/xRmF244oyNRkM/YEzxqp48D5Jy5qOij4Aou3G2V5jgCqmBlyQ3cDXNkpPf7QZ77sRABfp+sIa6DXcEtzKJs/hTo+NgMvF9HbjxL1VJPePhEQ/TLtZ3yMD/oJGP4QISPMK8GOHxQr5zy7JqlugmEe8zztPdK6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1UZQZTK49xVaTOhv99pv88AsM9rFtOppkOvJEWcmVTw=;
 b=P/m3pIBUAudbpCT+6YFtKwo/6BF+Cyo8GCD1YnpXSzD67MYibt0+Jrn+Hmz4IfsM4UD4qYJX5YWnA6E9HhPpWiHZg8uetNcPQeEE4tn4JDtSnIR5BS3Y5nIJ+L1hz1/ejSLviPAgW7yd/6vH2H1gumRPgRStTtOVpsqIXnXmxYJ1xck/hcj24zx8OUd4LuR0wRafZEVEnMYf1PjnITdFNyH9SaxK2NsRpLfddbHm6jq3Do71KZ6Egw0v8Ubqr1KXmbBKKa0zG5gFzUJOuxAjEvQVMHd6wWaiWWUix39+5NbHy6b/PEC99R1j17NjzEOuwnfdqdbAtFU9/GvfncncPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by PA4PR06MB7294.eurprd06.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 07:11:20 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:11:20 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Subject: [PATCH v5 0/2] serial: max310x: transmit path fixes
Date: Tue, 22 Dec 2026 07:11:11 +0000
Message-Id: <20261222-max310x-tx-fixes-v5-0-30a909335c9c@vaisala.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAI8iKmsC/23PwQ6CMAwG4FchOzuzdmyAJ9/DeBhs6BIFw8iCI
 by7hcSIgePfpl/bkQXXeRfYKRlZ56IPvm0oqEPCqrtpbo57S5mhQA0AyJ9mkCAG3g+89oML3JV
 G5kJCoYxjNPbq3NKgqcuV8t2Hvu3ey4YIc/WL6S0WgQuuoRJQQy4KgHM0PpiHOVbtk81cxDWR7
 RBIRCkLBahri9JuCfkjcPcKSYRJayuyUtF31ZZI18TeFSkRqkSb6iITKtf/xDRNH8b0aUp7AQA
 A
X-Change-ID: 20261112-max310x-tx-fixes-eba3803195ae
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797923479; l=7357;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=H1mIsUnm4uKmsXIb0rMNbGrOokvtMPKVs6VQ3aBPy2E=;
 b=Xcz5DkJU5gntMUdPZY4s2D+qtyRdbGrn7YnT6Q6xxh4CgaaeayVUuBiMArrCBDvr6BhgcY2wp
 jcCRdbNKSw8C7UtxuHIYDUYfvriDjL1uIaWYPp6RokHogXFDcNr0Jrr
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|PA4PR06MB7294:EE_
X-MS-PublicTrafficType: Email
client-request-id: afb6fc90-9efc-432a-916f-a07a1afe4952
request-id: c1a4691b-f0c8-483d-87e0-08df5ffac742
X-MS-Office365-Filtering-Correlation-Id: c1a4691b-f0c8-483d-87e0-08df5ffac742
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|52116014|1800799024|10067099003|3023799007|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|261026121527099003|261026140227099003|261102123227099003|56012099006|5023799004|38350700014|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	f0wnDrftP+jT1B+scE6RO9dY97QG81pOKKT2k1Q3oanqBuX9g3qWLJUhrEJV/TEVexOSBxOKWBV2hEAgsOrHF9Uq6UyAHhveljtP/aRJYy85NFiyUN77BTGzx8VpolOuPvfXS3WPhvUayqGjnxinVrXuGlqMd0GpTGNgRZNArJG/kU36X+v7zQteGXCClwz670jqWO65YX5P9NZZk2xdpfFdruploZRShR/BtuW2ePIRft1OyJb9sHln6c9B6gbK5THmGL5lfFJS5yMtYrlpQQ7pBnnu3ETKKxvcOyctchp39gblE0ndVtftijtN5SP8jwj2Scn/c6QIYHuDoLJbipYTgjhkXg6eMM43tziQx/Z7W2XV3pI96fzkH2gBn97R+CahdEJNeICnFt1M4i0aKzagMXEFXmNIay+zLHzfPbg+sD80lOZEKyrDU8KTYIzzbZczUgJo8Z4X0KRhZA47bCa0Serq0k+PVBr8lr5AGwirvwd/h3df3dpB8LL8g9Kybx0o6VHAH3EQLhTIQEnjCfbVe9bsmxK8pwdYZugCEVAtzkNWuTomMcteVgtbqdaumoeCsSDYBa1zGPVZm5i5PiMQNA/7eaz+9uIGzQxzHB1DltEA49OYCabjgqdLzVyLhyoHrHrtk7AuLp/51giAJf7Th/gdiTa5nyaeu17cG5M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(52116014)(1800799024)(10067099003)(3023799007)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006)(5023799004)(38350700014)(11063799006)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SldWMEhaRjVKZ2hxU1Mvd0hGU1lMeE5FTGtyVUgwRU5XeUVHRys2YkhadW9J?=
 =?utf-8?B?Mm10ZFdFU2RQQlJtV0JIMFJtcHNsZldOQTdBanRpT2tOdXFJWVhwODdDemJY?=
 =?utf-8?B?dDFLTjFRK2YxTGlsenQySGdKUm53cVpyb0ZFU09oWG9uekxyMHlZU0VXTlhm?=
 =?utf-8?B?S2V2c2VFM1pRUFBlazQ0M3FEZ1BzQUt6dzZVK2xoMEw5RFZJUldMK0Zhck1V?=
 =?utf-8?B?RjliT1NUSjNrSEdtMG0xaWN1dFlxdlF3VWhKaHU2TWVXODV5R09NR2diemdB?=
 =?utf-8?B?YnZYcUdpcmFVNnRHenJUY1lFaERRMmtRMExpNThoTGRkNHQvRURKMmhrMnpP?=
 =?utf-8?B?WklYVlZqTGZVRmJ0VFRPZHhzbkVUTTJIV0NsNFE0Wks3MTIvRlpyYUZTWW1D?=
 =?utf-8?B?UWZPQXVBYTRHYUlJRGhaeTNTWS9vOUk0c2JVc0t6ZXJIOWFqemlVTU54aGx3?=
 =?utf-8?B?K0pjcldyenhuSEtyRGpUZHNrZDFVLzhCQ3g5VEJmZm1sWXVKWWZMVFdwL0hK?=
 =?utf-8?B?T3JNdlFYanFRUDF3b21CUUVyTDhXQkdQTmFzSnJqcDFVUUlVZXVGNXhTeUJt?=
 =?utf-8?B?REUwa1I4SUt0cndHaGR5bmlaWmI2R1YxN0hRME9NclNWMXZBRkR2NitMeHJJ?=
 =?utf-8?B?eFNidUM4QkEzMVZKdWxoUDZ2NGs4aXR0R2RLajlaREEwY1hNSUR6S1p6VlZK?=
 =?utf-8?B?N3pEUkpkZllVV2l4UjNzZUdVTEFQR3NaaWp1WkZLMEpSMktWMCs4djZCdUw4?=
 =?utf-8?B?cThDSFZYUHAzUU45ZThpcG9icGpBWUM5TjlUYmNZSm9zT3JGWGtLOEhYZkN0?=
 =?utf-8?B?em1jMTl1eXcxTm5YbzhQUjFmTDRpSjQwUW5MN2RSUXY3L21LL0ZRT0VpTjRl?=
 =?utf-8?B?Z2N1N0RBUUhpTEVTOW11VzRpYVlxaGxucGpDZTJtUGJ6TUVjaGF1V0JkK29W?=
 =?utf-8?B?UXQ3M3FPS2NrUWlmbVpJOHRXQytzSmVNeVBBaXBLazBvejhpVTNqVFh2c0V3?=
 =?utf-8?B?WTB5SG1sSEJpL3ZLL3ZwZlQzWk1pK0hZQkkxaTRoS2dhUXlqbk5hS2xLTVRW?=
 =?utf-8?B?c3VuMW1pNE9Dek5samV1UWdSa2J4TGxWVk1tWXp3RVk5eVRsb2JNWFNlclRt?=
 =?utf-8?B?Y3pKMXRGcDJIOVBybFh4WHRaU3NkZVQ0WklQaDd2cFFCN3J2dE1meUFNRldC?=
 =?utf-8?B?NTVJWVB3MFpyZnBuYUhaVkxvUkcvdUY4TVFtQVRndUdyYVc4VVA1Z3VmL1JE?=
 =?utf-8?B?bkRzb3dsUGIwL3FWZjl5RWZ0K0p1N2Q0dHlmREIxdHhGVmRnWngrZFRMSDhr?=
 =?utf-8?B?TUR4cmxmdmVTYjJFVFcwc1Z1blUwSDkzQjVUcGFud0dtWTd0aXh3RmtGdlp1?=
 =?utf-8?B?ZTBuRVFZOWdXV09XOXorNGVtWFREWFJoZmlIaGZlSGVqbFJ5NDVaRGZtQkND?=
 =?utf-8?B?T3o2bzRFZTlFQ2hMQkt3OHhMYTE3bE5vdUM4My9WQjZFcVpxY05MNWRKRVV6?=
 =?utf-8?B?RTc4SVBlNmdJR05VWnFndDdZT0VtZVFuQjFkekJUaVlSTVY5TWRiOHluazVx?=
 =?utf-8?B?em1yeTBzaWZlSFc4bDZyeHRFTHZVZzk3WndRQkZ4L2R1TGZEWXN1cG9OZVF1?=
 =?utf-8?B?S0hOTCtveFFxb3ZGaXZUR0FiVnkrWXA2UTlTV0ZRRHplZDhMQTZHbG1YMFFv?=
 =?utf-8?B?NHJPTldEZVZkUnBxR2RZME40S3Q1SjgvUVJkSjZ6eGx2V1ZwK1V1VnNVL0ZO?=
 =?utf-8?B?TGNkYUtZTkx2Wi83dENhNXFuOWpaUC83bm0zei9hQnhHUVR6L0tUdVlUMDdH?=
 =?utf-8?B?dEFDZ004VHlFRkR3R0Q5N1p2QUdzbGQ5UHBiSkpaa1JjVGd3bUNlQVRFNmJ4?=
 =?utf-8?B?clV3N09lVzUyMmVFdWpRREIxZU9GNjdZNDF6a3N0SXlVbUl6YVdBSHVxTC9I?=
 =?utf-8?B?NWMrLzExQkw5NlFkVFF4UWxQMzZqK0VMNHpUQjJWR2FibGd3WGJHVzZlNVhT?=
 =?utf-8?B?ZzNSb3BBTTBFUmdpMnUyL0NYeHNic0NrZG1pRVpDQlp0b3FDclh0bFlZdUNh?=
 =?utf-8?B?ZURFTUVkRHQzMDV5U3U4NlFYdUtrZVM4dnVmSktBd284M2UzUUx4aWtKcGRT?=
 =?utf-8?B?MUdzczZvUTZFZllpWFBUS2ZXSGNqTTlKM1ZXL0JZam0vY3N3MksxeXdTNjdJ?=
 =?utf-8?B?TU05ZmZLU1VrQStNZDNheG5QbGFySWxBbHlQMGVIckFpV1Y1RGR4bnlobEM2?=
 =?utf-8?B?QngxbUFOa1lDdmtEK0pha1pwamFuNXFWekZCcTMvUlQ2RU0zUmlFdEkwbkpV?=
 =?utf-8?B?a01RYUZhajNKeGdOeko5bzRoU2VhbzhnY3FoeW9OZnpLSGx3eG1zeHRSV2Ix?=
 =?utf-8?Q?WdMN6k0pZnDX/T0E=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1a4691b-f0c8-483d-87e0-08df5ffac742
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:11:20.0422
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U2C3ZzDxn/dnsOY+SLC3RCou4rwH8bCRLAo83DIN+lhos161zmjMAIGS2oIS61qtrJ1n16SKQtJgTx61q1Ykd9Bs1uouFWX+7m83QIHV7B8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR06MB7294

The two patches of v4 that are not applied, with the sashiko review
of v4 handled. Patches 1, 2 and 4 of v4 are in tty-next, and this
series applies on top of them. Patch 1 here was patch 3 and is
unchanged in code; patch 2 was patch 5.

Both fix commit 33632215e1bb ("serial: max310x: drive RTS in software
when hardware delays are too short"), which is in v7.4-rc1 and was
backported to 7.3.y and 6.18.y:

- patch 1: a late TX-empty interrupt no longer pushes data or an
  XON/XOFF character out before RTS is up;
- patch 2: data that is only queued when a reconfigure moves the port
  to software RTS waits for the before-send delay.

By the code the two patches together also remove the RTS pulse that a
reconfigure with stopped output caused; that was not measured.

The fault fixed by patch 1 loses data silently on an RS-485 line.

The sashiko review of v4 had four points, two on each patch:

- the chip FIFO level that decides a restart is read without the port
  lock, so a running transmission could be put back into its wait
  before send: fixed in patch 2. The restart no longer touches a send
  state under software RTS;
- a takeover could be run out while a TIOCSRS485 was pending: fixed
  in patch 2;
- an RTS work queued before a change to hardware RTS can start the
  delay timer and write the RTS bit afterwards: not changed. The
  timer then runs the state out by itself. The RTS bit does not reach
  the pin while the chip times RTS: measured on a MAX14830 at rest,
  the RTS pin had the same level with the bit set and cleared, for
  both polarities;
- the transmit work checks for the send phase once: not changed, see
  below.

Both carry Cc stable. On 7.3.y they apply as they are, after patches
1, 2 and 4 of v4. On 6.18.y patch 1 applies with reduced context
after patch 2 of v4, and patch 2 on top of it; patches 1 and 4 of v4
need adapted versions there.

Tested on a MAX14830 behind a single-core i.MX6SX, on v7.4-rc3, with
all five patches of the series. New for v5, in 40 minutes:

- TIOCSRS485 rewritten continuously while blocks are written, ten
  minutes, 6758 block pairs and 209000 reconfigures: no block was
  cut, and no running transmission was put back into its wait;
- 7636 baud rate changes under traffic, on software RTS and between
  the two RTS paths: no stall, every byte sent;
- 3835 rounds of settings changed there and back around a write, with
  and without a flush, and 1184 breaks: the port came back to rest
  every time.

The number of rounds in the same time is the same as with v4. The
change for a pending TIOCSRS485 was not provoked.

The same tests were repeated with these two patches on tty-next
(c8b3ebc879ac), with the same results and the same number of rounds.

The tests listed in the cover letters of v2 to v4 were run with v4
and not repeated in full.

The two patches were also checked on the wire, on tty-next: two
MAX14830 ports on one RS-485 pair, a logic analyser on the pair,
1200 to 115200 baud, with the delays timed by the chip and by the
driver. Every byte arrived in both directions, also in blocks of 1000
and 4096 bytes, no delay was shorter than asked, and with the driver
timing RTS the pair stayed driven for the whole block. These wire
tests pass without the two patches as well: they show no regression,
not the faults.

Known and not changed here; it is in the driver without this series:
by the code, a TIOCSRS485 or a termios change applied at the very end
of an envelope can arm the after-send hold while a new write is being
pushed, and RTS then drops under that write. The tests did not
provoke it.

Also not changed (sashiko on v3 and v4): the transmit work checks for
the send phase once, before it copies data. A reconfigure waits for a
work that is running before it looks at the transmitter, and with
patch 2 it no longer takes a software envelope out of its send phase.
What is left is a work that passes the check just before the
after-send hold is armed. A write that arrives then reopens the
envelope without releasing RTS, so by the code its data goes out with
RTS asserted.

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
Changes in v5:
- Patches 1, 2 and 4 of v4 are applied and left out; patch 3 is now
  patch 1 and patch 5 is now patch 2
- Patch 2: a send state under software RTS is not put back into the
  wait before send after a reconfigure (sashiko on v4)
- Patch 2: a taken-over envelope is not run out while a TIOCSRS485 is
  pending (sashiko on v4)
- Patch 2: commit message and the comment above max310x_adopt_hw_tx()
  shortened, no change in what they say
- Patch 1: one sentence added to the commit message, no code change
- Link to v4: https://lore.kernel.org/r/20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com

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
Tapio Reijonen (2):
      serial: max310x: hold TX data until the software RTS send phase
      serial: max310x: do not mark queued data as sending during a reconfigure

 drivers/tty/serial/max310x.c | 135 +++++++++++++++++++++++++++++++++----------
 1 file changed, 105 insertions(+), 30 deletions(-)
---
base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
change-id: 20261112-max310x-tx-fixes-eba3803195ae

Best regards,
-- 
Tapio Reijonen <tapio.reijonen@vaisala.com>

