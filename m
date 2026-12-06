Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547058;
	b=jpF3wuELgA4wBkGp7I4+57YRuz29fHSzte3T2OKM85BPaLXtf+Y+Bcz9f9RrzcX+Vdp1
	 bihqVXnRJo6sGyHRROzJaUBr+/hk0j1ReQn1gCTRL1KhyMmhZbJ8JVyktDtKagcciu3qa
	 k79wGAfTLgp5G9jjsKNsMV4xDFxZ1Na2S/iK+8X1JjFX1+W+DW0L3p1H2VtH05ItFa6Gj
	 S9LcrOV5Jugf2YO6qbHBOa/FVuTzkpTMTZHI1t6mSggDeY5JuBaSvlASdBLhxGQpP2dhT
	 lL8mIM+Ukc2Zbo6M0jKmRdbt/AmIA257bejSWcfkvTUsVK7qxk38YgSW3CcnsIXmLzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547058;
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
	bh=DF+kec1b3UwADrZqzFt+9LW+3EiuvDJ7ZEU7kF4oXrA=;
	b=GwzxG0g94HlJk52SIOG3MbRC3bUEPo0ovV4nTnP4wtG9w4/YPmaoGufkSkV+pzOC1z0T
	 fiCQIWRvYBMKAIXjV/N1lvgCi6OkVqvIgRzRA8H7ScenmCiqC4pf1xmOZPMCog2/dgAAS
	 xl1RVZQph8h82IMeuFZsPpjgm4I60nouQ2M088Y2JWYZaQp+y8/pmKAuJWnDsIsLa2Wyt
	 QPXIWfftDKP2MDevXweG22K3YDg/jML2XDVWIoaNIvaC2Y7U+HOL5JM1durIWNyuWgoVl
	 clqQR1a8Cc6YNJBcGnClYkI9FHrQ1gGx818wOzWJN8S9D2LHdLFoeDmXf5M/zjrmIMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=dh+WHljI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.130
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020130.outbound.protection.outlook.com [52.101.84.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5896606A33E;
	Sun,  6 Dec 2026 08:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5896606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=dh+WHljI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VX6eyoSaBs0ZXeEMUJurdv7J1kmaaaPIZ3L6RRTjV7zC+fohHW6Kluakq3PMe92nQGaY9jPl91N+FQvQo8q6vGaSo4hMr54CmIl+XtJmQUFzAqBR6APTo5Mtstb9BKjOZin6/5vPzE0uAoGbgIiNgR5t5WI1pxuQbB7KNgbPu/WNwcoavLECpEsAtmZFO9UpzBkBqNfTIVGxjEZZjyUn7tb/graxe/RH5QnZCzvyfC2eXEUG0aDFF5VtkzgJqmgHkEsmPnhlFB2plHF/U9Eszy8hRoZ1qKCZNjUvGOhtesDa3Kh3d0mz9zIcVy5/HP+Vk9wcvgBVHqfzT3iqjhyjIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DF+kec1b3UwADrZqzFt+9LW+3EiuvDJ7ZEU7kF4oXrA=;
 b=h1P96UHX6C74L8k8R1UZfa+6wjwerM2WRxOMK1EdQDffaboAzU4iBmrLc8wjjGMZAuPpoIRl9W5HdaN+ygL+nddo0EZ8zVXR6NpfS/Ok5q7J9J27wSjs4eKpxJB0CSNOqE3OV5j3t9g69vAbmUjAp6pMRvUT0lx1yKMU8MZsZxjCqmlJy88Mji+bDVI0BBejbZYDCZVgSz6aV+VdPbb7hXwlYR6GBs0K6ZZMUdGI8yMo3cL7Nek8O3PVGQbX9JRRZfA9NgTnzXvly3vhOCBdnU9DGTCBaHXBkXM4m9NKD9zk+w8H+8isjR9w4JV3u7RrjNVNqfc7Yw/GQYfmM/7e0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DF+kec1b3UwADrZqzFt+9LW+3EiuvDJ7ZEU7kF4oXrA=;
 b=dh+WHljIWQ9RyZn2JJcuMgdediqg5sFHZN5vGjanuAcwIdzT7xD4vjfm5iCSXpqdYPjpcfNSVryTdQnQ6s3O8A/iDS6yUkkUL6OG3apzN3VldRD6heU7stGCUhz7a8n+ulhFGPod4KU4zFmSYccL7Qa2r15XZnn+QLDNvS3QgIv8vEZa3wfwSs+3y0/9W9+4+fEOMBoGWJV/QnehwlaTMXn/FqcHabYtgJiAJmpxQBHYE/9oX/YgSxeOkHLuXKOMP/3OyQTZ7GWzuxIrp5m6ZyigAIWTbjkoK4bJ8xT67mOLvTlGs1Fc8YFFI1qRVr7CuMD3AU/aCtZ+fPQCuOFlgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by VI0PR06MB9771.eurprd06.prod.outlook.com with HTTP
 via P2P; Sun, 6 Dec 2026 08:50:48 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%5]) with mapi id 15.21.0662.004; Sun, 6 Dec 2026
 08:50:48 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Sun, 06 Dec 2026 08:50:36 +0000
Subject: [PATCH RESEND v2 1/3] serial: core: Forget the RS485 GPIO
 descriptors when a port is removed
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-serial-rs485-mode-gpio-v2-1-b9ea0dc2af3a@vaisala.com>
References: <20261206-serial-rs485-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com>
In-Reply-To: <20261206-serial-rs485-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
 Christoph Niedermaier <cniedermaier@dh-electronics.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796547046; l=3847;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=m65HZntko/Jblu/aGm35WDF7WZnC1nDspD1nI4o0o4M=;
 b=JyuFGfK6On3JUgrOct8I7JOWVTPB8KPo+knkJldPslb+/s6HfX13ocEFZlfXaxOXss3EzpSAA
 0bxpGsKWbhgAo7u2Way64wrv2jhdj2XmEKh/2gp93AVyieJkUoPSGPd
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GV3PEPF0001DBAD.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6ed) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|VI0PR06MB9771:EE_
X-MS-PublicTrafficType: Email
client-request-id: c7c584cf-cd87-4cc5-a5ff-43046fc7784f
request-id: b165df90-5257-4a12-2e4a-08df537605ef
X-MS-Office365-Filtering-Correlation-Id: b165df90-5257-4a12-2e4a-08df537605ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|52116014|7416014|23010399003|38350700014|10067099003|56012099006|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261009221227099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	cWrgu9DWvZymuP16iEvBwb6ATa4rrPibtAwrGkdGn+7DLBZOccqFVungXi6jP2nRdSU6rtuq7RMGoSSrfNro2fB5nPq1LFuvD1wSnWhehP+r9XJIB3u+fym4N9cBfo5fEVw2syjfhSuGfwkopKlWhBJiZKf+W28FgLON4Cd4uv8PmN64HZ92PC4GnAX+bGt5AcbZxBCCgm2Wln39WnVekPSikKnqnU26ROBqTwvTtCBHwMduzdzXpUdt1qEVNkB3Ya4WUNGlsm4GSy5JmrqWC0T+OPwRP0tXb2Kk3+44QlOUXIIFJ7WGIT4DMyOgLtyCgI3N/aW/CfXqotdOxmWdxLHrqGYZtR1sU1yWLC38omvOjAvZsiQC30KsEc+1QjlovnwgZH4ZnUrODy0VTjH5vrVks0HO7z89JWdsEaWF3rOitZXiL7xS5SP8mYhqBOFJApUj/A4acw4dtUmQGoiS56BhQWV1jHFW9IUp13u7TckE657Rjd2D/093pAqYjGdph+fDdVXAC3Boh1T8oHCQ/8KRas8GKMpWVrz8/lkKuTgEGGCOqg8ftGwuWz5l4ZVT1CWG/Oc9jBOld9z+qmoWzcC9d0RAvszzxgBWb0plTsx1lLXIp8ddSL6q+eYkm5vNPnlLPkSyTgtGftP7Cfa8j/gZEU7nqiAh/IOjvLD2AdVMMSthOd7k+SblO4+Y/QKLMi55ow6u0y2t7p5l0hG73l3qozNIURPv3ZsuZUZCp2M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(52116014)(7416014)(23010399003)(38350700014)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009221227099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L2d5bGM3NlNGVFZldGV5YVF5UWI1WHVLR2kyWVJVaUhJbVg1L2daV1owZ1Qx?=
 =?utf-8?B?SG9rejdnQkZ5K2F3TGVUVHdiTzB5NnEyVVR0SnFSY3RCMEZHZ2dMZnBCaExm?=
 =?utf-8?B?bk8vQ1ZJUWVsS3RBS2F2M00wN0dKc0pVNlFzWGlXZUd1dUx5dWRhWTc2cHYr?=
 =?utf-8?B?RGMvUzJmQWVaalFTenVleWdYNEhnTWh0UkNKYmpwVFgxRUM4VzQ4YlRJeGFr?=
 =?utf-8?B?QllkeldUMzJVQkJxdkdXL0UxcS9Vbjl0eHROMTVrUUthZ05rQmhhUVMzL0x6?=
 =?utf-8?B?RmlVTGh5WmNKUy9WNnh5M3RGVFlRK0ZmMmR5UktkemRjRWRmRjZ4bldLT3Rq?=
 =?utf-8?B?dUxzdmlCZXdoWlZWVmhsN0JoUDBYd2J2bFg5YXJCN01JbEJGZm9sNUFxQWlV?=
 =?utf-8?B?K2tkN3JoaEIxNVdEOUxiaTU5dzlqWFlhSitPTzNkQXBTZTBhTWxTQW1wZzdI?=
 =?utf-8?B?RnhSdFFkelRhK1pDbnlLd2lUS0pVWU5TNGdqZTNLVC9nRnlaWjVGamlHa1lN?=
 =?utf-8?B?R3Q5TkxSUXhLQ0F4UnRvUkFzMTFwRnhZM2R4Sll1Y1ptYmR0U25BZmFlMk84?=
 =?utf-8?B?blczdkZaY25DRHdJNDJBdXEyMjUxMHpEQzdxR3p1a2F1QTBPKzhaeGxlUHoy?=
 =?utf-8?B?Ny9HVyt6ZWNISnA1NzdVMzVNL0FJelFBVDA0VHdiNlFocnl5OWUraitmM2F6?=
 =?utf-8?B?TFNadmhGN0hqdy82bFZzVndSSXNyYmZTQzc5UkxYa0lmTWdvREdpZjRYRzFP?=
 =?utf-8?B?M3B4OVFMQ2YwUG4xdVFQdWJPSHZacnFmQnNXVG5UQTJML3VLNWVKUXdYL2F3?=
 =?utf-8?B?cm1sOWtJVUFJZW5LaGszeG5zWi8vSHNpVmZsQW9WYVVxQXNtMFNVUXFYM29r?=
 =?utf-8?B?SUt4TGVqdStJWXZHMEZreldBdkwveVQzYVdxQStkaW9VZE1ZWmZHVHRKbkUx?=
 =?utf-8?B?SGU1bkhGYnZrRGlhMHhMK1ZaL0Y0NittZ3JHRS8rOThzcys4cGR2dFEyZERD?=
 =?utf-8?B?NVRMUjVGSmVseFVSNG1UeUhoVC9GcVlGUko2dURtTHFycFlYL01TVkxrM3lp?=
 =?utf-8?B?NEVMM2dHSHNYa2NZV3N4YlhTUG5tQzFDdVBBc0RZTDk3ZUJXdU40OEpBUjJt?=
 =?utf-8?B?NHMxcUpHTG5EbU02eTVSQ1JvclozS2hXUjZxWWxyek5tOFZ6TFc1eXlaa0lt?=
 =?utf-8?B?UE1DaytxbE1iSW9WeXNJZkJ0bWlFVVg1VlpDaTBFUzRNTHE4Q204Qk9Ed3o5?=
 =?utf-8?B?bUpRTDZWT0k5WVBiRmdVdjhEYlN1Q1Axb1BxaStPd3N6VzlVQ0dwSjVQQ3dJ?=
 =?utf-8?B?NWs1WVh5b0JQZTZHc0RZSG9kUzl1NjJuOXB1TzNQN0dtU3dUNjdEeDdVUDR3?=
 =?utf-8?B?WitRQjdqMTFHWHVFSWN2M2FoYVZXQXJ1MXNPYXRuRGhGTjZIVEg5Zk5iWE1r?=
 =?utf-8?B?eG1UdHdVVGU5NVNzOHQ5MVFQNUFlMDc5ZEZnMHBxN2xEemlDbWYzL2VHU1Bm?=
 =?utf-8?B?TThBYVcwR3RDaTROWmh2bWhONjV3U3h5Q0RkL0JXaFo4SGN0cmc2MFpHeTFl?=
 =?utf-8?B?ODJBZTJDdmFuM3M2VkZQQnVZakdSaEFzY1dDbVNPT2d5YkwzRUptRE5aRUgz?=
 =?utf-8?B?VTVEc0tBdmUwMk95Q2liZWI0QUsyV0hJS0ZUQmJkU0RaQW1RTHBSM2ltcWFo?=
 =?utf-8?B?UEJsRnNndXppajZqbjM5dXlGL1hsRHl2dkZDbFNtd0ZGbU0xMnFRR1RQaGhQ?=
 =?utf-8?B?TmVvN1prWDV4ME9Vd1RXZWw2ZzN0UGxWc2p2MC9zTE84cGpYZTdiQlJ6Rlli?=
 =?utf-8?B?LzhEWnRmRDFEMFRpaEo1dEdZRVZLM1pLMkhYUW52RkRaOGJJQ2JpQzBtL2F6?=
 =?utf-8?B?ei9haTNFMjdEY0FvOWpJWGlBcnhjSmlEbVArbDFtdkFpdXlJR2szeFY4bmNI?=
 =?utf-8?B?b1RLY0NJWEtKQzMrY0FjVGl3MnFnc0lkekIwMUh1UU16WUJoWGlrelZTeXJE?=
 =?utf-8?B?QUs4b25TckxGUXhRYWNNWGo5VjB1TExQUGVCdnNMUmF0Q3JOSzk2UXl1eUlp?=
 =?utf-8?B?Z2VaYzhGem9HN0FlODg3aVNDMzI4cmx4elhOSnUrWU9peDBsM0JiUnk2WS9v?=
 =?utf-8?B?WkRDVStqT2pha2tKWW0waDk4SUVBYStWUVFncmd0c2FUVWpEVGJaTHI3c1g5?=
 =?utf-8?B?WHJVRVpWRE92WHlsdm9tNUhXYlYxTm9BNE9uZ3V4VU96T3QvdGN2S1hOd08w?=
 =?utf-8?B?cHRRWDRqdWVNQXlmQm1Wd3hETXlqSm5wd2RUMGNwWkYwWDRBanRwTFo0TUhy?=
 =?utf-8?B?L3I3WTB4S3ZMcTMrZ0x2M3dRSEY5ZURMZGY2TVlNekoyQmgySjdUQTZsTXl5?=
 =?utf-8?Q?d2hP7jTA8aWAWDJs=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b165df90-5257-4a12-2e4a-08df537605ef
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:50:48.1202
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pvvQcC0nGUPA2z9wNytnkmpyZdrvGsNuIP92p4TMCUJ/5mNDhAiCD8LqFoxBC4PKBSSdH9fawNZ6g6h5nWNfAd7sad2thYH4tMY5m4xmvcQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR06MB9771

The RS485 termination and RX-during-TX GPIO descriptors are acquired
with devm on behalf of the port's device in uart_get_rs485_mode() and
stored in struct uart_port, but nothing ever clears them. A uart_port
can outlive the device it was registered with: the 8250 core keeps its
ports in a static array, re-adds an unregistered entry as a placeholder
and hands it to the next device that claims the slot. If that device
has no RS485 support or no firmware node, uart_get_rs485_mode() returns
before acquiring anything and the stale descriptors stay in place,
pointing at lines that devres has already released. Enabling RS485 on
such a port then drives GPIO lines the port no longer owns. The same
happens when uart_get_rs485_mode() itself fails after the first
descriptor was acquired.

Forget the descriptors when a port is removed, on entry to
uart_get_rs485_mode() and on its error paths, so a port only ever
carries descriptors acquired for its current device.

Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/serial_core.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index c0deec0e6af41db10de15ccca4169c603d9cebf6..9516f50a72139c73d70826f4bb0627aed2d3d310 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -1415,6 +1415,17 @@ static void uart_sanitize_serial_rs485(struct uart_port *port, struct serial_rs4
 	memset(rs485->padding1, 0, sizeof(rs485->padding1));
 }
 
+/*
+ * Drop the port's references to the RS485 GPIOs. Do not touch the
+ * descriptors themselves: they are devres-managed and may already have
+ * been released if the port struct outlived the device it was set up for.
+ */
+static void uart_forget_rs485_gpios(struct uart_port *port)
+{
+	port->rs485_term_gpio = NULL;
+	port->rs485_rx_during_tx_gpio = NULL;
+}
+
 static void uart_set_rs485_termination(struct uart_port *port,
 				       const struct serial_rs485 *rs485)
 {
@@ -3265,6 +3276,7 @@ static void serial_core_remove_one_port(struct uart_driver *drv,
 	 */
 	uport->type = PORT_UNKNOWN;
 	uport->port_dev = NULL;
+	uart_forget_rs485_gpios(uport);
 
 	guard(mutex)(&port->mutex);
 	WARN_ON(atomic_dec_return(&state->refcount) < 0);
@@ -3579,6 +3591,8 @@ int uart_get_rs485_mode(struct uart_port *port)
 	u32 rs485_delay[2];
 	int ret;
 
+	uart_forget_rs485_gpios(port);
+
 	if (!(port->rs485_supported.flags & SER_RS485_ENABLED))
 		return 0;
 
@@ -3628,8 +3642,11 @@ int uart_get_rs485_mode(struct uart_port *port)
 	 * Works fine for short cables and users may enable for longer cables.
 	 */
 	desc = devm_gpiod_get_optional(dev, "rs485-term", GPIOD_OUT_LOW);
-	if (IS_ERR(desc))
-		return dev_err_probe(dev, PTR_ERR(desc), "Cannot get rs485-term-gpios\n");
+	if (IS_ERR(desc)) {
+		uart_forget_rs485_gpios(port);
+		return dev_err_probe(dev, PTR_ERR(desc),
+				     "Cannot get rs485-term-gpios\n");
+	}
 	port->rs485_term_gpio = desc;
 	if (port->rs485_term_gpio)
 		port->rs485_supported.flags |= SER_RS485_TERMINATE_BUS;
@@ -3637,8 +3654,11 @@ int uart_get_rs485_mode(struct uart_port *port)
 	dflags = (rs485conf->flags & SER_RS485_RX_DURING_TX) ?
 		 GPIOD_OUT_HIGH : GPIOD_OUT_LOW;
 	desc = devm_gpiod_get_optional(dev, "rs485-rx-during-tx", dflags);
-	if (IS_ERR(desc))
-		return dev_err_probe(dev, PTR_ERR(desc), "Cannot get rs485-rx-during-tx-gpios\n");
+	if (IS_ERR(desc)) {
+		uart_forget_rs485_gpios(port);
+		return dev_err_probe(dev, PTR_ERR(desc),
+				     "Cannot get rs485-rx-during-tx-gpios\n");
+	}
 	port->rs485_rx_during_tx_gpio = desc;
 	if (port->rs485_rx_during_tx_gpio)
 		port->rs485_supported.flags |= SER_RS485_RX_DURING_TX;

-- 
2.47.3

