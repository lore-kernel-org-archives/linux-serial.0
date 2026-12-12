Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797054727;
	b=TCAoL1cNGXfJruqsmRp3N9UE0wT5trosVsPq4g2jN5oH+agk2yt71XtJIbfhCZKfHUiU
	 41Ox0Bj8CPQXAOVq2rYRn0F4ZCnYiP2cP6ZRjo7CT4/TbLEKZNPk2t3LUtV7CNGBk2j5j
	 82ruFjlmAtqwhZb4+QAIMbC76zkJboAUifn9jr9adSMVMrDxYvvh7HPJndVXygl5xB+vk
	 t031fSq74Bff/nZo926XnWMT14hsyGJhLin23lngRCWei0JWJE6MH/vteClBWR/jb5/d/
	 Fc9y4ekFj9SS/zmjjKOdubHFC+IYVcDRkVYvKSGL/W8hgzZzLoPNzlUX5B4e0Fw2agw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054727;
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
	bh=c49Bn4+yGC5Ggcpv+Du5DdOBHiOolNVhCToNNLsfWuk=;
	b=waHRFsko3+AyXBlfMEFMyv0RmU/OSEE+mnT+NdiVjwDKziUQ6cR0VYVzkEx1spVoYQ0q
	 A9W6dBV3jhff1CNbbiC7jE5AGhysRPkNW2nq9rdBn3cZPBwI77lLKkrU8NgQyXnEewS3s
	 znsQhIeNyGvMdyoY3w/8BDShIufIwmc5lF6/e2EEIawODHSLVFWAapZXYNT7X0gdfnuDA
	 Rp67Ll7D0uM2BAO9nIqKd70e/TCNipR0XRTnmDkHRGTrPnNjBIeBnXB3i3Oisx4bcyPUK
	 zFwkXg5nUzJDT0O+s89Wmllj7R9zUO654Id3fOAOaP3GJNqpEbvJe99qw13+RuaY/Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=086leZ7N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.109
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021109.outbound.protection.outlook.com [52.101.70.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3315606A31A;
	Sat, 12 Dec 2026 05:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3315606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=086leZ7N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hN6+xXjAIm7W9thjVKKgVNI7CejxlMlzhZz4M4kjRG0UEr0I6Wv7vpvFsBSP4RmoJjlkkTbVKuDAL2xw2qFZSExIY1OSFmSds7XfC5LuyR01Kq9jY37oZFZAQfLsYtVE1/Gy2hnwhjA67uNQDZbTJsykjbnuWIi03HXQlxqb9c+rv6Dh8Hlf2sMYr34caHBrRbl4P1KqDOjdrCQu51RvOMDcG3dsTHH94uf0jybOiNMl97NXBS6wf4Z6pjyLS/HCbvPykyq49DI71J0FVaQF28W1L1nyoXca9WojOdkZ4mLrS2f9CwFC+eG/6tWGHzpcQXtC3lwZlDgytv22kCjtFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c49Bn4+yGC5Ggcpv+Du5DdOBHiOolNVhCToNNLsfWuk=;
 b=MdQc4pG2US7+fnGVHq5K4bpKIfANfX5Biz+ilvzUWTnEs3g4hovcsAwA4t1TRZJEjOe9+ZPu9b9f2bs9GTRZAQECP34fi55s3tA2+lLPdzsL96NQNNIXiVRFamSiKgcSCnClYWy+JDJ04wJamcze2pdRaARsUuHINz47xcjraYkga6RlmfXqWdK+9RyXV91gOGDAXU1dZMw3Vqowl8nuYg5wsHDAq5Zs94ajwB3p9/S6LmDFoaIYG734aLtH/yUmO4T6qHC3Pmu3dqX9RAtDjgFAGTnjICrRrf8QLlITZz3VKKhW4Hm7/dnmx3sqy40xxgnsmQA7GPtdYJhPTZ+0zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c49Bn4+yGC5Ggcpv+Du5DdOBHiOolNVhCToNNLsfWuk=;
 b=086leZ7N18uky6DZ9/0m9OvOrOnxqtpg7OX/SB0DLXlGPr3IvcqHTkLYicXvoEFZBiSf+WfL+ohcld8vI6GcNWKae8LM+FG62GkT0YT008M4WhEMnpoSW66x0R6o7IVyRCrzpY9KRLMr+mknlu/ArYgE3qqi98IsQm7pr1LrZONliZJ2/Ed9/V4BfK57l+lT+SLIFEAqmOs9C68UHx9bFF2Qd6gIYaIVVPdWTbBmla6ZPPhKV5DEmJ7ae9NNxZiw6bivC9foAfOR1EBLa/8rgZEuh1+B/GDJpmRqxL4jncl5kPVIy1O3c04Ke/trGTEB0EYj23ZdwYlLSwdfSO6a5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AS8PR06MB7174.eurprd06.prod.outlook.com with HTTP
 via P2P; Sat, 12 Dec 2026 05:52:00 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 05:51:59 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Sat, 12 Dec 2026 05:51:51 +0000
Subject: [PATCH v2 2/3] serial: max310x: unwind only the registered ports
 when probe fails
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-max310x-teardown-fixes-v2-2-32c637efcc40@vaisala.com>
References: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
In-Reply-To: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>, 
 Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, stable@vger.kernel.org, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797054718; l=4320;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=u0xBkPhObjNE7po5bQqzfu7iD9Cc/ilF/FULKtpAFkw=;
 b=fgVSO9SpQW9t2/pjrMQ8MZjATsaadn3LCYt87LxFtsYS8v2/LVsBYiyIcQ+lcPxKgwUkRKf2M
 qdfSrjKQFWxDQjWWLNMFJMcJwJLowOOqCg4X7A2mduCJsEGVI2tNHA+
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AS8PR06MB7174:EE_
X-MS-PublicTrafficType: Email
client-request-id: ddf02d75-899e-41ff-a8eb-6745905f0a77
request-id: b2346ae3-43d5-48ba-8740-08df581409dd
X-MS-Office365-Filtering-Correlation-Id: b2346ae3-43d5-48ba-8740-08df581409dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	O0oAAwE6SGeNv+xQg/KnZHhT1pAIjf5MsJbHzoTqhs5ceY/yIM+7nnQiaNS9IqCVngglI0Zer1qUQCgQK5sQTLXCGfy0SLQ9YHjHT33GtZFzG60EIIwauJoEMpWcmHM1naVEe2h3U7cldmAlaY7i9eOQkEI8RVDLzhKUNixCsWyA6JxIWAeQSS2yEkd2aUR4cOufdEEiJlvAzbwmYLW7RODQzRtyK8Eb6vsNENtY8pP2Sc888Ge6IC5u7nrDjtrwIqrxi2GcL1ax+amgJ3nX8mvcQdzHL/YE0Tl8f+WAMoJGaybMcw4nnYnZnkwFuPxrUBCgosjKkBJaQbmm1GnZi0iKcbPRz149Cv69euEB+biXoPXu8hi90f3Wro7BPW3+sjWtOjgHCriH8G441QOS7oIKgO7ThNrNu65LlvG8O9hUWTKbnpDpH53Jomkx6EJ/xVycJJ3ZyAEosPBrTe5CJr7PDUt+nDvj3/BZ9s/AMs60LJkrVJV13z2glkjYM21h8nZEdiof0U9qaFHaxa2PwjVi6//zsg853KZI5UwApAd3S4PU331hCwTk61MWgG6dOTaoqco4MrltXYVS1JMjtgxEBEa/nwAjqkpydvqPlmWtKu4fry2cj2jpk5ElKxs4Xk9cQHcdVcHRBkd1CUEg18WvZTD2JoODNiLqBT0Pc1DUFrJKgeET5cW/ccbX+8GYvQrN+v+fdmhMuXZPkIDWBVd84c9z8LQJTwLvW50gy5U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emVCOVZtUWJEYzhoZ2Evc1BRUjIrTlFReklRSTFveWRNNkhLT0hPWkZScjIy?=
 =?utf-8?B?TkMrcGtYdHBIdCs3QWhCNWRCcW8vb0RYdWFCbFdaNUpEZ0JqaERvUkM0bGpI?=
 =?utf-8?B?SGF5eVRkV3EzRDM3Y0k0QWxLVU1ZcVBuL0NSUitkMmRVMzF4c2RRR2RaUkxt?=
 =?utf-8?B?QnE4NTYzNHJKK0pPdE9uM2Q3M0ZmbUdkV2lMS25nUmxtQW56aktGWkpzR3FC?=
 =?utf-8?B?QXlRZi9aKzg0blFsUXhZWTZBZFQ1NXhVSEwydEdkaUJieEdSSVZ0a1JlcXZC?=
 =?utf-8?B?TW1QSHI4bWtwRDNNRmF5eXZwaFBrbkJBZ2dnTHk2ajdqQ2IxNHNQS2E2bXFH?=
 =?utf-8?B?aWtIdU43dEtBdGFGaDI3MGhPam9JSnRIamptaEhLbno5c284OFRtaUZlZTVL?=
 =?utf-8?B?QS9iU2VyV3JnZFRMaDdQK3dsVWhwdTBEaXErd2d4L28rL3NNYXgvdUxFbG9v?=
 =?utf-8?B?dWZBT1NVdnRsb2lOZUw5Tlp2V2FLVHA1K2pNTU9mMWJ0Y2tKN1k2blFhcmI4?=
 =?utf-8?B?WVFyY2g0N25HcVNHdi9NMlM0amM5MVUvQlBWMWFjT2x3aFBTTytYQk9CNGlq?=
 =?utf-8?B?eEUvNmdUU3VkU1dBZFM4WTN2dFR6YjVueWZhS0taKzJQc0NaSlN3alU4YzU0?=
 =?utf-8?B?emU5ZXJJaVZYcVQrWHRTQWllRWdDU3orcW94Skh2WDVhTXl6UXRUaTNyYTN3?=
 =?utf-8?B?MEVZaG5qVWxtUlNwbTBUZ1RrKzd2cjJMMUE0Rks2akZYTFo3aUVjNzNtZUto?=
 =?utf-8?B?citTTlBlR2k4dnprM3J5d2lWd1ZSbUdCa3dteC81VXhjRndLc21PcHdXNVQ4?=
 =?utf-8?B?STB6TWNaYUNycEhEWVhGVytNTWMvWXRHNjVjK29hZjRSUFhGTS85bHVvVzhD?=
 =?utf-8?B?N3JKVXRmT1NISEJJWWNWbks3MWlBck11TG9ZeklIS1ErdUVycTJVVHpmdDNm?=
 =?utf-8?B?b0JhbXRtRnIxdHZ1K1V0VWorNmdydUh4K2dIdlowajhNNitnUHNZaEVONTlq?=
 =?utf-8?B?NGVhblpyaHhoUVgrMmlGYkpiNnh2dUQ5NTZLbWk0aHRUS1dDUWpkQm9xQTFy?=
 =?utf-8?B?OGh5SjA1czllZDM2WG5EL0pjNllScUpQbEdpWCtROVRURTJsSmk4clkyRm84?=
 =?utf-8?B?RVkzeldNVmN5YTZQbjFwSEh2WS90b1lFM1U3SDFaOTJHMi96SXRaZjdIT1Iv?=
 =?utf-8?B?VkZ3YzNYVEtmM1JWanh2QUNxT0F2WE5mUUNhK2NxYlhUSXorYkVteDRKdUx5?=
 =?utf-8?B?MjZCMkN6UmlZaHBjVXZRQ3VOTDZhdlNiUjAwWTVHcFRZK240bnNYVThFWGNK?=
 =?utf-8?B?VVA0NjNHVStCZVVvSTI1aVo5RXFFMmE1Qk9IZ0xBeFVoMXk5TVI4aFAwS1Zq?=
 =?utf-8?B?VVQ5OW82UXRhSExISzNsWGNRaS9laHZFcy9vYkdudVF2bGFYTnVXOUE5UGpa?=
 =?utf-8?B?ZkVWTmsrdnlINWF3V1g0WGh0WUo0M1JxWWs3c1lZVWo1cjJlYTBHTmdzZEhu?=
 =?utf-8?B?anJNTGlEMUJpYWFCT28vT1ByUTQrWlJPT1hSQzV6SmZxZTBDVStDeTFNb1JQ?=
 =?utf-8?B?dHRhQ2ZTZ1JsSlZRK0MrTzVsazhGbkt4YTFSTWJUQ0FJWk14U05NUXhCRVhv?=
 =?utf-8?B?dmlxK0V3MDlBOW5qZzhSbWRDSmZlay9FOFlwSEdSVzBNb0JHNWYxLzRCWFFy?=
 =?utf-8?B?UzNaY1RvTmU0d1JkNzFZMkw2ejBlSS9YVXlhTWhXdkM2TUlQN2VTU3REM0VE?=
 =?utf-8?B?NTRqQjJpOVUxUkpvOWpOT0t1WjVxTmNkQXN1TUtpZnRxTmxNZ1gyREhZSzBF?=
 =?utf-8?B?a0pOUHNDNjA1NmhhcUdJZHh5UU1nOXNLSlMyQzlxMWVHMDh4RExVOGhQRklL?=
 =?utf-8?B?aVlIZnR6SlROdWg0N1pzeGdYa2VnMHg3RDBtS3duUHUyWlZXTkZ2cFpRU0c4?=
 =?utf-8?B?bXJhM2h4NFpDMmJUblkya2RrSXV1YlV6V0JOWEkrS3hIMjIySEVyd3NCODdD?=
 =?utf-8?B?VEZlbGdGMUVBQmoxZGhoLzdMMTFtYWV2TDZ0QytpQWQ0U2dmSGdYSnhpZ0RW?=
 =?utf-8?B?eGRGb2o4ZExMSzJFbjB5MlN6enhPbDMvMFR3VVRydXJLRzRFc09UaFhvY00y?=
 =?utf-8?B?WVI1SGk2Mi8yRWpUSjMxOHp1bEJJOG9SOERkekkxWFRSbURXMElHbUxURXFo?=
 =?utf-8?B?UTJpeCs1U3lzc0Nab0pnZTh1Zk1vbDYrYkdRY2t2dTFmRWI5c1QxdzFoMm1n?=
 =?utf-8?B?NzhEL3FoSFFkTWllSlByek5OOGtmTnJDU3hOQ2JqZ0pPdWJ1ajcvZ3hOaUpa?=
 =?utf-8?B?T2hBYVdiQW5wRGl3QU41dVRTTXJLd2l2NVBDcXpJeTdIazdWdk05WU1oczhR?=
 =?utf-8?Q?giTK0BcGksgiIg58=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2346ae3-43d5-48ba-8740-08df581409dd
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 05:51:59.8427
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dl2HUMA2alrNk3CTAMYLxviJ9X07QY3e/PE4LxknBD0vjg9UT1Fenfhwk6XFgb66Z82O/rZQnwgTFxk4WpmSXbXzkOGoXNa5q2eKWbeEWmU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR06MB7174

The probe error path unregisters the ports but does not cancel the
work that uart_add_one_port() queued for them (md_work, or rs_work
with RS485 enabled at boot), so that work runs after the port memory
has been freed.

It also walks every port. A port the register loop never reached still
has line 0 from the allocation, and if another chip holds line 0, that
chip's bit in max310x_lines is cleared: the next probe is given line 0
and fails with -EINVAL, and the other chip's port 0 stays registered
when that chip is removed.

Unwind from the failing port down, so that only the registered ports
are unregistered, and cancel their work. Move the two steps into
helpers shared with max310x_remove(), and take the exits that come
before any registration straight to the clock release.

Fixes: 78adccac1ff9 ("serial: max310x: Assign port line automatically")
Fixes: 5d888f1c32e2 ("serial: max310x: simplify probe() and remove() error handling")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 39 ++++++++++++++++++++++++---------------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index 354563a655c6496a7aa88cce0b4dd9c58d3aed07..71696a049be129fcc8907a8d22ea39cbcf39853f 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1856,6 +1856,21 @@ static const struct serial_rs485 max310x_rs485_supported = {
 	.delay_rts_after_send = 1,
 };
 
+static void max310x_port_unregister(struct max310x_one *one)
+{
+	if (test_and_clear_bit(one->port.line, max310x_lines))
+		uart_remove_one_port(&max310x_uart, &one->port);
+}
+
+static void max310x_port_cancel_work(struct max310x_one *one)
+{
+	hrtimer_cancel(&one->tx_delay_tmr);
+	cancel_work_sync(&one->rts_work);
+	cancel_work_sync(&one->tx_work);
+	cancel_work_sync(&one->md_work);
+	cancel_work_sync(&one->rs_work);
+}
+
 static int max310x_probe(struct device *dev, const struct max310x_devtype *devtype,
 			 const struct max310x_if_cfg *if_cfg,
 			 struct regmap *regmaps[], int irq)
@@ -1938,7 +1953,7 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 					       MAX310X_PORT_STARTUP_TIMEOUT_US);
 		if (ret) {
 			ret = dev_err_probe(dev, -EAGAIN, "port reset failed\n");
-			goto out_uart;
+			goto out_clk;
 		}
 
 		regmap_write(regmaps[i], MAX310X_MODE1_REG, devtype->mode1);
@@ -1946,7 +1961,7 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 
 	ret = max310x_set_ref_clk(dev, s, freq, &uartclk, xtal);
 	if (ret < 0)
-		goto out_uart;
+		goto out_clk;
 
 	dev_dbg(dev, "Reference clock set to %i Hz\n", uartclk);
 
@@ -2007,7 +2022,7 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 	s->gpio.can_sleep	= 1;
 	ret = devm_gpiochip_add_data(dev, &s->gpio, s);
 	if (ret)
-		goto out_uart;
+		goto out_clk;
 #endif
 
 	for (i = 0; i < devtype->nr; i++) {
@@ -2077,9 +2092,9 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 	dev_err(dev, "Unable to request IRQ %i\n", irq);
 
 out_uart:
-	for (i = 0; i < devtype->nr; i++) {
-		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
-			uart_remove_one_port(&max310x_uart, &s->p[i].port);
+	while (i--) {
+		max310x_port_unregister(&s->p[i]);
+		max310x_port_cancel_work(&s->p[i]);
 	}
 
 out_clk:
@@ -2098,19 +2113,13 @@ static void max310x_remove(struct device *dev)
 	 * handler, and the handler must be gone before the work it
 	 * queues is cancelled.
 	 */
-	for (i = 0; i < s->devtype->nr; i++) {
-		if (test_and_clear_bit(s->p[i].port.line, max310x_lines))
-			uart_remove_one_port(&max310x_uart, &s->p[i].port);
-	}
+	for (i = 0; i < s->devtype->nr; i++)
+		max310x_port_unregister(&s->p[i]);
 
 	free_irq(s->p[0].port.irq, s);
 
 	for (i = 0; i < s->devtype->nr; i++) {
-		hrtimer_cancel(&s->p[i].tx_delay_tmr);
-		cancel_work_sync(&s->p[i].rts_work);
-		cancel_work_sync(&s->p[i].tx_work);
-		cancel_work_sync(&s->p[i].md_work);
-		cancel_work_sync(&s->p[i].rs_work);
+		max310x_port_cancel_work(&s->p[i]);
 		max310x_power(&s->p[i].port, 0);
 	}
 

-- 
2.47.3

