Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547058;
	b=fmXOkbYi6aPHRnHURDD4FTZmq2NmqETJ36735finp1U/8G1x6otPlSYv74Z8Z8iodHq7
	 Zag0kjw9BqM/xWoaoHIeQ5Ar74v16XRvg5dHS9KOI2FoVP15xpdz8X+dlZ7UrgrJHp7Bz
	 7cOw9SNTQbHiObgphDYtFmtF87/6/1cMwg96DsmHByleUj7aKVCM7llhQcY0FD2G3Wbel
	 hLlbkZTcKX2akQZUfIh8CdJEVmx9ygAS7OeP6FuvWXoCwBCyI092Up6Ax89Iu/u43FLdJ
	 aUmZNe8iqlHp1+URBzWj38sjA1iUD/YEKrN3Tgpp8JqxqN7ulZkoGtQLcJIkhNP0/Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547058;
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
	bh=pFjH6fO1Vo/icdFYW3xl76k1ZQXS/Nq/nbhIcgriXCc=;
	b=ojjdBLL+NDwBaahggJuhKK++xB3y3YbFf8U/V4ezmZvC9WjDkLr9MRyAAJZ0Wum9l6VX
	 zNlq1OlApZBYCUl/Q5bd5MZg7Yae3xHXpF9P7IpRKb0QfeOCEpqPpA8mt/DLpI5Gqah/c
	 Fur6c/GapLZOdImElF45hjkeKpjMopcuGlSmlpj1aTStcvUKWeYO65QHZZurwdVPfMDL4
	 LbmtPiJD3CrIzyyl0ibGIdBVTz09MKzaJCHQv/lppfWEE7142gsG8tKMsZOIFMI+u0GI+
	 fW4FTql/XoErs+isEhIRt+DR/+ko6rSLglrRRyp1FqR5xpzt+0tPfWZjYZz2BAT0Aig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Low9LdqT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.100
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021100.outbound.protection.outlook.com [52.101.65.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C209606A337;
	Sun,  6 Dec 2026 08:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C209606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Low9LdqT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LXgGBSEFMU2e1W1EwDO4PapdlS0ufocxT1dmaHVsBNPqixnf+LILokEQx3/mjpBwnPMUiCz1/XT3bttAplICkLTjlUFkS9keLK81ZxtrwREE/YfNJ7O0QMqr1AUrzJLmZugQ4yybIYsPuDCbpEcE9GiI/QY5uzL5qHaSGLUZXPB5zNSrofMunr54kEsOHjJyANnJb5yoZnv+eKcBIOVDuOGb2ZZEFfzYzBUgTFgDCUdqAYNZ1sJtv9lnOwirlWkZTX1F7hhwO0+JlJC6WfCYXSlaX6uSa8tvNxB4QQmW0RMrkVtrCyJpGEKF9qOe9fubZblbOoyMgSDMNNOekbJE8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pFjH6fO1Vo/icdFYW3xl76k1ZQXS/Nq/nbhIcgriXCc=;
 b=dMsDZoFYA0dCiUMgfv+iZxizmcVIpMs6OrLDPkL9+cb1kNT7JWVD5OSmATssNoEBUV+h9E95DjKFa9fVAp54/HuQKDxHmlimS0TNq0Gn+UEewJAtlJ6MbgLfegUHE0psbcpJxfXaVYxBzfqwVMl71c4tJFUM+dzeL3ROTkKu0tlO4BRd4HupMXau+jOSIh9LKeE6TYwlFOU7qPmsSDAzVXA1BLTCFHjothocYoBJnmkKEn4bU7HWqgACd633k5pHJrXjg0rASmXSpfBZrY8YlnVohmk2phi6LWbU7o9XZpeFSvc2GJq8BWDymjttIKROf75zENA8I9iL3gsrXuIBVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pFjH6fO1Vo/icdFYW3xl76k1ZQXS/Nq/nbhIcgriXCc=;
 b=Low9LdqTvhaU03MXJcJn9kM0n5ntRkJys42v9vn9Y6leZdYkWoPgdgrZScNr6lfeWV3gFwRzDOcogbxu9q26jFHyEASovQSKxTP8dNaw5YsjYLOL1aOgFaLY4e9qV7rK9cktFxGm93Xd79URV1nLj/EJbha58x5crmK8nGMVmBxZ7fCT3LbB/La02fkH3XyuukwE/Cx6pGP1oQtt7aBnatz7ae/9norwkhQrdU9t0F6vilaCq/FBvO4+fGPKc7pTDike8SwV/Pm7TsajacnhmrIUkSHcKnKhcgNugAYm/iP/CGxKlniLP8SiH7MtmXoup6y3VZj57JmNGfIzgOjEtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by DBAPR06MB6664.eurprd06.prod.outlook.com with HTTP
 via P2P; Sun, 6 Dec 2026 08:50:47 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%5]) with mapi id 15.21.0662.004; Sun, 6 Dec 2026
 08:50:47 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Subject: [PATCH RESEND v2 0/3] serial: core: add transceiver interface
 select GPIO
Date: Sun, 06 Dec 2026 08:50:35 +0000
Message-Id: <20261206-serial-rs485-mode-gpio-v2-0-b9ea0dc2af3a@vaisala.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANshFWsC/3XNPQ/CIBAG4L/SMIuB6wfFycGuDjoaB2hpS9KWB
 gzRNP3vIg7GoeN7995zC3LKauXQIVmQVV47baYQYJeguhdTp7BuQkZAoKCEcvzpiwFbl5U5Hk2
 jcDdrgxUrpGQgixYoCsezVa1+RviGLtW1Op/QPcx77R7GvuI/T+P2SwPdoj3FBJekYZJwkjY8P
 XqhnRjEvjZjRD38IEryTQgCRICpPM3KkkP7D63r+gaNRXcRDwEAAA==
X-Change-ID: 20261019-serial-rs485-mode-gpio-e76bb72b6f21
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796547046; l=3625;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=xwt3lbUhGoXGt+TLGHS4sKtJGq/NXp8U6nkNGy34A40=;
 b=D/7WgW6CVsZK1HjBryHL+9UY7crD0iIUWiyIxMKhioJW04OVcF28NhlOkHJWELM0WVNxMQuf/
 p9nYQnYKD94DkCoMKwG6xuMdFgoUrcGJ1MVmhyBQech1z2dOh2pBGA8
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|DBAPR06MB6664:EE_
X-MS-PublicTrafficType: Email
client-request-id: fb8a3dd1-d814-4c57-bb46-0a43bb207272
request-id: 2365b308-3e6c-45bc-93aa-08df53760576
X-MS-Office365-Filtering-Correlation-Id: 2365b308-3e6c-45bc-93aa-08df53760576
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|52116014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|3023799007|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	e/wICDBHBWUqx9kFyo8Fbp4fTdQaGtUBXesrC/QhyzrvwiCPAFgLjWaWCAM0/e+ubre9YsIR24d3uLrLShAHW00tfUuKFiK9SRpzFl7hKYr/b7fdPIQPVXueFTC9/2okPM2JzJVZ4pLlwzdDZPwl2X/YMdaNby8wBiPAR3Djzfwdgif/kbtb9rJWHKgrpQX58dA1zw3xBqMjMvq1liToyQ9/i++U0mZwXKSl6hw5dBzG4u/Kw3oZ+p/PySHm7Gqnqs2hXBQrnos7DaVrUKKkDRTecDIB3zbuLHTVJ69oMUXb6M2vSIZYzHdKLZEkkZeSjtSYuDJ4rCwWyE1vt0IaghM6YmjpmgwXrRKDgTBftfxHq4ks044i0uzRxfNmO6WhM3ZPZX+o9qidKmcMAYA2j3jKty9ZByjHhV3l/viPFSw5T8sMHfXnVcYftXRTbVVcRQVZI7rdivrMi9fNR9otEk4lYOnwPB8vgFmxpsoe0EBKk0Ae7t0gdt7FmLN5ecPOQnE5RV6W9zHveV832hAa57PwJLGuxyZNh5CtvxmBoZGuCPguS/g2Fxnh1HR9RCxJhvrjZuz7Rq/FgYNwENudfpFK/rdRQug17WM6eq4JJ3jyv2sf81DRGR2/7nC7o4x3c+HEJ1jDP7KU5z9RwhliUCXBQQiHAmTATv8p9bMjnT8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(52116014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MGhES0tOVXdTQ2J6MXFCRjBDNXViUk8zQW5NcDdOcE9oNFFveUZUSDQ4Tnd0?=
 =?utf-8?B?UGI2NmRoakZldHhlYUJScVlHUldDOXJOa2VBdllDcW5MeFRnaDFWcW5kMHIy?=
 =?utf-8?B?TWR1aVpRTzFNQWZuU1V6VU9qck9wL1U0V0ppTEMvem5mSlVEZUFhRGZNNHV6?=
 =?utf-8?B?M2JISjg4V2VtRVd0RmFmZVMrTDlCcGE1SEtTMnRZeDlvTGV0MFRvajl1QktK?=
 =?utf-8?B?NU44R2JrWWY1dFIyT3dSTThZUjN1M05vc3AxS2hEdWkxemo4aWVZc0trZnRJ?=
 =?utf-8?B?cE5WMmgyMjVXK1dma3BKOTRON0xOUUwzNjlXVEJCVGovZHlxZ3pmWW83OWVE?=
 =?utf-8?B?TTZBYmNTbzYvRGVyclhRTHBZbTFGNlFEa1VxMVA0STBOWjgyaHMrQTB2cHFG?=
 =?utf-8?B?WW9hTFljcDNOd1hTcVpJQTVnKzFoR3J2djJUUzQ3azA4WFVrTTJob2VMaGRw?=
 =?utf-8?B?ZzZXdzh2UE56TWtra2hsU0RRWXdDb0FWRTRrNWVYendGTDN4UnJ1cTRwcHgx?=
 =?utf-8?B?cjNpOFVhbmNPS3hSUXVENVN6ZGRHbFpGdUNJWm1qTGNybFJtcmNkQzZWcWJj?=
 =?utf-8?B?Zm4zaWI1SFBxbXVVUkNLbElEQldyeHZ1dXF4VUwvV2gwSzlFV1VBeWY4K1pz?=
 =?utf-8?B?TTdJRjI5RVBnL2FpZldRWXE4NlVXYXVLTS9uY3B2VUFIWGdnanRPck5FVm9Y?=
 =?utf-8?B?dlhCK1llN041ZzJkSzlzMXRURkk3Y2txWjZndWZzL3ErbzhYa0RPY3J2RUNT?=
 =?utf-8?B?S3FoeExHTUc4MXVwSG5FMFdYRndJOVZwQ1VJMGg3dW9Rd0xaSStOdVNBK25q?=
 =?utf-8?B?WmxWZHU5c1owZ0hSQ0JGZmFNS0x6M1hwdWpFSk1JdTE2UzdKZURWL2hVMlYx?=
 =?utf-8?B?S0tzS2NGUEx2SEtwQU5lWlZoN2Q2b1BxVFlReUhtZ1VOd2dXcFlsOTRoTE4r?=
 =?utf-8?B?QTNoNUtXdWY3cnFhTEptOEN0djVZQU9kQUp6dDZxcW9MNHY5QTdtYTIwSmhP?=
 =?utf-8?B?bW8yNVJVc09kNXJVTVFMcGpxYVNBeW9mcUF3NVVoTS9jZlU5QUZqTHBpQy8z?=
 =?utf-8?B?N3FBQXA1NllFYVBGSDVOMlpNamc1RWJLSkdEdEs2V1BXSHo0Z3VyaFpoamo3?=
 =?utf-8?B?Y3ZXb2NKQm5HN2YzMzZIOUlyTjNRMnM3S3hLT2gwejQ3VXJhQmI5VXBGWkM1?=
 =?utf-8?B?aWkxR0RpUHA5c1AzWkszS3VPcmd2N2RlSTRXL0llWU9IazdwUTdpZU9OYzdx?=
 =?utf-8?B?VEx4OCtEd2dXRnlITWVDb252K2tNeUJGVVlrZkM5NHE3Y1p1SmliVlZIcDJB?=
 =?utf-8?B?VzlhRlNUWCsyRnM5M0tCVVA4dFdRM3QrNmNnWUpGSzJ0ankxKzBGeHE1Sk5u?=
 =?utf-8?B?M0Q3YW43eGs2RUhmMDZPT3I1YmFRUjBJZHpFTnF6Vm5VU0w3UldQcGo1UHNX?=
 =?utf-8?B?LzRiam1uSmFKekJkUGJrUG44UitFMjZQbnRMa2VYMnFRM3lPUjdpRlVsc2Nm?=
 =?utf-8?B?ajVjSWlxMS9CNWdRVXlSclpjSUpScW5EejhWSlR3bTRtRTBTZ0ZoSlhkQUFQ?=
 =?utf-8?B?aWhjQ2FuMkJhakFNSnhnZjdoWEpwclcvaC96ckp0anFVSkhJTTZaRll3TldL?=
 =?utf-8?B?Kzl6ZlNpZlJxQ0tycHB3MjVTUmJ4VWMxMlkrdTkrR0wxSWVtdXhpcmJVUGtJ?=
 =?utf-8?B?b0piaHBRR2YvM0t1MVM3S3BRdC9GQVhtbG9hNnliM08wWUhETzFPL1Q1eHEv?=
 =?utf-8?B?SlpsbXFoK205bW5XZGJmVWxrSldGNWpqYUpBSDY5enVPczZwR01SbmE3MFdl?=
 =?utf-8?B?MXZMeFB1YmZmMWZRK0UvazBtMGdTc2NJY05vdmo2bVZWVHR5L0luUjF3amQx?=
 =?utf-8?B?Vkl0Z0l0QW0yWUs5TklEc09Xa0dPT0pwdk5OL1JmS1dHM3VHSmlWblkyZDVo?=
 =?utf-8?B?cTlBbXdjQnU0K0orRHFUekJCVlE3bWhWTnVTTG10U1ZRTWRtNHhRY1JrZFBO?=
 =?utf-8?B?aFhDSm1MMzBMLzRPbFl2YlY2MHlRK2ZIdGxvWlIzMllHSENVTXRFUnBhV1Zj?=
 =?utf-8?B?TnlDZjdyTU91cmFqTWhyUWRDMk8yUGlIbHdGTFNXdDdsbFRxMEREOUl2NXI1?=
 =?utf-8?B?end1WjZKSTBVRm84aW96Rm84TXMwZTJIY1RpTkhyb3VVb1VBNjZ4T0tGMGov?=
 =?utf-8?B?bWFKaVNiY2NvcE9YTEdTQ25wNllTK08wemhveEpXaThUNXNlTmozaWdabE1R?=
 =?utf-8?B?OVVVbjREbDR2T2ZIbnZ5WGRiV00rRm03c3dGTGdETmQ5RmM1NTQ0VCsyRy9R?=
 =?utf-8?B?aG1OUUllUzVBQmNWMGlLZVIwZjVIaCtZSHlnalRCQ3g1K3A5WGRYaDJ3QW1m?=
 =?utf-8?Q?xmspEqBuq2prIHZM=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2365b308-3e6c-45bc-93aa-08df53760576
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:50:47.3828
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qDvqMpfXMGLGxf6KNLjtELh3Vb5Bxc9UyXAGiArNO1zYqqZ4R92ceDYTC/YoCUO1SBDccUNBvnDlFbQrqvcc9qBqGLGRdegekeMUqj/Ec3c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR06MB6664

Multiprotocol transceivers such as the LTC2873 provide an RS485
interface and an alternative interface, typically RS232, on the same
bus pins and choose between them with an interface select input. Add
an optional rs485-select-gpios property next to the existing
rs485-term-gpios and rs485-rx-during-tx-gpios, and let the serial core
drive it from the RS485 configuration state, so that every UART driver
using uart_get_rs485_mode() supports such transceivers without driver
changes.

Patch 1 is new in v2 and fixes a pre-existing problem the review
found: the RS485 GPIO descriptors stored in struct uart_port were
never cleared, so a port that outlives its device, as the 8250 ports
do, kept descriptors of lines devres had already released. The select
GPIO would have made that worse, since it is driven whenever RS485 is
reconfigured, not only while RS485 is enabled.

Tested on an i.MX6SX UART and on a MAX14830 channel, each wired to an
LTC2873, by observing the bus line while switching RS485 on and off
with TIOCSRS485, across probe, unbind and rebind of both drivers.

Tool use: Claude Code (Anthropic) was used throughout. It drafted the
code and the commit messages, reviewed the series against the serial
core and the 8250 port lifetime, and prepared the v2 changes from the
review findings. I decided the design, in particular that the select
line keeps its strapped level until the port is configured, reviewed
every change against the code, and ran the hardware tests. The code
and the messages are mine to defend.

Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
Resend of v2, unchanged. The serial core patches have had no review
since it was posted on 2026-11-05; it still applies to tty-next. Only
Hugo Villeneuve's address in Cc is updated.
Link to the first posting: https://lore.kernel.org/r/20261105-serial-rs485-mode-gpio-v2-0-027e5348892f@vaisala.com

Changes in v2:
- New patch 1: forget the RS485 GPIO descriptors when a port is
  removed, on entry to uart_get_rs485_mode() and on its error paths,
  so a port never carries descriptors of a device it no longer belongs
  to.
- Request the select GPIO without changing its state and make it an
  output at the level it already has, or inactive when that level
  cannot be read back, as on output-only GPIO controllers, so the
  transceiver keeps the interface it was strapped for until
  uart_rs485_config() has placed RTS at its RS485 idle level; forget
  the descriptor if the request fails.
- Commit message of the select patch explains the ordering of the GPIO
  against the driver callback and why the select line, unlike the
  termination and RX-during-TX lines, must not be driven at request
  time.
- Rebased onto v7.4-rc1; Rob's Reviewed-by added to the binding, which
  is unchanged.
- Link to v1: https://lore.kernel.org/r/20261021-serial-rs485-mode-gpio-v1-0-80d7b0903d93@vaisala.com

---
Tapio Reijonen (3):
      serial: core: Forget the RS485 GPIO descriptors when a port is removed
      dt-bindings: serial: rs485: Add transceiver interface select GPIO
      serial: core: Drive the transceiver interface select GPIO

 .../devicetree/bindings/serial/rs485.yaml          |  8 +++
 drivers/tty/serial/serial_core.c                   | 73 ++++++++++++++++++++--
 include/linux/serial_core.h                        |  1 +
 3 files changed, 77 insertions(+), 5 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261019-serial-rs485-mode-gpio-e76bb72b6f21

Best regards,
-- 
Tapio Reijonen <tapio.reijonen@vaisala.com>

