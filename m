Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500055;
	b=SabC2yaqM/TRMmyl9kZPVTG3h8RTrcyNTm4gjrE2bcmLzn9WxVdZbIei8k7AJR7FulVp
	 X4yBn6LGV1O7MgIaw+9RruYb8TrezSrXKppZ/pmhe0Cp5ts+DVsJVxrPTQ2TXNTzMfgqH
	 tG5wv4YWmpAdicHe2p7HykkQSElfM+FZdNETVNIwwE5aoKiCagTur55ZeiO7vvMpRw+Z9
	 l7yPMER0QkNz3MRYOBVj5DxwtN4CoyJl6K26sUStRZSYm0DKzQjzhF7v+kYUn2VrQ8RPJ
	 LJvNsoOSk3lyQvAv1uQw7MZi84/s0jEg0XKDFzv1NkxnnjuUNX8/ozdHDaOygAoQIlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500055;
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
	bh=WNQf5DSHhiEI9Mo+r9Wfw4/Byh1bMP83gyjyFKFprxU=;
	b=G/g1v6Lb+OEQpCL7/a2zI3QWaPtpTRKCgxqg8m64rZZ34jU3Vjw8nzKv71HT+TLNkxN9
	 7ncdHNvPSJRCQq+mmkXAC3HUvZBHB9K+ZB99GfcShmDQXXuFJJd5KfdU8C0fRR1C8F1TT
	 DM1bAMlpec1zuOgankY7NfS8rZ+ElzxdOv5MMYZKdIoOYlCdEa9QhWyaNVEzU+XM0RMSA
	 1e2ZgyKtuSuEgyklNWLsWRZFxUb28NyrjXtHh0IsFOXZmp7wEhe6PQD1n7q7fbJLoJQ2h
	 6+V2U4h/KfHiuAvzoc4mZsn26uIbisWD2HQKiW9z58prqzEj3kuvZ9fzOEnryP3A7NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b="eDYA/6hq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.108
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021108.outbound.protection.outlook.com [52.101.70.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D55606A31D;
	Thu, 17 Dec 2026 09:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=eDYA/6hq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tBt8yLpZx6McxUA37bEbFZ3aBPYhipjY+j/pzIAMSFZpuN/nNZmBhd9y4tZ6+3P5jYXHQ79WNOQNJ3Cnimky09CEGMYQx+Q4TsblvnG59+EmBCauRTIsrsnkq13LyfEi1ozUQqXw8GfyJ28AXU0huouEqDyCAwQylqZxEAnmyJmatBCrVvrRXd8bFWjM+3qni/uN54cUm+uHDLrxKI6gBj5e4W4wOeqNX0bbymhFRJAvacxVm/O12+pe2UDloOZanLEUU88dTTZ+2DcC5fji2v4tjG2nDgK308q7n18GnORWmeWFaJUWhip67i3mp5MTj7BZD5JWFZCiqcynhYXe3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WNQf5DSHhiEI9Mo+r9Wfw4/Byh1bMP83gyjyFKFprxU=;
 b=qBqypBeMvcUgMVM3lCp51m44J06IgLC9i6/Jn27fdqSM6xF9uR7Exml2fgDjoXoKchKYyt2uLBlc5z3u5UpsXINQC0siajgnpAt/Cfd+2hXf/kGpqgKVWDjeExbGKi5hrzZiyBNMqys8UtT5Kpp0T+bMBteLl5+WhJmdyeuzdDCsIA0K4ip00JWlBbfM/1imKgs51tUeX2enNfYxctmTl4cEdKyZkR+7E4SOruF/g8bA8TIoKCloH4gcKmon9NNfNIgr23OMLdWXvwPLeMS9mbzxklPzTadhTA8nT43pDbwRsqYomvm1D/mT2j3uv2XYghdi++ZeuhI9bsfR8UXOng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WNQf5DSHhiEI9Mo+r9Wfw4/Byh1bMP83gyjyFKFprxU=;
 b=eDYA/6hqHqJ+M2mifOOYM8mOvyzW6+rAdIH8Fzp0Y2ufsRS9AP/EFRJ5hij3eorejpRlHvT99UcwYsTrwPxJlvVwIm4cs5Gr3+nLU0QnCXTlUBTRxFk2L5iUw+hIl3LT6sOrRAdXChuzUkWmhJGBYmLVwu8lrMbXwFmUuzAUv+Ys/6tU16hqksGElRwSBtmyuNOusiYpnHNDlu2iaKgAZv8MsvrQIv7g8fq7rCNqmEhlYOFMwdWnYrp1ump3ew6lpG/QXJ9dGK64qM8XDRpdsEMqEFNCOxZITcQ3oE4ua2d6oxZC3O611I2ugUN33db/i8seVQahIS+27W8ligHEDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by DU2PR06MB8368.eurprd06.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 09:34:07 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:34:07 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Thu, 17 Dec 2026 09:33:55 +0000
Subject: [PATCH v4 2/5] serial: max310x: re-check the TX queue before the
 after-send hold
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-max310x-tx-fixes-v4-2-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
In-Reply-To: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500044; l=2756;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=8ivuaLxl8Qduw/8Br25RlSElhJVxSYyH3vBKf8JLeN0=;
 b=yRU2XVFlC4WtXtXOAcrUgEKtMf8ZjebO27yBNUYl0Cx/1er7FoQEhiCtJ6SfalMC/uIAX3GTY
 qvzvlhjFcBaCpoCL6/ye/PwUFQpcNE2H1vs4bzyW1RHkLOmsvgS/Qfl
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|DU2PR06MB8368:EE_
X-MS-PublicTrafficType: Email
client-request-id: 45c403c1-de24-49c3-a9c3-0d405705752d
request-id: 02d21562-9edf-48c9-fcc8-08df5c20e4f8
X-MS-Office365-Filtering-Correlation-Id: 02d21562-9edf-48c9-fcc8-08df5c20e4f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|366016|23010399003|376014|18002099003|22082099003|261022105027099003|38350700014|10067099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261009223027099003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	thhzPAxVNmw+16qMAjKMyH6ui16X/2+nlsMWR+IN/BCcot3pd6+qIrn002n5Qu82N9fbeHJlXEqx9U9i6zSdCQXDrMi5mjmRHJh4mzHyLp1wOU9xyiqpmkuuteUPluDEK5FBjrbdR17GgdjFJx9Uvq3wTn1tyyo7rBc3gbk5BpJNeS4clU3udeOiJTklcm55bCeC5DQh0NzUB7QAA8Ho6qhCjVgUutir6wjmpCjM6PaRB6e/3rbNUMroPr42u2Kus/RRg/l3uLCfLKjV6yZkx1OBnnzWIvjxpgdpaBnUjd5aL1ENUap0O08W7SsrfxUFSAEdMhxZ7Ne+MSHln3lqBUtBlJ87NykdDzz+wUkLFLyykyiIJhqN+iCfz9tLxjj0l0tcn3Te0sb5LlmMjHIHfauK1dhoXh6KUWqSKM1I1wczSAUEz/Iytve+Zarxa1oQoj/hw7GfI/SuNBm7YoHANemZfwJPnRS2xXpo4ATqQ4FZQmA/ECXq4+p/vc0J+XA91a/I9FMqs4DiJcKczBmbX9OOEvGsue6I/dP8uEhLfvUafCe0CaO2VGumUejgivmA0f9l5F3Fp8a6Fs0CnSZWD87/7eN1PyzVKfW01vRRuAzziUqZsJ+YMSOfo7YClRQorzqAN1C3EGBp48AKQz78FNyyu9nzUQmVg75MTgHeP2yiEuVmZZEE2CHSd+eS0RrNqfXWxJBc61kwigzUV1uX4ZiA8imAYA1fXhP8RpqjdjU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(366016)(23010399003)(376014)(18002099003)(22082099003)(261022105027099003)(38350700014)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261009223027099003)(11063799006)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bmQxTk1qd2g2QXlaL3V2Q1hBdllxUlMrUWJCNHZsb1N5RWdjQ2o1cDBSNGlD?=
 =?utf-8?B?TnArWGo2cGd5cGJFLzNubWphbzVRWWZ2OVYzNkY5R1pvSXlhZm95cmoyMElr?=
 =?utf-8?B?WHZydzRRdG9WSFE4MWYrNnF5U1dqelV6NExqWGdPOFBtSXdKNlNjZjVmTTVl?=
 =?utf-8?B?TzIwdHdVMDlmcXIrdFlFTGxrTGVHR0hHVi84eG5IQjJJV1poR0I0SXBheW1T?=
 =?utf-8?B?TDlFcVlaWmREVWwxVzNUbHc3cngzTDU0SzZpRGk2Qmt1T2VaK2pwcFlYMzRS?=
 =?utf-8?B?WnJPNmo1dmZ3TGVlZTNGVTNqUU80QzRIU2hGWUFPMFhtMnY0QzV4dTFBMzNN?=
 =?utf-8?B?d3NXL2I4NnRxY080OWY4bkdlc1dJUm1NOWxlMVdSMHd4WUZwRHJSRmQ1bUFO?=
 =?utf-8?B?NWUrYXhQa2o1THVVVnJHNCtvcmdoR1VvUlFIanJsT29RTTk2VURpMG5oUlBH?=
 =?utf-8?B?ZDZTaUNiemloeXlvOGM2dW9INXJsQmwyTzA5MENOdTZ2WjJLaDE5T2syNDhh?=
 =?utf-8?B?RThnSGc4ZlJTdHRWUWMzU3I2UWVOdWJEZ0lhZ04yQi80S3lkSmFyWjZRclBV?=
 =?utf-8?B?eENGWlhQYXJnWit3KzY2a2ZuSkpzTXZzU1ZURDVNNCtmeG5saDdzc1BtbUJj?=
 =?utf-8?B?SzNmMFJrbDVMRGJNdTlRQTJ1eEpRbHNVYnNoZmptNHh2eVgrZXJDQ3N2UzQ0?=
 =?utf-8?B?NmJLa3p3TWltM0I4emdMYkFCWjRBQkF1a1hBd3lZMFJsL3pJVGkxU29ueE1r?=
 =?utf-8?B?MEhZMk9hbXVtbUlVWFJnQVp3blkzWVZsdi9rY21zRUxuZ1JyY2IwUUpHT0g5?=
 =?utf-8?B?V1M2eTZ5ZWZTVGlnY1RwMnU5QjJwNFJRbXFQUTAyQ1lSSllXd3BKeWVqdmZS?=
 =?utf-8?B?TVJ6SWNNZ3ZOWk5KcWJNb1ZXa3Y2M05mN1pESUZBcURHVDdJTGtOQkdNRHV3?=
 =?utf-8?B?Y2hDWUdROTNaUUtqSWREeTQyaU8wOGdHNzc4cS8wdHVKYm9tZnd1bGJQNk1S?=
 =?utf-8?B?eFZmNWtpNEFxWXhnKy9aVVdWQXNXWWhjN011WTduQlIzOWxuR3c1cnpLa1Ry?=
 =?utf-8?B?dWpYVUJGckgrY1dVYkk4bkdHUzZWVEVvKzFWc0xwVFI5NkVKL2o0bktsaytK?=
 =?utf-8?B?ZStVcTdRaWZxY2N3RWFyTC82Tkxkd3MwSis4OU9YTmVpY3hrMG9DVk53RGdI?=
 =?utf-8?B?bzRicmh4R3Zub0d3YXVXeURpVjFZZ0JDWkFna2t2eHFpQ3Y0d0ROdmdQemd0?=
 =?utf-8?B?L2VVeFdQM0dtaXBRajV5N0Z0RlR0VWtHWk9oWENrRjIxQXZpcTVGSzJwL3Bn?=
 =?utf-8?B?b3gyTWRZVDRoUkRLOHk1czZCMExrVkh3ZzcwMmx6b2YwSmN5bkdoTmwwQXd2?=
 =?utf-8?B?dGgxb3JLZVZWVUtha1dxczdzb3c4UlZCckkrZDAwYjZJMmNnRFZsLy9oM2VS?=
 =?utf-8?B?VWNSVS9lTmpMTDZWUTdadjVqcWErMlBUUGVyem1ucUhmQWpxRTh2REp0R3Uz?=
 =?utf-8?B?eVI3VndRSU9yb1RRN1ZHR1ZHVytuNHZMcGd6c2IvOHhWaWpONExjVU40ejJq?=
 =?utf-8?B?N0M3SVVYem5qWXdOM3I2VjBWQkd2bStxVFdvZGhHTTF0V09kQkx3aElEY3U4?=
 =?utf-8?B?bTNJUExPQkR3M0gvak0zZjM2TFFPeGJ0Uk83OXN0RFE2ejZzSkhRTWE3ZnBH?=
 =?utf-8?B?L1BQcXA4bzdCN1FsMm9uYllQNzZUNVlLLzBXUXJXc2lMQytEbzNDR2NwUzlT?=
 =?utf-8?B?dDVVRHZ4OWF2cFVKV0FORG1zUllQTURBdldiZ2w5cW1MUURydHpxNHV6Tk1l?=
 =?utf-8?B?UWVlVXNsaVVJVG1NWXRYMU9FcW9CNDFIRzV6WFFvWnFqS0lOS3lwNlBpUHR3?=
 =?utf-8?B?a1NQNmF5NFluUGZHcU1idDFjUEoxWS9xYy9wcnZDbnZmdURIN21ldjErUkRm?=
 =?utf-8?B?Mi9xYWY3UldTUVdXcUxnOENmWHUvcUtJaE5ySjU0a2FpdHpIY2tBQ2N0ZU85?=
 =?utf-8?B?UTFPQlBOdkxUczNBSnAzL3BxeHkxWEFmbElvdlVRM01XT2xvWTJaUmxMU1BG?=
 =?utf-8?B?UHAvSzFZRGpjR0NqbWRGckNiWFYyTXJ6bE03QUxXNnhCT3kwa01kUStNSmNo?=
 =?utf-8?B?czhEVmNPRDc5cDJQcG9yd0tUZkZWZkE1ZTZQckNScm83Q2JsOSsxR1RzYzhN?=
 =?utf-8?B?NFVKVnFXampMLzUwb2NhamdoaUhxcS8wSDZsMWVUUVpiK0hxdi9haGdXQkF1?=
 =?utf-8?B?SDlHNDlRbCtyOUY5eFVhbVdxbDNET2xVMndzcHVCMzZxcm5WcWdtb3hvTFFQ?=
 =?utf-8?B?Q21acFFiSWYxMmd3czNrQXNybWFPbm9TWUQ3NlVKOVdLOTJlQ2taVElwbW16?=
 =?utf-8?Q?e3cYXWoQ1IP/op/g=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02d21562-9edf-48c9-fcc8-08df5c20e4f8
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:34:06.0811
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pN2m0ulvpAenlnLfgSOsTglRYnn1X4K9LmraUTURqUdJJafsY0PeiBOLEx9OM3tY5ANBIy0ENqgSXCpIiqvm+jqeC6vGGcpbZwgfVjgyS4g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR06MB8368

max310x_delayed_stop_tx() ends a software-timed RS-485 envelope when
the transmit queue and the chip's TX FIFO are both empty. It tests
the queue, reads TXFIFOLVL over the bus, which can sleep, and only
then takes the port lock and arms the after-send hold. Data that
write() queues during the read is missed: start_tx() finds the
envelope in MAX310X_TX_SEND and only reschedules tx_work, the hold
expires, and RTS drops while the new data is still shifting out. The
tail of the write leaves through a disabled transceiver, and no
error counter moves.

Seen on a MAX14830 behind a slow SPI path with 20 ms of before-send
delay: 25-byte writes every 20 ms lost 1600 to 2200 bytes per port in
five minutes. The same traffic in RS-232 mode, where RTS does not
gate the transceiver, lost nothing.

Re-check the queue under the port lock before arming the hold. A
pending XON/XOFF character is not in the queue but still has to be
sent, so both checks count it as queued data.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index a70f6531ff4695612e9e039d29178f8131b588fa..171f88797ebf8a36e76ba94bc1e47a84f564cee8 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -871,10 +871,11 @@ static void max310x_delayed_stop_tx(struct uart_port *port)
 	/*
 	 * Data still queued for transmission defers the hold: a refill is
 	 * coming and the envelope is not over. Stopped output does not
-	 * count - it drains nowhere, and the envelope must end.
+	 * count - it drains nowhere, and the envelope must end. A pending
+	 * XON/XOFF character is sent even then.
 	 */
-	if (!kfifo_is_empty(&port->state->port.xmit_fifo) &&
-	    !uart_tx_stopped(port))
+	if (port->x_char || (!kfifo_is_empty(&port->state->port.xmit_fifo) &&
+			     !uart_tx_stopped(port)))
 		return;
 
 	/*
@@ -897,6 +898,15 @@ static void max310x_delayed_stop_tx(struct uart_port *port)
 	    READ_ONCE(one->tx_state) != MAX310X_TX_SEND)
 		return;
 
+	/*
+	 * Data or an XON/XOFF character queued while TXFIFOLVL was read:
+	 * start_tx() saw SEND and only rescheduled tx_work, so arming the
+	 * hold now would drop RTS under it.
+	 */
+	if (port->x_char || (!kfifo_is_empty(&port->state->port.xmit_fifo) &&
+			     !uart_tx_stopped(port)))
+		return;
+
 	if (!hrtimer_active(&one->tx_delay_tmr)) {
 		/*
 		 * Add one character for the byte still in the shift register -

-- 
2.47.3

