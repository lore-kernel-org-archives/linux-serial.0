Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797054727;
	b=uGpeeVLPzZT8I+H4OfDnMfLaK6MfoRECc+OWeNzBwFquu9EXl3wKJKvmp3RCVAFRCJgO
	 p/yi1V+O4qgKLP5eC5K2+y0YKPGs2a3KO5bwHQTTjgixWfubhNmY5dRTksUvvEVs6lupz
	 GfP73qpEJFjHQ+fO7d2wECEGnaiEKkPgTT3yDa4vFogK+iy2CV369X3YmZR1S9RECLi36
	 9GE0r+e5Sm6tOawRKRlnfcoIIy12Cutkhh9n89iZmTqn+SSj+35ENOzRCCx3Mj5j+Jo9W
	 g78vjyQ4zY6WSfHgKIn5bPTQZIpJoVkLFP7uqd4pIycOphYc+earc8wG+fYsb9fRT0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054727;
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
	bh=KYdHGGh+aBLLEZTmgYgBUnm9BkF0bgtSprNDT1gzYoQ=;
	b=Lnj76fWUnZUFgvhkcmS9338b7ihyuTGXyVxU+Qu57IDchIsO/BBqDHZJ8oLPBKhLvy8U
	 BXnm/WamHmsesjCepnLnXWtLP945hhDkUiQyPFaLTxs9w2OHfopaVXW2jWkTGkU2+Okvv
	 hNQy/57AK8qHYgkSVsTNEk8lO+YN3FfBijzQvbCxvmoyJjyYFLzS2PQZG0TjZFvkuZb2W
	 Yoe1QaCPvVtNWV6lT6NuOAVyS0jjCvWE11nDot0khzWFods7Dju3OVN8Ijf6a9P0Yejpc
	 9uXAxzeF5mVFgqZTcjCJuWzvJTd0/jsTbm0pPIXRWv2qwUBz7qUuu5Gzvs0C82UdqLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b="e/5e+D68";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.95
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023095.outbound.protection.outlook.com [40.107.162.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FE2606A31D;
	Sat, 12 Dec 2026 05:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=e/5e+D68
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TzEhsRZLlTSYfnFMsfgWOM1Qu+HY98Zgv5MkUuyjb/d6ExlN1YElxzv4/9pi2I4AaMOhNElFdspWLwNajz39M5rWQttCXUEM+23QwKZg3jlDxK/shmXYfZynwhenwV5xvt36p32u977z7EFzhF3OSrcfGs8WtfMCyFoK8G4+zHKGL5mlG5S48F3mR13xL1vus31ceNGrES5dX8csPKtJh6SR6S+KrnEMTEo0c23urB/jWepD1U4B2Di0CDJdeLBeI6M5ICr1tU6Vg7/a2mGiInfEWvS/h8dcp2scpWIJUE0N6FxyBaUJ0lkyIzekJ004yAkiRk9YADPbvGThXMwTUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KYdHGGh+aBLLEZTmgYgBUnm9BkF0bgtSprNDT1gzYoQ=;
 b=lMPM1/HBWwv8NOMmACCF836Pp/zZZ+udKQt6y6D8yLnuFYYiDrtY7NeQ0wAEe/07vEW1PH5yZ4y7dR0LC70KucCZN4+1Q6hjh/7cA80V3Lu6anbZOjO5T4+OXI0PaQtC9FRKwmXOe1e9oaifO1HGIKAPT3ocXeD5asYtR8GQUCc5PZk7W/4zI30IB8pnQMEWnFlWp1Y6UivjakGfpTh4FjTmCnPhP4wzf4bHtWVdOl3QCvF0pUw5R6XKcEAUib9+ZA23l3KAE7VKv20dR5ab4JW6s2UxerE0sCOL3mRj3+N6ImxfHnwe6F6LusxcJxW3ZkGaa47AfKK+0EEO/HzbBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KYdHGGh+aBLLEZTmgYgBUnm9BkF0bgtSprNDT1gzYoQ=;
 b=e/5e+D688U3OXEJTWx2sHokTACOvPdzYC/QxkQvE7OEWkL9gew4x/ENV2fNK8KVcBlDNxu9H2TsF96HDYjvjObc2w62dOd/SxtSx8dlKrV0F3cRjDDwrdgPGMfrR6RzcJ0FbQ9r9L+N4wvMj1jtheB5+zI7nPIkTExgS8vlNtbj87cXAxIPCHjV7YNbVB6A6PmgofRVEqMdkCUz18LoqR75LqZZYFIlRcdS9CAntsCcdPUHAbXCCd+36EsgZQ4SZRyk6WJP+dP9mGHZ5SzWaXRahJvYgttVtape6EE3yxxaEZATOg4Az91dQxT7hQzppVZjIKBH9Fyrwb/nDNUo97w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by VI0PR06MB10686.eurprd06.prod.outlook.com with HTTP
 via P2P; Sat, 12 Dec 2026 05:51:58 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 05:51:58 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Subject: [PATCH v2 0/3] serial: max310x: teardown ordering and CTS locking
 fixes
Date: Sat, 12 Dec 2026 05:51:49 +0000
Message-Id: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPXgHGsC/3WNwQ6CMBBEf4Xs2TXtVhA8+R+GQ4FFNhFqWlIxh
 H+34tnjm8mbWSGwFw5wyVbwHCWImxLQIYN2sNOdUbrEQIoKrajE0S5GqwVntr5zrwl7WTgga1O
 dqrMpODeQ5KfnvUjurU48SJidf+8/UX/T36Qm9W8yalTITU5t2RSauv4arQT7sMfWjVBv2/YBH
 ndue74AAAA=
X-Change-ID: 20261028-max310x-teardown-fixes-e13949736e53
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>, 
 Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, stable@vger.kernel.org, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797054718; l=3156;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=eZa2xB4pFYXcoZkqN2pnGsczkMGTl+0hcNg5EPa7PQo=;
 b=qw74nlD8UqRE7vRVSqDBIXOfmhejKc3/wFb5WPEd6j0FkF/ziFEBcx3QPBvmFQauvRMjVru+5
 Fkz0OuSPccvAxkHtOFXd+/7bXes0wFfsA8K2MuuN0S66xYqK0yzu6Np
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|VI0PR06MB10686:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee29ac09-f149-4234-b46c-57eaa26fcbdd
request-id: 14ddc816-a79c-45a1-026c-08df5814092f
X-MS-Office365-Filtering-Correlation-Id: 14ddc816-a79c-45a1-026c-08df5814092f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|11063799006|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261022075727099003|261026121527099003|38350700014|18002099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6e/T/vQRZqkovVQCOWDhNtJY82lJY090n3Tp+QBAL1E7C8PwAfPzk3JZDB6ycWosdpLMXnRljlaHSZJ7JhSDxmgyjVXb3AqIbg0NmMcixBzSJgIHmeoLB5aR8UuQpOOQO7yhipjZsMLeSB6KaGUR7kSlfmL9cMVr3eKzye0RJGh8NeaYZ+XE0mQZ0Tsn1IRJVmcQtAyPEkk1jaCem8BYK180NPoKvXZOSYEP3PvVhS2u4bWz49ImotYMadS4iNoZiD6fQ1IbbeRJN0rq1bRO9eK0sHo/styNG7TioZm7pJLUq8hCeexRi/HSC34r3NcWGnrFNGnTNBu4MRfWcvbXpt5H1Du7TMXjug5yiDSMI8FypEwPnDnzxfCmYIKRKBx8Q1elIGCacrLh7jjW+vixX2HuMJr13a6U2TXCRoBd10s54jXgR7EgFBBNEVIoGNPP0K7iyPGohpq4Zdj6e7b6obOiVLP1+pZFPP1oNXb8F/8v++hSXw5yBJ3cEqzYDncgIk3dLvhe6OC7B/IYM7/0V9Elv0iJD8PZDq8CnLOcMzwVaF2122q/UosxqQN2TbS1e75bXmsUzhh2M6+8jVQ76tkBhl95dLDS3I6Y7wY7ByNqYNUjRdRKQmFsQWLMj49yodC+xwqLgbKiGRDEjxZcQb91xsAcci7BDK3WsyCEnpg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(11063799006)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026121527099003)(38350700014)(18002099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NVFkcU5oT2I1dmdhQWFSVnVNcWF0MVBlYnRFT3JIWkdYSkdsTkxlUFlJNkxX?=
 =?utf-8?B?c2w2N25PRGM4aHpPRk03NmE4dG5URk9rTUtYTjIxejJJWENpNGRhOTZEUmY3?=
 =?utf-8?B?TXVuaXRIQ21kLzVWTHpEaHI2Tzg5bm9FcUZUOU9sSExxVTljakxwRkZwSzR6?=
 =?utf-8?B?WTNqUUc1U3JXTmpuVWdwRTBmc0YwRmFnSms1cDBiOUhGL05yd0tyWEZKRy9I?=
 =?utf-8?B?aC9FOXlNUzVGdk0wSHd5eXA0ZTB2Q1IwZm9YRGtCTEw5LzUzdDNHam9KZkJH?=
 =?utf-8?B?UHI1YWlERkw1TzY0RVhOTk9kYVp1NFpLcXFWbmRCOHZuK2xCTUNjbzdQcFRE?=
 =?utf-8?B?cTE0M0IzbngxdWo4K1QzS2hxSWFVVVY0cEg5bWgyRit6SjRMek1WNXBUdjhi?=
 =?utf-8?B?aWppZHhwZmpsK0l4ZjJlalc2eG1vMStKeFhFSW1CQjdHa3hyeFlYZ2hmeHJp?=
 =?utf-8?B?V2RnVlo4R3pjWUZscGtMdmhKSzJabFUrS0xFWnVYcU1GVDlRY1Q1SmdsbGdE?=
 =?utf-8?B?Nk1FMjB5dVhJZ2U1NU1uVHV1YmtSdi9TV2RsSXRKNmY3cTJJQzFCV3hrRndC?=
 =?utf-8?B?WkJJcnlmZXc3QjAvUWowTWZJNGdqeEt5NTNkY0p4RlNCa3NaQzhSQTE3U1oz?=
 =?utf-8?B?OGZteHljTndXeUdEVmRjN21zR1hzK21sRUNyYy8zWndEajdQbUxzMHI0UjVD?=
 =?utf-8?B?VTNiTDJWUXdhTGF6QWVEbFgzYzFEeERQRC9CMWdPeFBKMWhyZUIybWp2dzA0?=
 =?utf-8?B?VnozMTlqNXlSM3NkUzhGUGRUZmlNRFhjbzBBVDB0MkREUnI3YmhOdUFkVFZk?=
 =?utf-8?B?K2NBZjZBTk5BZXduS3k5emt6VkppSmNrT3l0bDBiRjNzUkFieHJiT2FPbVhy?=
 =?utf-8?B?elpRK245alNaRk9XNGVqNytwa0xvd3M5OXMvU0YrNFZOdHd4MU9xRHhxdDNW?=
 =?utf-8?B?Q2xtcEtLb2o4ZkRHL2Jrb1FYNUV3M3RKamU0NkRqVEUwd2JJZmxaVUZnc0JW?=
 =?utf-8?B?cUQrbHN4Mk9zeVdZc1ZoSjZiUi9iRWV2V2FHYVJzd2o5RURjN25tTVU2ellS?=
 =?utf-8?B?NnpWRC9nMTh5eHZBRHRBb1RhbjRhRmhkR0dUUnRPREltZUhiRkdVREsxQWVH?=
 =?utf-8?B?dmhEV2luQSsyUlNWZHlRQUQ4RHBTTjZ5NWRBVVhZWWh1eTZlUU1LZTVNT3dm?=
 =?utf-8?B?TkI2UThoc1RDMVlXMGJ0OXRrQitNYUg5ZHNjNm9TQkRSd1c2dm1rdktyYXpo?=
 =?utf-8?B?TzZsYzdwMkdqZjRBY1NtaWtPcG1sZm9CRkN3d0EvSktJNVVGOVpNY2F5QXlZ?=
 =?utf-8?B?K3d2MlVrZ3pvNWdFWTFOdjloMXNxVlo5L2dMYjF6Syt6UzlBa2xiVWJxMjNL?=
 =?utf-8?B?d2ZrOW5LaGVhbzRlY1JVZ1ZIUGYyMjkzRkZ6cCt0TFY2VG83SlNCOXNyQm12?=
 =?utf-8?B?WDQwZGM0OVR3NHlaWUFsZGtSRU5MV2hHYnFBSWN5T3Qzd25RQTBjbTcrMmtL?=
 =?utf-8?B?QjdFUjFXSTRXVUVHTGZGQlZlMGpXOWxQVUVuQS96T3RlZ1RwUVFpWHZIa2pu?=
 =?utf-8?B?YzZzYUYzbmNKUEhDVWpVMXhNNVQ2T0hjT1B2SW96NkdhZUdiSGw1ZVZ4Rmd0?=
 =?utf-8?B?U1Y2clEzU1F1YTdIUVYrcmJvNUttRUZabmpQckEwV0o0bmlYbEM5QitIa2Ry?=
 =?utf-8?B?VThaZEhrcDl3a2QrcFY4c0IrREpVcUhIUU9Fc1k0K1BRc05udDlmTlhXcXd6?=
 =?utf-8?B?M1ZWSW9Oa3d3VFdvcnFuS1R4QzRHbjAvK25idDc1Q0FNOVdjQ3U2L01rWjVG?=
 =?utf-8?B?Q21iZTkzNlZOUXJCNUtRNm00VU5ZclB2czZ6cnVHaXFaS3hNZmxSUHhuVG5r?=
 =?utf-8?B?V25USnBKbDBTc0R6K2UyY2luWFR6RmNXZmhqdWtMWEtxS0lPT0hxZVZwR3c0?=
 =?utf-8?B?d0Jza1BraDdSSWt1RERDbGtTVXpRWWN3N3BuQnM1SCtQR2tnUlYxYVB6UDFC?=
 =?utf-8?B?ZCt4UURKL1Nib2duWnRva1hMOWRaQjFheUhLMTc4NWRmSG9wR0hka0RWQ01Q?=
 =?utf-8?B?MTRORjBXZ21TbFo2K201R3dLam1IZFh6dFdIcHFRRlY0alYzNWxBdkRrenB2?=
 =?utf-8?B?a050bnZNUjZreHQvRTVqcU9YOTZKN0loVEYveGRDUzFzd284VEYvQlFHNjJu?=
 =?utf-8?B?U0xNSE54SDRZRzJTSkREcFhNdC93NXdhelJDU1NwK0t3eCtDYVNqMHY4SGpV?=
 =?utf-8?B?K2pydnBoWGNsaFNWcFUxSnhJKzVSY1A1REFEdllidkthUFBvWkJ3Y1NtTDdq?=
 =?utf-8?B?Sy9XUVVaY0VrbVBrc3VBWHhOdisxeUl2NHcrM2xDM09jbVU4SjZmODdwejJz?=
 =?utf-8?Q?RRygg7SxvlWY9F0Y=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14ddc816-a79c-45a1-026c-08df5814092f
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 05:51:58.7492
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LF8/ofheCZOaofwVSoXR23NcCDeOQelCRGEV/aCesd5I2zYwh4TCnAvpfg49zOQ5G/rLrmLf2XXuKXwUP2YausKPxlUFNUCNC1YPQavehcs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR06MB10686

Three fixes for problems that predate the RS485 software-delay series
and were raised during its review: port removal cancelled the per-port
work before the IRQ was freed and the port unregistered, a failed probe
left queued work behind and could mark another chip's port line as
free, and the CTS change was reported to serial core without the port
lock.

Tested on two MAX14830 on SPI, on an ARMv7 single-core board, with
PROVE_LOCKING, DEBUG_OBJECTS, DEBUG_ATOMIC_SLEEP, DEBUG_KMEMLEAK and
init_on_free, on tty-next from the 7.4 merge window and again on
v7.4-rc3:

- Patch 1: unbinding a chip with a port open made md_work run on the
  freed port and oops. With the fix, 100 unbind and bind cycles with
  sixteen processes opening and closing the ports, and 100 with a
  blocked reader, TIOCMIWAIT waiters and a draining close pending on
  every port, give no lockdep, debug-objects or kmemleak report.
- Patch 2: with injected probe failures (IRQ request, port
  registration on the second chip) no work is left queued and the
  first chip keeps its port 0.
- Patch 3: no lockdep report with the chip's internal loopback feeding
  RTS to CTS.

Patches 1 and 2 are marked for stable. On stable trees without the
software RTS delay code the backport of patch 1 drops the rts_work and
tx_delay_tmr lines. Patch 3 is not marked: in practice the symptom is
limited to the lockdep report.

Not addressed here: on the multi-port parts the IRQ thread does not
return while a port receives faster than the thread reads it out, and
the close of another port or an unbind then waits until the traffic
pauses. On the test board that starts at a continuous stream of about
19200 baud on one port. It predates this series.

The patches were written and reviewed with help from an LLM assistant
(Claude), used for code reading, review of the drafts, the stress
harness and the reproducer setup; the analysis, the changes and the
testing on hardware are mine.

---
Changes in v2:
- Shorten the commit messages and this cover letter (Hugo Villeneuve).
- Patch 1: change max310x_remove() in place, without helpers, and
  replace the three comments with one about the order (Hugo
  Villeneuve).
- Patch 2: add the two helpers here, where the probe error path is
  their second caller.
- The resulting code is the same as in v1 apart from the comments;
  the tests above were run on v1. v2 was built and booted on the
  board, and one unbind with a port open was repeated on it.
- Link to v1: https://lore.kernel.org/r/20261120-max310x-teardown-fixes-v1-0-eb52c8b612df@vaisala.com

---
Tapio Reijonen (3):
      serial: max310x: fix use-after-free on remove
      serial: max310x: unwind only the registered ports when probe fails
      serial: max310x: hold the port lock around the CTS change

 drivers/tty/serial/max310x.c | 54 +++++++++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 18 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
change-id: 20261028-max310x-teardown-fixes-e13949736e53

Best regards,
-- 
Tapio Reijonen <tapio.reijonen@vaisala.com>

