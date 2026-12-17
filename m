Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500062;
	b=FfvTn5RURhB9LEzw7zITMxUDf/fSe4uTSWg60YAzoIJR9997vdC8S7KsBjeLr6CCHLVH
	 Blc6DcC78rxrfa/plu40Sq+m4IoSESuSmgyMFssPW8cXnIl0qGbHBZmq7T7FeaQd2PZfF
	 YI/l8tQLogi2ywzOcqMIgM3BRY8WqFrgzpDvLleGrRs4k54BUo1aNaH4MANhkf1nC/RN5
	 50PhZK6GpOV+TgsxytZ/xKVl19xxNxGTahlFERbAlhR8ObXqQLKhSYkxGQFzBYk511QqH
	 gIUereFTq21NZYwQTLjFK4Ofeqe4w4/YYmp4G6zJbUmcRPFu3Aif87h1VyAXAzM7ZDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500062;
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
	bh=rPcA+Jwa0F7hPuGCwjHexHrqMPh/a4J61YIScITd/Uw=;
	b=SuNDPYXG5rTgHvG7BZjm+IDz7+G+agp+xFixN4tS5edsAhXSRMfThULX8R9sIci7ebIP
	 zO301WeqinmH298t6Dm3S2Ja9Zc8HNGEJJn9Ym1Y4NM2APHY2IvTYRbBNW8pq6VvcOzDW
	 LZbhITNCMR6lvtmPRx+JBqpqeVsKKveH5kEy6WwxwZm0HaB585PUjgmWjOqapy6o9fBXG
	 LCnv+JooS01loC0b++FY3PyBWB62D5c1Bd83T77wWUvO4SuXYqNUREhlBmCQAievHWNE7
	 snfsEcTK7ijDd+yZ7+F5j5+9h9E32MxV+/z6Ihi3Bi7j49iBgNCeCD00aHTl/3qsZOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=cgf7Lr4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.83
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022083.outbound.protection.outlook.com [52.101.66.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCB0606A6B2;
	Thu, 17 Dec 2026 09:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCB0606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=cgf7Lr4c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DzeEyyxluLAsAc6M+7KPAItPTjE7V4ssy+QpocI1GPxEo/e87lKlHgTAP4xFsd0Um49MprORyFdh7xP/7teU3WCzB74rStYnEpH+n146ScpFnFbpVVGqGsq2qfZT7P6I2uMuBPOTI8k0nZYQ8UtjEeOQe8eEcKiZAmVriOkoLE61yp4I9trm+Jh1FHU+AoxwMbNid6D//gd/+5flWC8ZOHSCuNLqp1ANZQCPByQay6NBRhLjpSUcijmLidD3SuHb3LMy/uqKa/u8e1k6xhOJuj6viPgcjAJSzCjrTT2Jqpob2NFJNN/ohX/tUfB9rbVNEnX+cS3c/02MXz3pT/MnTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rPcA+Jwa0F7hPuGCwjHexHrqMPh/a4J61YIScITd/Uw=;
 b=eQP+/h+sM/JUykHTm9xLt/vfMWa58xAIwgI3S/VQdyxSbYLRgxsKi833bdxO6XYZ87QrtR+BT4+0JINAGxL6M8Yf1YECR2vmn6JxKyR+e8AMFFHlRd5Nbui/MLBn43o9d8aWfzFge1DBRc/BQsFbonVIFoln6JO9RMKWbhqByWdl5tsp8Vygsuv1N9N8327zbdRidE9fKh0A+yOaMZWax4sSd5Mn2sqVSLVc2Fb3b1vSvMtD53/AZ4X+NmJDvEAy5uZfYuqtTVw/DFqt0U7kYu23YbjXzYEuacJ5+RCp0bs3OWOdVASZqX9sxcOzvBIX8sGpRdu/S/D6Xm764xkkQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rPcA+Jwa0F7hPuGCwjHexHrqMPh/a4J61YIScITd/Uw=;
 b=cgf7Lr4cFPWjghXDTfFl9WMaSgp5Pi0N7iSmGFY7qWFCwjyf/FsrQ6HS2Zzp1hhlnVXLrxFcqIXgRFr9TUH9pjJJYFkrPIImRri6eIdrmnLMKEmlQaMIeVOM/vuESbVDZfzkABGELA+2selZU7ZzSTO48gZiQtZllfcGwXoCgogRmtE5h/JQiCuU0sVVRCILzg+5KqL4KGuySsNm3Cm7WjCcQKUFkUFYjTbL7MyWSoE62UBmexIXyffmvUXPJQJcXO9D6yH+vTkYNHSlN6AuQ8JyWyhp54T6hyF7amnADt129ANeDTDA0zg4M4ZbAAOfR+LIks5hZzweMF5SOqGLKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by DB9PR06MB8091.eurprd06.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 09:34:09 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:34:08 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Thu, 17 Dec 2026 09:33:57 +0000
Subject: [PATCH v4 4/5] serial: max310x: release RTS when a flush leaves
 nothing to send
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-max310x-tx-fixes-v4-4-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
In-Reply-To: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500044; l=2468;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=7JBK4gkLZc5/7yPodWW7InycKNq6ht4pSL456Vd8MVU=;
 b=80GA+zfYrh9N1YIi9on33EBh/pA6VI8XeeMbXZJOLUsqz1YJC6zvvsLlVbHvlIcwaMCQXK447
 /1lwZ18pC5tAGWCFBLbn/9f9BnMLrAWNW7+U0xCJSQeFbuGQPlZUusQ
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|DB9PR06MB8091:EE_
X-MS-PublicTrafficType: Email
client-request-id: a17f5701-47ea-48b1-a648-77be5b4ef0c2
request-id: 947fb6d9-4e26-46f7-486a-08df5c20e59e
X-MS-Office365-Filtering-Correlation-Id: 947fb6d9-4e26-46f7-486a-08df5c20e59e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|1800799024|366016|23010399003|18002099003|22082099003|38350700014|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	T0ab2Y368wUNo9m1tYRP9Op+9PRuXEEiBXvhH676eAphp3lA3hTkJB6fgnARhcI/p7/0Mgm4V+4PiV/SgqTV8gzG2slf/VqqTSpGh/fzh+pU1cWcTWVSk6aAkx0ITMh0HqcjPodTVU3j6MYlGwFoc6xGwT7pQvlGG7u/HffVCEghGCyd9Kkzn6Wfx2TgOmvGXzHnjFcBd0fRJmEK++XFfXSbMVc+aWwOG/rk2ubvKL7/SN+2arRct926IH213L8K0GauYvyXeHRGFb6r6sMUGz33I59x5oa+V4N5ThHS4vkrRhiHAR8lYuU4ggRZ3zPKF7mH+Ai23ectDpMr0kuQk2Rx4/eYrMAxBQO+sMPs2KTihX93tnSLEOsibJ37ruQZAGFl6TYJrWxbb3w7jyDorTqf3F98wnKgGvIG6m9gKamjAY6yE2C0nL2CMfDu/YUSkvgEUJY113u+8qsKmsrEO/hQRC5Ka7ncXDKRDsEsUHB8IQVbs2QSs4IBxSaGKtNh7iRuzXEc+9+6PgvtKHPWa1X6TRoQjnQQq6cOM1AsjJzG0F3qJypyjM2CQqpVxa/jcVDWorPLr8dwgJlOPWxk000jraF8p6W8xC3Sdi24xL9yrsbYk8TpWc9hNmbYN8cR5bIUgoGLfIY1YorHvyfQ0EWFB/Ii0NOZg4qu8t8sdCg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2dFWm1WcGJad0pFaEw1bG5iaUxNQmNBZUxDbjhMbFJxSTIzVEdvd0syaUs5?=
 =?utf-8?B?WVI2SVBjcS82eTRrbk5qWGN2V0psblVwcjdFci9TdVJFdGR0ZHJ1K2J1c1ZD?=
 =?utf-8?B?dzZ1a1EvMXFOcTVmQjFzM0Zvd2NXKzd2K3UvanA2RjNZVXF0c2ZXNFB5NWp2?=
 =?utf-8?B?QTZYamk4Rm5jVjZsMDQzMnZRMkFUSUEyTm85UUxmeHUyUEFMclZ1RDFBVm9O?=
 =?utf-8?B?L0srTElsOE5yaTB1dUpCa0RBQjJzWGRCTHhKSWVFWXBNa0k4VGZmV05TTXZh?=
 =?utf-8?B?cHl6TGtmcFJSNVlLTS8wWU5Mc0pMOS80WTRhQk45c1gwNytSZGpMVUlNWWZQ?=
 =?utf-8?B?N2RDQjJtN3ZNVjg5OEtBTzAyMjJIbmhlZmtPcHNWSDlFV1B2aEw1Y0Q2MnNw?=
 =?utf-8?B?THJmeEZ5dFdJQkgyZllyRloxY2R2SXRkZ0FNdWRoSXF4OWNyOWRFcERQZ1Za?=
 =?utf-8?B?RkxJVHBGVnhPV1QxUGllYVU0aFRHWDFwb2JWNnk1Q3h5R3ZvM1ZVVHJFUk5K?=
 =?utf-8?B?N3RZZmRNSlJ6V1dNckN3ZVF0MmIrWUhpSUgwY2YrNDI4YjEzZG01MmRzamFV?=
 =?utf-8?B?SVZNZWowMHllWjgva285SkF4c0N2OFcrbittMTZGcUxCVjlqOWtHdHlmbjN3?=
 =?utf-8?B?OW1KQUU5QWNRMHptQThWMnNMcEFpVk5Td0RNSTBRa0hTNnZHTW94WnJFTUps?=
 =?utf-8?B?QldocWNCWWsxRHR5dWJFbzR6bkxQa3FKTkI4Q3dSRlRqNXJmR0tkMU92N2do?=
 =?utf-8?B?RUZnRDlQNFIwVldJKytNaUlBeVdlTnBIU0RKbzBDemY1djRwblovZm1TRHJj?=
 =?utf-8?B?VEsrSFJ4UnRYaWl1VkgyaTdkN2V0aFp6TXRwdFNReTRJMXJGWGRtSFhUcHVs?=
 =?utf-8?B?WU54VDNTYVpJZGo3K0dMTXMraXFuOUVGdFpaTmhzUi9VRzhRN08zanBnQVAr?=
 =?utf-8?B?b3hlb2kwbzhTREhsRTVOM3JQTlBGZUNITDhZcFFRdm5OeXFpcHZZL05sM25z?=
 =?utf-8?B?c1lPcDFtZ2NGL3NxbEdaSEdvWHlWd1dxbC9GeTFMS1Q1N1ViN3A1ZStnczBv?=
 =?utf-8?B?UkdQQmtQNGRGd3pBS3B1eEF4THlaMVZaWGdOQkp6N3B5TXpnekh1eVpScDZs?=
 =?utf-8?B?cTNISklaamhDVTZubUo3OVJrazluTlY0UkdhaEtsMVp6VzZvTm5uMEFzZXU0?=
 =?utf-8?B?QTM0MEx4MXJpWmFtRVlQcUdOZWI2TFhLcDVyZDhjK3RPbjZ4TW9td2IxMU5F?=
 =?utf-8?B?R21TamdzWFptZWtwT04xS0NjSmVacTl1K1Rtcy9kNHdKcDVKeDkrWlRLajVR?=
 =?utf-8?B?Q2NBbGx0Tmt3VVRabTRJaENEWWJ3RG5IZi82andRaWJqRlNxWmVFVXFScEJ4?=
 =?utf-8?B?eDV1NlkwdlZjbVpLeU5VODNxZDBqMnN1YXZ4RkZPWXVZdjZKamRPM0hlYkp2?=
 =?utf-8?B?MElJZFVuNlVvTGthUllXQjlWK3NvUkUzNm1Ba3E0MjdYdlk2M2tMUHloQUQ0?=
 =?utf-8?B?VWZscDQySkVncmxCTk4zNWxwb3dxa0htQlBCWmRJU0JocDd4N2xGbVVMQTNs?=
 =?utf-8?B?LzZxVUk4RDltUFVEcXBRcFlrU2ZYVEI3RmxlY1RidDF3Vi9vckdWaUEyZFpz?=
 =?utf-8?B?bXBwdzJzYVV4STNxaG5NZG9ONWRMR0pOM0VJYVRYR3BNU0lMNzB0R2R4OWpq?=
 =?utf-8?B?cUtWbWRLVzA5dENjK1JMcitNa1ZLRlR6SjlYS2tGMXl2Tkc1TXM4WXdaZnAr?=
 =?utf-8?B?cTFkeDhycG0xclFEbmdMYjMrdHU3NUl2RlB2ZWsvZzFlU01GZTVHUUFSdG5a?=
 =?utf-8?B?VllVbzZ2U3FkUGpEZFpOTnI5ZHBJQ1Bydm80b0wzdkhjVHNVTDlTb2xuUU9l?=
 =?utf-8?B?VjdJRnNVRkxRV0gxWkxQbUdOQnFJSVNxOWR5UGxndU9xZ1grZU9zWEVlcEg3?=
 =?utf-8?B?U0JlOFU2anM3eW5ZQzdaaGlIRjJGYUNzNFhGbUJJVjNlaldibVVPaHVjQ3hw?=
 =?utf-8?B?ZE9ITTVhMml4dVNDeVkzRnBicVdpQW5VckNaVmdBb280cTF5UnMxVUI5M1dn?=
 =?utf-8?B?dmlHRCtsazRGV2tFM052SGtUQmhjNW81SDY3cUM0QXhGUkdpUXMrZjBtd0Rj?=
 =?utf-8?B?b2JLSVkyUS9lQ29CZDdGanRDYjVQVDd2c0g3THNUL3B5VG5JdGFqdE90V2di?=
 =?utf-8?B?cldKWlY5NVExMjFwZ3JIOG52c3pkTThTRit4T1dyOTdWWUJReExDNlpSY3NS?=
 =?utf-8?B?a09VaGVHa3VVb2VmalhGbGFaK2lZYkNvWlZYcXhJZHVMT0QxUm8ySU1QTWdl?=
 =?utf-8?B?VkhTK0dGbXJuQWhtUGd3enR5bWhXK0JQYldCTGE0VVh5MlBpcGVqRW0xSXc0?=
 =?utf-8?Q?etv+WYBGpeMeH4i8=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 947fb6d9-4e26-46f7-486a-08df5c20e59e
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:34:07.1450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cOjqUZiEBsjFburtYX/PLvUr88DpdqvWCQ3jq/JSgzpT87nT2f09EjBVughlYRY3eDiu9Zt904wiZcB6HIbHdcx0q7f0GtsgVczReelaGfo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR06MB8091

In RS-485 mode with software-timed RTS, max310x_handle_tx() ends the
envelope when it finds the transmit fifo empty, and otherwise writes
the queued bytes to the chip. If uart_flush_buffer() empties the fifo
between that check and the write, nothing goes to the chip, so no
TX-empty interrupt follows. The envelope stays in MAX310X_TX_SEND
with RTS asserted until the next write or until the port is closed,
and the transceiver keeps driving the line for that time.

A tcflush(TCOFLUSH) timed to the end of the before-send delay left
the port in the send state in 68 of 975 flushes, and in none of more
than 9000 with the change.

Call max310x_delayed_stop_tx() when the function has written nothing.
It returns if data is still queued or the chip FIFO still drains, and
arms the after-send hold otherwise.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261116-max310x-tx-fixes-v1-0-61c01f180911%40vaisala.com
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index 41fe3c5211273a50f51f67dfb7d171328a27a391..d62ec3c3b4d116e78cf08157f4df646e5670c386 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -925,6 +925,7 @@ static void max310x_handle_tx(struct uart_port *port)
 {
 	struct max310x_one *one = to_max310x_port(port);
 	struct tty_port *tport = &port->state->port;
+	bool pushed = false;
 
 	/*
 	 * Outside the send phase of a software envelope RTS is down, still
@@ -979,6 +980,7 @@ static void max310x_handle_tx(struct uart_port *port)
 			break;
 
 		max310x_batch_write(port, one->tx_buf, to_send);
+		pushed = true;
 
 		/*
 		 * uart_flush_buffer() reset the fifo during the transfer:
@@ -992,6 +994,14 @@ static void max310x_handle_tx(struct uart_port *port)
 		uart_port_unlock_irqrestore(port, flags);
 	}
 
+	/*
+	 * Nothing went to the chip. If a flush has emptied the fifo since
+	 * it was checked before the loop, no TX-empty interrupt follows to
+	 * end the envelope.
+	 */
+	if (!pushed)
+		max310x_delayed_stop_tx(port);
+
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(port);
 }

-- 
2.47.3

