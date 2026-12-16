Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.110
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405397;
	b=mSyqs7yDEGIFh6bJJT+WZ95+4gH8SlAVpyzfQWoADkDxIBSwvRSJi2Efltw3FzL/KhYT
	 XFlxMfJ85OxVMVde7P+GOxAxcAtsLjYqLkkDVAbk/cNbCKky3Nlj+vegb4kgiNDqB8zpp
	 knIRhc+E3PTWz7Lx5CiePyGdOOVTBRt+syXvGp6K5f42iuTG9/NABZ0x4JTwlw/bAIrug
	 SKamu9SJiiD+DUCGeCFF3kPjQ7RWfEoJtDmHOE/l+nA97LzpYwPAPTZ/fluCxq1U9lSxm
	 Kkd6SLImqzx38+XSzSxwX7+uSpcQmxP1C5/Vaom16vUmylnakf5EgSm5h6uF43lL+lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405397;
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
	b=ewUFHYp4VQSLYSsoT2Jvv1Lp9sys/JB4xPRIIj94LIypGogNT1OZZ1jCAKy2WjNZInCq
	 cI/oAVRd751Dg3L5IA+MUrFkqdjOCr49PsKdlSYZdHpPoH5vP18t0yGbkTNP6Fv/kYVda
	 drpRYoD3kfibPkKJ3NzZZWSx6XuDSqNZEnPBAPbECxvE3B+U1uPg1gPZvSmaLwy5SMOdz
	 Ebgs7yTB8ZSsQy8O7aoAK69i6YFWa+w7KkEm6fby56H0Hc6Ml8NEgpa1DJzrHyaLbDYBD
	 lXAOCZFiGQpfV5wRC3q56tOIsN40fnB4HzAJJqgdxa32noSUqcmSHBuAsjspDzd7upA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=AGb21lin;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.110
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020110.outbound.protection.outlook.com [52.101.84.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3184D606A31D;
	Wed, 16 Dec 2026 07:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3184D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=AGb21lin
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qs4H2hw0SElugDboPXAW+npjuSwzcui5nwzwdKd9FuPDu65oUIkFcxxIoxkv3DTmxlMqxEjsEko5wzF1SKkBM4b3zM9NEHcNHqMeGH9cIbmn9QIfojApwGUk69ud0RCD6g3rlGcewlCb5dDLkXvAYoJqaDVqsGXOmutTa0FqzhGWcTkCW9rFvifCBCtWWEMotvYCuPKnXwm2yL6aNcOjIxwAwS2xpsWRkTWR9kUFS2JG165tqGtTVfy9uNvQabb8WlgxpILeWeZXfBYgO6Lr3ah7VE/svOKD/Y/8J0Ha6/OyxKF4Jd1TY8Lr7UOr++JlMnCVdF5cSlC9RN04CLAs5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WNQf5DSHhiEI9Mo+r9Wfw4/Byh1bMP83gyjyFKFprxU=;
 b=AMozU2iG0jNvKFqOHnlcVI2+uFan134iCRRA/8auTGZpr0SRfdFYN+ih0HlmkmdCCYQT63cposcnOfwvwGwE1eOu6UTOnPP/OACbUtm1XYKk3FMsVs7JF+3tVH/RQ+Ttkie0MY5enZqwNE40YPquvf55+jJ9SIY4zYmRGat+ihl3A6EenW5kbgNpUx57Vcc7c2IXA0WzmFFIq2Pd91CBf0M/sDdi1CgPljRnUokv2PTX+3I4c18Jk53053JO5jOz3SO69h9xCP50EWaxH3mIDFncOxaWJT7lHabCQr6z2SMx4ja+Q68BIPGfpFu6lFPgkeo0b57AatlLqGjd4yf4Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WNQf5DSHhiEI9Mo+r9Wfw4/Byh1bMP83gyjyFKFprxU=;
 b=AGb21linFzj00gTjMI93XdhTj8O/ygWPyd12EGY3nQkTbAnOifh+Jd7IMD4agIy37zzxGPA/6tsdNN2lIIQuQPIn/xw3fT2C/rS0bg6J1HhXk65HwWRkz0yDAbuyfMi6xgb9aqKfOXKC2yxTuk+hTQ5PW5s5B4YwQQ5djsznwYmj1IHGAU0xbJmQf2o9Q5mqxpZxYhoFIGNP+fCzHPRdnXVrRBhpDVb7MloDvxs88vcqsubPaP019A+PGBKpwLCpS4D9vfcxLyqS4jPelpzbr1pFnll3fgXm9oFNPlczsWaqemAEKai5ndFe3mtooXFE+3Uv8TBxGrUH/I0C7yQfdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AM9PR06MB7970.eurprd06.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 07:16:31 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 07:16:31 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Wed, 16 Dec 2026 07:16:21 +0000
Subject: [PATCH v3 2/5] serial: max310x: re-check the TX queue before the
 after-send hold
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-max310x-tx-fixes-v3-2-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
In-Reply-To: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405389; l=2756;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=8ivuaLxl8Qduw/8Br25RlSElhJVxSYyH3vBKf8JLeN0=;
 b=FBiO6au8pcH8SSMUQBiBDooQBYhqtI5V85abbSFq6cf8+LT9p1kyo5LT6B5RGyONjfo1NGgFS
 xieI/xuxgzEBXexBH+J3UqCEFVa66v1YjLaTnmTI0GXc5djezQ1eot4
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AM9PR06MB7970:EE_
X-MS-PublicTrafficType: Email
client-request-id: 18776aa8-8f28-4a9b-9d92-a8da964d269a
request-id: b827e3fa-053f-46d3-b258-08df5b448243
X-MS-Office365-Filtering-Correlation-Id: b827e3fa-053f-46d3-b258-08df5b448243
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|52116014|366016|23010399003|18002099003|22082099003|38350700014|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261026121527099003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ji4Y6x47SECYjPROAWEzH0PRBmeARHspH2tgQDa6v8pEnJKFuxitbylsgxe1K26xfM9UenhYfU8ONLC/Le6O6LYPE0Zr1cfYtR1GW/8r8Tih1RxgrJROd8To3rHwNCvGPuz51iyn2bilvprqVupimIed6xLE12MiXiUkDx4M9EkRjZhWjcG4SsZNruim9SyZorJ7gnCfeN3BlSzZeO0T7+P1KL4Y7TyPWc4m1Xc+9UNLqPd0WSuZJYba+Xm5Kn+YZQPx8sYrdtvhTt1IiksUTU3YDOzXGeCq7N2jPDmgYYvkVdl5K5L5sJbvQEtmwDi9LI69IY0oc5K0QOR6hFJtEpOkLfHoI/v5szQQ7GsBo/Kc9RbKgWeCFWHyTtJtqgEFQ2t4uCdLf+XepsdFPoWJQ2ny+zk13ROSeV/ZKI1rn2xCXcuKvTlm8t3PUqTt47+0gMxX1Q73jLYkDObpQ0jN6BW8kxaT70Jvlot9P0ghaTBYLkQMpcGDwRcfMdL6aC+Y/Nj3plaQ4do76WDFRKtEKM23unNElO993kwPFkdnU8M8FbpI+1vsjU7EqQl7YOjv6nr30FvEjXPxCOtvxfW9U4xQuZ7y9nl/nx5U5+JJ+iPrWaMssPpdZKkAeuKPZpPv2HqjESQWGrngeSONhxFP2k9f0wcoMNW03MCpMa49TSa/jFiccfluy/dLem9i5UU1jMLpPW/NwSvqlsLSfNpnFf1PpNpi9Nz+q75A0m71LD4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261026121527099003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TE1tWHczRm5Ia0xTbEVhYkZlazJyMWxkNUI3L1ZRRlBxd0pyNkNBb1AzcERh?=
 =?utf-8?B?VXB0TklENnF6Y3llbko2RGFmd0g2SElpdG5PSUVHbWpRamRnQUFkdjJudXBL?=
 =?utf-8?B?UDFRMGdwWnJIZ2N3cFVianBORUV5amo5V0lJMDUvYkpRYUFLYWRiblA1R2Qy?=
 =?utf-8?B?OGFDWk9jaG5lT200SVU3WDZmU1RKeXgxMER0NFFJd2ducHRyYUNVUlJiQmVx?=
 =?utf-8?B?akJaa0lrcTR5Tk9ma3lxSWY4Q3NLVks4MGRnbnFEbDRlMVNrb2xmTXZzYkZj?=
 =?utf-8?B?d2hheGkrWUV0SUxud01QdTNZUWhpdkpDUDVpZis5VVVJcXh3eHIweTQxZDQ1?=
 =?utf-8?B?MzZjeE9WdTZuMWxnb3VXT2g5cDBURWZkYVhXRVQvU2s5RTM0SHZvb0Q1bFdp?=
 =?utf-8?B?NmppY291UStVWVY2ODdhWnpRMDRNYlIzMHBmTmp4T2M3S3ZIV0FPRkQvMHA5?=
 =?utf-8?B?SVprd2Y3aDBwTEZXVllURXhzTlVNVDhleXJEWXc2VWhJTDRoSDFyWldsc0hi?=
 =?utf-8?B?MkZZYUg0YW9CZmFtRzg5cXAvWmlYZTcrUE1YcmNxNmtkQmN6S0tBc2xVR0tY?=
 =?utf-8?B?a1dKaFgvWXZyM3h5QnB1T2E3c3JjM1BVVUkyYXlhME5yQjBhVTVqQkJYalBp?=
 =?utf-8?B?WHpUOXFZbFNrUDFmekludmk2TnZkL3dnTkV6L3NOVmppY05wMDlkVVNST0R5?=
 =?utf-8?B?aFpLb29uVnNQSUp4cGM4MHVScnhnMFBwOHpGWkNMcEpRWXVFczQ3TWNpdWE5?=
 =?utf-8?B?YS9VZXJPakF0NW1KaUl5ekNpaHQzdGZkc28vMWtDREI0dU1jaWx4UTg0N1Vh?=
 =?utf-8?B?K0NPWFQrRHpENE1BV29OVHFyMm04ajhaYm11V1ZBeEZuNlhadGlpYm1VVjZ5?=
 =?utf-8?B?NlZhaWV5SWlwYUZIMjJkdzhqa1UxSlBnd1NOellxbFNtejVYeVV0M2xOR3I5?=
 =?utf-8?B?VkE1OFFNMUlCd3AvVjdXcmVIZThmcnhNU0Vzd3B0SE9ycnZ2cEtoOGlvc3R6?=
 =?utf-8?B?WXkwSjJodHJsM1p4SXpCWHU1azNMUzAvYXhoaVZieHhTRWFndGcxL3FIR1h0?=
 =?utf-8?B?OHoxZ2IyVG13Tk1NTWYrMWFtVmpaajRUb1FPNUtodXZZQW0wSHE2MmJKYTVI?=
 =?utf-8?B?Wm1UOVNEZjM3OFVwZmFyL0VLcXB1a3EwSk15M3ZkaUwwMGtwQ3gwVnAvSld1?=
 =?utf-8?B?Y29BZ0E2Zk11TEw5TkZ6R09Hd2FhS1BHb3R1RkxmNVk0cVB3UUU5V3drS2Fa?=
 =?utf-8?B?cS9rZUxNWUtPbW5PdFlUajJaMkF1N1Vab3h1UXgvR080aU1STHVodHhObTcr?=
 =?utf-8?B?SnRIUnRtdjRQaXZ3NFBObWhTS0JDY1FJQUhaSldFekN6QytXWnluVjZDeFZM?=
 =?utf-8?B?VTVkR1FMKzIwM3ZDaURkRmgrUk1ZNXpvaU80YW1iYVcrK0pjTDFyUis5aVNJ?=
 =?utf-8?B?dysrTEFZQ3pJZlJ5eHkySnRGbEFNUlRLUVAzNkExVVZiRmtpakl1ZXZiVjBs?=
 =?utf-8?B?SCtrL211RVJJWUJsVDc0bnhrbkxHWDF2Y1ZOMm5GOHFLUWptMnkzWDRHQSt2?=
 =?utf-8?B?USsyZm9aSmt6YmdOZWdKNFNjMDBjMUFzNldwWkRGSEpnbjY5SVRjUWRldVAz?=
 =?utf-8?B?U1BUekxydklpei9aSDUzeWtnY0grNG1ab3VTOVFXNWR0SVlWMFBSWlFhU052?=
 =?utf-8?B?N2lrcjFvNWRYMGwrdndZSGg2VUdid1lKYllaV3BSdno5NnVUM25UQlA4OHNP?=
 =?utf-8?B?bUZjdGhNRGJPYXpHUUpRRDk1YndpS29hWnU3TXRwOU5pa3AwNnhsVTJveDBs?=
 =?utf-8?B?U09lZ2t1Z1N6SjFUQW1tRStsd3BhZlVpem5KZElYK3A4TnRNcUgrMlVzMW45?=
 =?utf-8?B?WnJhRjdYUm85MlZWZUlrcXBWVHlCV0NLQ2ZzcU9NSFMvRGc4aHVCeGEyS3pP?=
 =?utf-8?B?NXhONmF2eEFqNXdleXVrWHlLUTY5UjJmS2s4bVMxQ2JZMTFVNTZkNVU4alY5?=
 =?utf-8?B?NmxyenZxTWlUdE5xU1V2Y1phZ0d2c2lpblBsZitkNUtqMXJLU2pYKytEMFdo?=
 =?utf-8?B?UkdVZ016OEhRbHRYQlhhYmhKMGhiQ0FWcmU1YkR4Um1OdmZLd243NjhFcHQy?=
 =?utf-8?B?NXBITE9IaGxjYW16RHJxWDYyMGd0UlY3QWs5dWNUK2grSy96YXd5S2orQWVF?=
 =?utf-8?B?bTQ2LzlyV0FGMzlseGdyOTg5UmRpaGRDcytGRjBzV1hqbG55TWRjZGNJeFFm?=
 =?utf-8?B?MlY1SEVxbnBlcEJZUzkzbFV4VktjY1hRaFVXWDRPVEJsSWdVeVR4L2JMaWF4?=
 =?utf-8?B?MjFlYUNIeTVvbjlabU91cWpaRURrSkJmMUhraVNndk1aQUZlQ0tOYlR0Ry9o?=
 =?utf-8?Q?7CBUIdxnvzhgcUtA=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b827e3fa-053f-46d3-b258-08df5b448243
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:16:31.1745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FjgcmefWgOuv12+mSfgjxFukwf1Mnth6CH+JhQ4IpkSIidxXsxe44OJbgzKRCp24jnSqRF9G6bHXkDtJKK++u/je+BYOGSfEdSF39IZdVKc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR06MB7970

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

