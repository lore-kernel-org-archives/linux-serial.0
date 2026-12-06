Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547058;
	b=3Dp88215HMDv4mA2qpz6SNuwiYHCSTzyUbtG1PNBZJ5nXnDNAjMu7scpHO7XTCEozshn
	 OUaqPZM/bDwMd791E/KiZMdVaZSv0QbQDe+yGPwnN3fjgtsmAUQiBUPvxPHXQxLVC8dws
	 2vGZ8pCKHjMOjKq167ErhqAzyp/NhBUAc7zesGPn2IBrEAK6d3RCACU31DrkTHoO/4Izk
	 X/XLTOY2Yx3LZBumaDClXWeDSE4uH7qXcaVI7BA76tCHeUQfn8FZJTQCq2L0lVYOWrA83
	 uI9kfnmRSrH7dGARZ5CQPztKSxKCr2rcvjq2O2drBRk1lJsCEiV5yWwYDcikYzor6JQ==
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
	bh=VLD3S1pvnvayU8UANz6NSPgC30d38FpHHSTHX9Ku/j8=;
	b=zXxGWSPUnECi4TW36ga8P4bhHxafJTW1NDcnAfWPMDbUceCMb4LsFIB3hCwoHmKeI0jb
	 +0m0CqpQ6x0kTZv2ORZOjJckJTaPAICPZwo7B1sk3AQLsgU62SbhHvNNtkhXyJTFVwS1D
	 3xK0x3XBZqGM1xuU1kOd3F2pc3DVpW+bQ88fn/kvvBRrvx1OuuvShKrMy6ZWYsc3Zycl/
	 ciON9V+kwmeRlmw8mAWLJP1JR+5TUIV7RP/PxVfEJhMN5SdEB2khdZerDP6+MdUd+vInP
	 nNBPL+/b5zf6z6yX+Dn5P53IPLDZh6Gg/8M/6J/1McxCApLMigs06xDmKGoThC8SAcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=PsLckbQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.91
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020091.outbound.protection.outlook.com [52.101.69.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43095606A681;
	Sun,  6 Dec 2026 08:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43095606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=PsLckbQK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rxiGESL33oQ6GiZt1MaQ3egwzBuQlsWI0ip6bw8tKBRKXNdjUDJmZECuV4KAJpvKPwHBANjVfwRlbIhtty1W0K2yhIf/R4yhXvSzfn7IEC/pOKqDU/WpyEN9JqWDOp6YQzuOGZXr1vjsewRpkcEwYAeCUpNtxG4lvACfdycIvrJ+t+PJx7mdKX+kg6bYsEv5O38Q6y9JSqipuZC+1YP1ijAvoI5MUepoWY4/qZn2dY8OTRxYAnYruBXo+TrK8RhRgOGQ+Be+mTuC43rxhnLzY9SXy6sm7u1b0eZ6ryv80AT4Nwlm3TMBTQbexsCKZU4F2CCoqUdB69T0kKrpDi/jOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VLD3S1pvnvayU8UANz6NSPgC30d38FpHHSTHX9Ku/j8=;
 b=Q+8H030iD2L9L0ZFiyqEyP+ZaedCWT+AXq4j0DQUsm4FWT7JKTP/CHhxUsHoz/x7MJjAz1l8eBGnSr2S2Wi4UJjHBmPfCjFW//s+6iHAAddW4VcRgcpC+mOWw3c3VH+XnWtxAq9p0KZNjzAmHm6WqWylC9HfwrDpCXtGa9CneRyVrgjfN4fAR+d+8zhqOlnYCidj1m03e1nqc8qO5it1w7DKBC2yVyTZ5hvCbeSznJ0QKoP0J5dObimXJaoikbZzuJoW+Ln7ouAkwGtBatvuF3DtHKov0qhfeXaBrtmii6g2JyFAWuBugbCfbkg/cMS4RMZlPeey2riCrRfLlvzmjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VLD3S1pvnvayU8UANz6NSPgC30d38FpHHSTHX9Ku/j8=;
 b=PsLckbQKjxZkJ/9tLMLZ5q4oj4vBvxfJOGys6uEkD8A6HFc6zAgzVWemeptpLIclA+3p0uLyGe1iG7yv5oxeTvQuNwAQ9IwRMrj97d0KJFF+kbfIDt3oF3cLlY3oql71pjiLv3FtrMqx8sldcx8KyJCwhz+fSrOt016jTmPOUaDOd6ZhNtkKtdohKWRhZUO5AdjAIz3rO2oM5AdM8W6cg3pAXU7mHs0p31LshfTwGmI+CQlQSGCcvpKU0Krk3r9UF6hEU+kfiu2Nl5v/XJxvUpBSnYcMbWv6vt4ocxg/nEFbO6Eir79g5koYdNYgeA7jpTb96DVUBXNuIwVRYLcthw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by FR8PR06MB10836.eurprd06.prod.outlook.com with HTTP
 via P2P; Sun, 6 Dec 2026 08:50:49 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%5]) with mapi id 15.21.0662.004; Sun, 6 Dec 2026
 08:50:49 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Sun, 06 Dec 2026 08:50:38 +0000
Subject: [PATCH RESEND v2 3/3] serial: core: Drive the transceiver
 interface select GPIO
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-serial-rs485-mode-gpio-v2-3-b9ea0dc2af3a@vaisala.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796547046; l=7233;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=G98c9yvhGNxj1XRhzOKqtGzSNZC9fllfwRQJFQqG6T8=;
 b=aPAN0VSjokVeqhF5hfp1u5lFZhmYZQOWvd7D9WGrc/DXsYw6WEuwuCUznB+X/GR2FbmGhsaBQ
 dQ+MViCDcKoAf3z/cuEVDvi49771Gr/2DKood5gJOw4Oa6nnkpDj++D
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|FR8PR06MB10836:EE_
X-MS-PublicTrafficType: Email
client-request-id: d8ce584b-6de7-4cf6-885f-acf1cfcac25f
request-id: 13744278-0011-4bd7-1338-08df537606cb
X-MS-Office365-Filtering-Correlation-Id: 13744278-0011-4bd7-1338-08df537606cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|52116014|23010399003|38350700014|10067099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	tQ7iIjPEFTLcNe4snM/m7motJbzbWfXUccnensGkWsRAhTfXLXpsYUKkWkGEbxhjolLfBd9zQszcCt9uBcd2+UxhABHd5+sp27JLljIvQNiMO77IJpeMZLS8YtOaJf4KByswvYFgy/MLDUTQqwnlYZ/vpwK05Op6Dzk/nLCEUgcGOwr7RY1X4EB+jJBD80xOMS/ZIbsMORnCLh6EFBxPsIVwb7c554wR9waXo6YmpZq/JZdS9WDpekhOYzUOdbf4xHI0Z/85kZdA59rvp4goaKpjAmMxV9oVYWfLWYKY5EQ2S6QEMTnYyypd998GYuJ8am8z9pFrNwNNERQf4codP2fY6vlVJ8kpEtzIzboMTMN8NfSe+ZGkfhks9lkosPh0aYO3TTfCYDZ0d0vN+2d5aouQmm2+eKL+sKC0kH8EDvygmrk94V+DBVeLjcGajQM7WRR9zQXdUKKZ04tNHB3cUP5RvgDahY3BfKeWXFSvsPlzDmMCRDEymE+NcsrbQzStdOQDr914+oPuAhKi7onhjpDZM3yW5p4wz3o0obFEtnoX8thEPLljdY3pWCvFtIiH1I8QQyKqgLMJQbWiD/AkcNJzUJmdFezsqMk5FIb/AejCek7nmRSiq671WDXhMdJXgCq8HwA1KEJuQy2l8Jt/tU5EqOX004tOwIh5XQBtrq3kgZ1cEwBYqlaTMBt+XMh2+zk3r9ePOLdOxxIm/vjyoFrZQHHfyac0K2YxiwQXM8w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(52116014)(23010399003)(38350700014)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d0s2ZVlEZStza2gwU0haTkR6SmNQZll1a1MrbUdIOXRYOW5Lb0ZYTHprZzN2?=
 =?utf-8?B?T0R3R016SVhSZU5EeGZkYzRyS2VKSHROUTJDbkQ5eCszZ0J6Nkd4S3FYRHU1?=
 =?utf-8?B?L1ZsdFQ3Q1MvK3J4aTA0OXo4aDRsTk9WOGJlQ252UFluY05qVWRkOUVnUjUw?=
 =?utf-8?B?YTJaOFBFYmNHR0dGaWYva3F0RmdsTm45SlF2VE1oRjU3M1lwT25DYnNCS004?=
 =?utf-8?B?dDBSWGNLbFhXQVpva3VnclZYMjY3UGhBelp5VTNCOUxGVXY2bExFUmNWRnFO?=
 =?utf-8?B?ZU9ZU2xmenRnQUR2Uzh0Q0ZBWjcyaXlqbzI0VHYyWTR5ZGNMeS9wQXdUMllL?=
 =?utf-8?B?RGEyNTlGZTRLWXo1ZWM5UXNpS1NqSEQzQXdsWHRtYldhUEJQc0p5UFZJWVRG?=
 =?utf-8?B?QzZZVEpoWlJJYkdxRlN0blYra1V3dzNIWVFyYzNXLzlqWmFEb0lrK1B1L3dh?=
 =?utf-8?B?c3hiTGhHMXJCNXB1aFdIeWtZcmszZU41ZmFmeVA3UHNNZ0RPTk1rM1ZjcFpr?=
 =?utf-8?B?RThnZ0hsOEZ4UWFVMXdXampJcUhyczNNencvWWRJMVdOc1N5eEwxTEdyWUtq?=
 =?utf-8?B?T3pVZDJ3UGZnZTVnU2twNjB1KzV6YTV0M1k4amF3enphNytQZ3MzUUpDWGV2?=
 =?utf-8?B?VEMrMjQzbEJpUXBIYkI5cmp2WUxUNHpvYmdzR3NiYzBBR3pISmJXeEtuVkw2?=
 =?utf-8?B?YjhFUm9MZ3ZMMmpKbDBTbE5SSEJpQXNCNTh4b0c5RUIyakJ0K0VGdjloaFJL?=
 =?utf-8?B?MjJ3bHVxUmt0QVVGNmNZR0lwZ0pyZG9rYkhmM0tUd0JGTjR4VWVuamJDdW1O?=
 =?utf-8?B?bnI0bzNzNCtUbjZBb1N4QWpoRzM2QlNuSk95UysvS2lqTEJIZTA5VTQxbjBG?=
 =?utf-8?B?QWVYUVRYcWZXc2NRNmY5cHRBWTEwNFBJRGNxaU5SVjNHeXpNeDdIMmhEV2pv?=
 =?utf-8?B?dm8vTFdQTnJVY3l1ZmJvNytvK2lXbzBHRzg5YVNBVlRlZTEzMTNHTUtUQkEv?=
 =?utf-8?B?ZWllK1QyYzRuZDMzenZ6ZVdvaFlVSHlyK2ZmVUF5VHE2bjhqcmEwNklTamZK?=
 =?utf-8?B?ajNYTzI4MUxLWTFqM2phaitQUHRBc0NVeHVabTg5OW1JRXQ0cjZiNnROMVYy?=
 =?utf-8?B?OFpoZHp4emFEbndEZzRBWGpRWElCNlVHWTNWUzBzNXV2ZGMzSGVKUmZtdjlX?=
 =?utf-8?B?aXJ1a2hkaGJtR000WGd2UEdpY0IwSkxEMEhhWThCVEovOVZ3SFZBV0ttSXBo?=
 =?utf-8?B?Z3lxelVRL3g1eGY4UHpQZzFaZG1rb3Q1SGQreUxHMitaZS9Wc2VsSkN3NHNH?=
 =?utf-8?B?K1RPdmhYcUttRVg5ZmtZR1VmaDZUSHZ0cU5PejRaL3craE42aTFkNTByT2J3?=
 =?utf-8?B?dzMvcTlhdTd3Y0JKWlFTWjc5TVdJUENvOEF2SGgveFFEYjJWQlROWTQzempG?=
 =?utf-8?B?bHBRWHZEUjIxcTg2UXJSbWp3ZlgwVjNFSVQ3cWNlZ3I3RmFMZHVvTlhiQzVP?=
 =?utf-8?B?SGNYblJOcU9rYlpkbDNSVFRTczBRbG5lV3hKUjFWUEM0ckhwc3M3TXBpdnNq?=
 =?utf-8?B?b0lLMHE2dTlVbE14K0QzcHBlZTEzcXRlTnkyQVFHV1Rjclplb09SSmZHcHd6?=
 =?utf-8?B?eXdIVlI2TnNnSjRZM1JUSnliSFpZbWNUL2p0WWhrUU56QTFhU1RhSHRhRjJ1?=
 =?utf-8?B?RWRvTlhERW5MZHI4NzduVTZaaGQrYk9yVFR6QjJxV0dBMHc3MFl6dVkzM1hK?=
 =?utf-8?B?cDNoVUJ6LzRtRnFKZStDVXdEKy9tSUQyZElQNVU2T0JzNGUwc3pZc1JVYnND?=
 =?utf-8?B?aFJpV2ZXRXd1WXRDaldIRVdJMTRwYWZmN2FwTUpjbHdyQVRUaWNuM1pxQnFn?=
 =?utf-8?B?S0UyMk1wWUl0dnh0d3lMcVYxcXEyMElPQkZqMU5TT3J3NFNhM2JWMitlYld3?=
 =?utf-8?B?aC9DMDVxSUxxUlZ4WW9NQXI4Y1FobklvNy9TejZCbEV0d3ZUT09kdDM0bXl1?=
 =?utf-8?B?L1lnUG43ZnlWSW5xUE5NN3R5NzlxMWN4K3hhYjFqMyttdDZaT0t4cHV5cUlE?=
 =?utf-8?B?bW5hSUpWZ2d6Zmt0b0ZhendseUQ2L2txTGV5WTN1dlErOVdLN3FLYlRaR3dB?=
 =?utf-8?B?M1JTTnBvVndBbXd6dFE2dkhibmNabXYwSVZqNUtvU0c4a2ttZDlQb0pLa1dZ?=
 =?utf-8?B?SXhuR1FteUNSNkpubDVXK1hmTUxMM0trc2lraWI5UE9iQTZxbUptYy9DRHV1?=
 =?utf-8?B?Zi9sRU1USVEyZHVVYWhnWmU0L2lFRDBFbnVrUGNPZ0NBWURnMXdhZ2kvdnhV?=
 =?utf-8?B?MW42ZUYyTHkyRnV5ZkpERE9UT3lNS1hOTWY5SlYvR0s4SVYvdkJ0cTM3bHUx?=
 =?utf-8?Q?MeTWdwlSwpBtVedQ=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13744278-0011-4bd7-1338-08df537606cb
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:50:49.5625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 50XJAct7jxJAG0p7PEixofToibqVLM0Y4swGBYscGpbY0Ea3mQ+YyTdOLhXFRK9TxjNQSDcuATccN9JMD+g3paQTZAIK9lB5ffsZkzbWfWo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR8PR06MB10836

Multiprotocol transceivers such as the LTC2873 provide both an RS232
and an RS485 interface on the same bus pins and choose between them
with an interface select input. There is no generic way to drive that
input today, so a port wired to such a transceiver is stuck in
whichever interface the pin is strapped to.

Add the optional rs485-select-gpios property to the GPIOs acquired by
uart_get_rs485_mode() and drive it from the RS485 configuration state:
the GPIO is active while RS485 is enabled, which selects the RS485
interface, and inactive otherwise, which selects the alternative
interface, typically RS232. RS422 is a mode of SER_RS485_ENABLED and
therefore selects the RS485 interface as well.

The state is applied in uart_rs485_config() for the boot-time and
resume paths and in uart_set_rs485_config() for the ioctl path. Unlike
the termination and RX-during-TX GPIOs, which only matter while RS485
is enabled, this GPIO must also be driven when RS485 is disabled to
return the transceiver to its alternative interface. It is deasserted
when the driver rejects the boot-time configuration, restored to the
previous setting when the driver rejects an ioctl, and forgotten with
the other RS485 descriptors on failure and port removal.

Unlike the termination and RX-during-TX lines, whose level is harmless
before the port is configured, the select line decides which driver sits
on the bus pins. Driving it to the configured state at request time is
wrong either way: a port strapped for RS485 would present the
alternative interface during probe, and a port strapped for the
alternative interface would select RS485 while probe code such as the
8250 autoconfig still toggles RTS, the driver enable in RS485 mode.
Request the GPIO without changing its state and make it an output at the
level it already has, so the transceiver keeps the interface it was
strapped for until uart_rs485_config() runs after the driver has placed
RTS at its RS485 idle level. A line that cannot be read back, as on
output-only GPIO controllers, starts at the inactive level instead of
failing the probe. A port that boots with RS485 disabled is switched to
the alternative interface by uart_rs485_config() as well, after the
modem-control lines have been deasserted and without involving the
driver callback.

In RS485 mode RTS is the driver enable of the transceiver. The GPIO is
therefore driven after the driver callback when RS485 is enabled, so
RTS already sits at its RS485 idle level when the transceiver switches
over, and before the driver callback when RS485 is disabled, so the
transceiver has left RS485 mode before RTS reverts to modem control.

Drivers calling uart_get_rs485_mode() need no change to support such
transceivers.

Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/serial_core.c | 45 +++++++++++++++++++++++++++++++++++++++-
 include/linux/serial_core.h      |  1 +
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 9516f50a72139c73d70826f4bb0627aed2d3d310..6c0a6d9dcb851b6db0acd91143e651bcb33ce5ae 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -1424,6 +1424,7 @@ static void uart_forget_rs485_gpios(struct uart_port *port)
 {
 	port->rs485_term_gpio = NULL;
 	port->rs485_rx_during_tx_gpio = NULL;
+	port->rs485_select_gpio = NULL;
 }
 
 static void uart_set_rs485_termination(struct uart_port *port,
@@ -1446,13 +1447,22 @@ static void uart_set_rs485_rx_during_tx(struct uart_port *port,
 				 !!(rs485->flags & SER_RS485_RX_DURING_TX));
 }
 
+static void uart_set_rs485_select_gpio(struct uart_port *port,
+				       const struct serial_rs485 *rs485)
+{
+	gpiod_set_value_cansleep(port->rs485_select_gpio,
+				 !!(rs485->flags & SER_RS485_ENABLED));
+}
+
 static int uart_rs485_config(struct uart_port *port)
 {
 	struct serial_rs485 *rs485 = &port->rs485;
 	int ret;
 
-	if (!(rs485->flags & SER_RS485_ENABLED))
+	if (!(rs485->flags & SER_RS485_ENABLED)) {
+		uart_set_rs485_select_gpio(port, rs485);
 		return 0;
+	}
 
 	uart_sanitize_serial_rs485(port, rs485);
 	uart_set_rs485_termination(port, rs485);
@@ -1467,6 +1477,8 @@ static int uart_rs485_config(struct uart_port *port)
 		gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio, 0);
 	}
 
+	uart_set_rs485_select_gpio(port, rs485);
+
 	return ret;
 }
 
@@ -1503,6 +1515,10 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 	uart_set_rs485_termination(port, &rs485);
 	uart_set_rs485_rx_during_tx(port, &rs485);
 
+	/* Leave RS485 before RTS reverts to modem control below */
+	if (!(rs485.flags & SER_RS485_ENABLED))
+		uart_set_rs485_select_gpio(port, &rs485);
+
 	scoped_guard(uart_port_lock_irqsave, port) {
 		ret = port->rs485_config(port, &tty->termios, &rs485);
 		if (!ret) {
@@ -1519,9 +1535,14 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 			!!(port->rs485.flags & SER_RS485_TERMINATE_BUS));
 		gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio,
 			!!(port->rs485.flags & SER_RS485_RX_DURING_TX));
+		uart_set_rs485_select_gpio(port, &port->rs485);
 		return ret;
 	}
 
+	/* Enter RS485 only once the driver has parked RTS */
+	if (rs485.flags & SER_RS485_ENABLED)
+		uart_set_rs485_select_gpio(port, &rs485);
+
 	if (copy_to_user(rs485_user, &port->rs485, sizeof(port->rs485)))
 		return -EFAULT;
 
@@ -3663,6 +3684,28 @@ int uart_get_rs485_mode(struct uart_port *port)
 	if (port->rs485_rx_during_tx_gpio)
 		port->rs485_supported.flags |= SER_RS485_RX_DURING_TX;
 
+	/*
+	 * Keep the strap level until the port has been configured. A line
+	 * that cannot be read back, as on output-only GPIO controllers,
+	 * starts on the alternative interface.
+	 */
+	desc = devm_gpiod_get_optional(dev, "rs485-select", GPIOD_ASIS);
+	if (IS_ERR(desc)) {
+		uart_forget_rs485_gpios(port);
+		return dev_err_probe(dev, PTR_ERR(desc),
+				     "Cannot get rs485-select-gpios\n");
+	}
+	if (desc) {
+		ret = gpiod_get_value_cansleep(desc);
+		ret = gpiod_direction_output(desc, ret > 0);
+		if (ret) {
+			uart_forget_rs485_gpios(port);
+			return dev_err_probe(dev, ret,
+					     "Cannot drive rs485-select-gpios\n");
+		}
+	}
+	port->rs485_select_gpio = desc;
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(uart_get_rs485_mode);
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 4eeb8253752aa08b27829e80a259c7db65728e8e..fe90a8aada98cacf5a80f20ec2a91e249c92d0ed 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -600,6 +600,7 @@ struct uart_port {
 	struct serial_rs485	rs485_supported;	/* Supported mask for serial_rs485 */
 	struct gpio_desc	*rs485_term_gpio;	/* enable RS485 bus termination */
 	struct gpio_desc	*rs485_rx_during_tx_gpio; /* Output GPIO that sets the state of RS485 RX during TX */
+	struct gpio_desc	*rs485_select_gpio;	/* select the RS485 interface */
 	struct serial_iso7816   iso7816;
 	void			*private_data;		/* generic platform data pointer */
 };

-- 
2.47.3

