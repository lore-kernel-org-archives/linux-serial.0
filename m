Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.130.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797500055;
	b=1EgxcIjZD2w+vwRU151DW14u6m6bkP6SRv+RhgaBcyThd6HhLjFumCfN8URfinanCPRP
	 cImWrfbwIM9w62a90qDpynHDgjq+8u3e3n4PtYu2peIoNTbGK8EUOh67qWpO0aoSaUXfS
	 fYbzXGuHuNhi/CayS9GVuDdg1kYgK6oyd3qr+TpafU2cx2RjISVZ/nK2+y73r3Bm0vEpq
	 FZL4tKwQwxrqseQog0iNLpuWM28J4fjxX8f9qXeQGWFVXMTdpaAEpDPKH9OltPjUIWaX3
	 r1YOfsZ2Ris/S6XiuM4LxFc4KxtT8kkXcUalET5jGDcVmUGzHdgCfzwzFcsFo/ktY1g==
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
	bh=b7jBuGzBvpbrqoJXHIFL/9/2GShmlv9Xn0AfhyXk394=;
	b=dJi1TXwBgHYDUeDXqbQDpCmcSPLSegStFnxPNd3jPOaL9zs+KvahUbCFb1ZjbluhqZ9E
	 mmIpFrGHQ3IUwTnEL9kWspmQeQFBTUWfhBXcgGeJPb4b363IFYN5VfbnwegJSz2SBDMh0
	 nJ7lbJ9AR3E2a9N4K3MEObt5km4h5vMs3DEIvb6VQPTDgZexf+BwS3S/vT63infIzCM/c
	 RiQ+vr/985W+hhSMQLIb465ZaFXBRLah5zWEBcBnh8ChxC42PrV5ZE2EWI3LrnZF0Xt3A
	 emb0MeVfMRgs8rnThk8R/j22QFlf8sgBY28iD+nYwFD7KLCFgAQM/jDL2AcmIa/D20g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b="KD/qpLqK";
	arc=fail smtp.remote-ip=40.107.130.135
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021135.outbound.protection.outlook.com [40.107.130.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A40606A32E;
	Thu, 17 Dec 2026 09:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A40606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=KD/qpLqK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iSjx8cnZqOw4fOrRtv7YemeIHAa9xFr0GloMpt8j51Qlpluy76nvabth0+iZAhh5H/9twjiIb68PJiFlulR3+MRSwRLRkUO5BDtz59w16EmeCVGBUQmpgyxsAQKOt+GZ3GRrWdQk64w47CcCsecs6W9IYuHoxcALJxwlAHHTOEVs8aLT/LCfbkFRDeJ3Hpk/hiom8XHVvmPt/ydW/ID/VFpmtz0s5JN9sORFoHaV9y3xwAYdCo4C+B5yyMewrMfl8vxDLA9lwPqdamXmOw+I+4Qb9JRBbcC5hbQSWhPltZvjtzo0+2BYHw+Mq4KCOb9RKPOUQSKOuna6s9urYqLyJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b7jBuGzBvpbrqoJXHIFL/9/2GShmlv9Xn0AfhyXk394=;
 b=MR4OX2kIKqht0iiCG3c9HCymzHTlSRsX3EMN31+d3/0G0UHSF+j42TC+46cHPtvdNIPOaK4ZMiw/0x4d5/QWytF6t2Kxyw0XAnMQ10FLmMHgN2swKIMtwDZD7DKLLcfocEqs5IqwpYRDhmY+tkt+/vhZKXgiSzQhsbRGwxUPf+HlGq6A5YkP6/QgF+S2semXc6uhsLcgATKGMI99giyJHlqaSEFRP+QTR5ERCW7dh0fiJwr5C3yNo7tbrmELfjSIUVLckG5Z1LLIwiNQ6oU9IOiyWA6svdHfjNW6DbK2iHg1GQLL9dm5WDffbywXOjABuccJwa6SFZ4h9O7PRtlKfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b7jBuGzBvpbrqoJXHIFL/9/2GShmlv9Xn0AfhyXk394=;
 b=KD/qpLqKmxM7LGXZP8BTmPSVXHfRXeK/4mosV1XhiwqFZZ9j80I1sHUe31o40lQijVJSbPD23Nsu/gNQaOTPdzYFBCL7DlSX5pQKbJrXp2s2g/Gmn8WgHV738jTHLY6uFujNc7VPsegS/V6+dGTOic3PNNe6RfSF7/4AoSX44ThYpJ1wCdDxV/AQKQqEHY1D8g9tXSjnTYbOvUqEd1A3n2YIxE4bwI2HPjxhyWdYEevJnZmE3crpFwtBmcwv7LpZVmWRVUIyIV0BtKDvhoWJKA/RkwhfLvgmzPI0+GPxKeRKIE9Q9WM3oncNH7OWM1x1mxNzJvk7WNT5kPHUvL+cqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by MI3PR06MB11042.eurprd06.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 09:34:08 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:34:08 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Thu, 17 Dec 2026 09:33:56 +0000
Subject: [PATCH v4 3/5] serial: max310x: hold TX data until the software
 RTS send phase
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-max310x-tx-fixes-v4-3-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
In-Reply-To: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500044; l=6882;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=f69ZXDF0QHCkIYPH0gnPz4t/4epVu+5AC9cMzPmEhqA=;
 b=39M5zuPkJq6X11L6107FS8N6kFeBNj0wpAycXFOsHJ6PUp8L6v/v/rDuYNl0w1LEY5xm8n9uL
 9qnXFFh8uVMD2Lyb2Y12PAARvJh8dK5zfKYOgw5k/t2yAELTjAUoFEv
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|MI3PR06MB11042:EE_
X-MS-PublicTrafficType: Email
client-request-id: 66051fd5-0ef4-4c74-9f10-f0f75f5500c1
request-id: 21ec9a84-778b-4ed6-b84a-08df5c20e54c
X-MS-Office365-Filtering-Correlation-Id: 21ec9a84-778b-4ed6-b84a-08df5c20e54c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|52116014|1800799024|23010399003|38350700014|5023799004|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	K6cjZ9f+dtCVXA8eBcCNYUFy07iYBBoYuZ3iAq9sbTkLdEqoaLymPcV1dG81UyLpPpakA6QDQgG00urFoY3uYAfWmvCCKZJZ3KFkwgolUYlURytWlVd2A8aPPcmVpSfN+KEefcQ1rlxiCWJExD8nczZ/4lob42uPFOrB1MhVTrlt8vr08I4M4hdfzLGzI6QN46MZEYcdZ6rQD5xJjfy9cui0xmwy3Ct5VY6vM1F9haNpS/PyOV745CYnZH9MlEE1o78Z2Uk2nyLwsixYUXV/H8ee3MHfIA5vlEYGBupAnYdvjO1LEqTniTilfEwHtIzzn0Y53V/mGv3aE3qpPAQ6IRxmholaSwTpCfJ7zXoB985EnruCk2dvQIsAeKfDgazdS+NMOoTvkIvUuJ6yp4uuKt5kxRULNO4woQ6yBc1g1IWbdMkZpKWvc3ENPY2+Wq0JzQjWgrGLUwjA4oxce96jCYgSOfRvT//GczwcmZc6nrMhJDA2CalnpMyC+hVvAWm2xj7/jZHgmW5r5Q8TskyXlId0XQ75+RvhLhymRaJJu8cveYIcgayHCP/Y2aKjwUP8k6AF6b8RqeX7dkwG9CCwZnnARvqT3G+hKIUpZxJ6A+b/x9Bvztf7sPsnWm83Od9/++prhsiNihtHli2LP+mRQ7xdbjBpfyjDJarlHVw8/ggLJQnjsSuyz8qvvetZd3c4QniCuzz7JuUv8j0d9G/QIrEEQWiU/tguLcyJFcOhqvw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(52116014)(1800799024)(23010399003)(38350700014)(5023799004)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YzMxUjhhM00vT25CMWpnV0wyeDhKQkRWazhXN1lNMnFaVmQxNnV3YTFLUDdh?=
 =?utf-8?B?TDkvTE1ONHRLN2VXa1AweCszR2lZOTV5dUVKcFBibG1aQ20veFFjeEplRjFz?=
 =?utf-8?B?VEVXNHZPWTAwMXZBOWlkdDhkcjRaYTRNWnBXU1RIemFteFVjdFpnaDlGZ3hO?=
 =?utf-8?B?NDYvUXJUZytMSDRBcTZRU0UrMCs3QTVwamttSGhPRVB4WXdLOXpieDh1NnlO?=
 =?utf-8?B?VFpNdVpCRVpPN25tM25nV3VzUU40S2Fnd3JwNXZnZ0RqQVgzUEZUODRQd0RV?=
 =?utf-8?B?Sm9KUnYrZ2RwN1BiNXFPb0djSlJSVVJDNDJrejY4eGg1QkVVczZmc2FrSjR2?=
 =?utf-8?B?d0FGZ0FVaW1URnR2TXdEZE02QzkvUmIwdDlDYXRlWVdrbjlJd3Q2WlhPOE13?=
 =?utf-8?B?c3FxOU1iQ3dUWTJORU5LMiswOCsxQzJnM0VOUmFaUUtMSFRUempzdFJiYWoz?=
 =?utf-8?B?Zzc2SUNFeEdQaHl4VGF0ZzA0REJ4bDBhaTIrKzdVUEFnYnFIODNvMWcvMDlR?=
 =?utf-8?B?RWwzR2lDL0VPckg4bEY4cW8zZUFpQ1FRNDVOcFpyNUtnd3QvekFuS1Z5K2hD?=
 =?utf-8?B?NDd5ektuZjRUeXdGU3RMVlpkZnlPa05hZUM5WUFSYVJxc3dRMVh6Q1J5bXJm?=
 =?utf-8?B?N1dQODhqWVVrNDhSaW5IQ1dFcWNsVUlIb2ROTUhqcDNBdUJxWG9VNndENURH?=
 =?utf-8?B?WFZrd0hta2dZUW12cmJpMmd5aFV4NVRUdG9EWDhuWmR6ZC83ZDMrS0IzdVdZ?=
 =?utf-8?B?bzVMelJod0hsS3pFdGliSlYxTE5SMk1BNis3WkcwQStMNlJXSWVxWXlWcnZN?=
 =?utf-8?B?YUJaOUpTZUhOemVobjNKdFgvUzY0RjU5a2RvSUF6OFFNZlZUeC9SM3VPV1ln?=
 =?utf-8?B?NjZ2WFoyN1E5K2orSlZ4Qy9qcXZ1UUhuMWRsTGVVTzN0ZnRucDQ5QStJbGpp?=
 =?utf-8?B?VnlCZXdMcjVVUXU0YmdrWHlDNHRFMy9GTldiMHZEVlBFOE4xT2tlNGNRVC9S?=
 =?utf-8?B?NGhRYjl4cmlGdDJqL3R1TEVkUmZjWElaL3hXVGpNdE0zL1BUVG9WTHhSZ0Iw?=
 =?utf-8?B?eXhiR0JnQ21EQjRDSThxY0t2WW9NUkYvcDF4NGg5Q1p2RjQwVnZsUUZlVUoz?=
 =?utf-8?B?ZDBLQ2Q0OTNMK1JOMUlxL0dKdFVZdUpWZlJ3UERIQThjQ2t2RHY1T0k2ZXV4?=
 =?utf-8?B?MnZRcXBJUkJaR21vU051a2Y2cFVOQlZSaUtYbWdJcE5LbGFqSjZIUTRmWjIw?=
 =?utf-8?B?Q3FNZGVlSFovRlJHTU9aMVYwdzNyT1JjZFNBU1J6UnVaeU1lejdIMDQ5Qmxt?=
 =?utf-8?B?cVV0d0hiMG1ocUZmTHlXVEV5bHB4RnQ1M3B1dnE5RGZuZ05KQWxzelQ2Rm5p?=
 =?utf-8?B?eWFOcVEyaFpMQjlJaFpkamo5R1gvbThLYktoV2szK0ticWZERjBVNzdTV2tz?=
 =?utf-8?B?RkE1V3czY0lKS2N2VHJvdUZSZHNLbTE2RmNJVVR2cmhWb1B0RytVd00zUFND?=
 =?utf-8?B?MitPcDkzM0JGd1hLRlRpb0ZIS3cyRmpITWtJNzMrYWx2cG93NDR4ZkZPYk5X?=
 =?utf-8?B?TjFpUnRKRkF3NG95MThyREJDQndYUGt2YjRqLzA4ZU1wWnVUOENjUk4vWjB6?=
 =?utf-8?B?eG5DdTNVdWF5WEVNajJKT0NJMUNVeVo1T0xPeWI2djVpMy9uTTZWeUtHTkFt?=
 =?utf-8?B?cG5keXkrTFc4RjE5NmUyWlozZjdOOTdrK2twa3Z2Qm5VdDFtcUN1QXBJTExR?=
 =?utf-8?B?Rk8rdTNXNkdwdVNEcjZRVW8yVHNlYm5naFZiQTJhenMyZDQzb0xFQ0xWOVNj?=
 =?utf-8?B?b284SWN2c1dGWnI0OXcvTXl5eStIckhtOXZ2a0tlb1FxR1JuYll5Mm1lV2ow?=
 =?utf-8?B?aHU5MzRIMEt3YkJRMTFpdTZrN3p1ZWFUVDRtdEowZnBFNzd4eFJTQkorYWZ5?=
 =?utf-8?B?RHpUbHREOXVPODFQY3g1eVNOSDZETytRZERUVzIvcG5mUis2RCtGTUE0RUt0?=
 =?utf-8?B?UmxTNjlGZi9SWnRwOGZWaVk4bjV6SHdWakh5SElKMG80UitudU1LUFQ2VW44?=
 =?utf-8?B?anNSZE1HV1BMOUtJc0g1Y3JHVTdTTHFJYjNQdTU0WUtpOHljdnM1MHJmd2k5?=
 =?utf-8?B?T0t3NGFiRDBtUFFIeHpEU2VtQ2Jic0FGV1V6Yk1qKzFsL20yY0lBUWt3WmQ2?=
 =?utf-8?B?RWJvQkJibWpGeExLY2JOTlJqR2IwUXdLcnpIbW90ZmVsb3VlN21oZVJQVVBI?=
 =?utf-8?B?UE5JWjdXelVXdEJYanJoVVRVWGdvVU16eDVNVnFSMjRldiszRkx0N3BBajJq?=
 =?utf-8?B?VUFPbXYyTWFUWVFsQ2RGS3M1Mzl6WS81MTB1bnFKMDloZjhCYVlNY2plMzFo?=
 =?utf-8?Q?gK3fsx6xg9PyXpAs=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21ec9a84-778b-4ed6-b84a-08df5c20e54c
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:34:06.6158
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sW8GBmwdDw/Wl6a7q9YzOJh2nAI9qH9/KCZPenzmXtDjVAJRAHKvHc1MsSI9hKr8zmMOLYJJ/e4kKW7Z5eRKdOHalduqf1oxyC0pwF9oU1c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR06MB11042

On the software-timed RS-485 path, data may go to the chip only after
the before-send timer has moved the envelope to MAX310X_TX_SEND.
Nothing enforces that: max310x_handle_tx() pushes whatever is queued
whenever it runs. A TX-empty interrupt of the previous envelope that
is handled late, after the next write has started a new envelope,
pushes the new data while RTS is still down or in its setup delay.
The head of the write leaves through a disabled transceiver.

Seen on a MAX14830 with a 20 ms before-send delay: 25-byte writes
every 20 ms gave 33 to 88 such losses per port in five minutes.

Return from max310x_handle_tx() while a software envelope is not in
its send phase. The check is above the XON/XOFF write, so a character
from tcflow() is held as well. The timer schedules tx_work when it
enters MAX310X_TX_SEND, so the data leaves as soon as RTS is up.

A set_termios() that moves a running transfer to driver-timed RTS
adopts it in MAX310X_TX_SEND without scheduling tx_work. With the
hold, a tx_work that ran just before the adoption has sent nothing,
and the queued data waits about 0.5 s until the serial core's runtime
PM calls start_tx(). Restart the transmission at the end of
set_termios() as rs_work does, through a helper for both.

A set_termios() between two FIFO loads of a software envelope is
restarted the same way: RTS stays asserted and the rest waits for one
more before-send delay, as rs_work has always done for TIOCSRS485.

Correct the comment in the IRQ handler, which said that a stale
TX-empty interrupt cannot push data during the setup delay.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 73 ++++++++++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 20 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index 171f88797ebf8a36e76ba94bc1e47a84f564cee8..41fe3c5211273a50f51f67dfb7d171328a27a391 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -926,6 +926,17 @@ static void max310x_handle_tx(struct uart_port *port)
 	struct max310x_one *one = to_max310x_port(port);
 	struct tty_port *tport = &port->state->port;
 
+	/*
+	 * Outside the send phase of a software envelope RTS is down, still
+	 * in its setup delay, or about to drop: a late TX-empty interrupt
+	 * must not push an XON/XOFF character or data out now. start_tx()
+	 * opens an envelope and max310x_tmr_tx() reschedules us at
+	 * MAX310X_TX_SEND.
+	 */
+	if (READ_ONCE(one->sw_rts_during_tx) &&
+	    READ_ONCE(one->tx_state) != MAX310X_TX_SEND)
+		return;
+
 	if (unlikely(port->x_char)) {
 		max310x_port_write(port, MAX310X_THR_REG, port->x_char);
 		port->icount.tx++;
@@ -1079,8 +1090,8 @@ static irqreturn_t max310x_port_irq(struct max310x_port *s, int portno)
 		if (rxlen)
 			max310x_handle_rx(port, rxlen);
 		/*
-		 * TXEMPTY latches on the FIFO becoming empty, so a stale
-		 * interrupt cannot pump data during an RTS setup delay.
+		 * A TX-empty read late can belong to the previous envelope;
+		 * max310x_handle_tx() holds the data until the send phase.
 		 */
 		if (ists & MAX310X_IRQ_TXEMPTY_BIT)
 			schedule_work(&s->p[portno].tx_work);
@@ -1316,6 +1327,28 @@ static void max310x_set_rts_ctl_params(struct max310x_one *one)
 			    MAX310X_IRDA_RTSINVERT_BIT, irda);
 }
 
+/*
+ * A reconfigure is applied: restart a transmission that it left queued, on
+ * the path that is now configured. A send state without chip data has
+ * nothing in flight: restart it as a fresh envelope so the before-send delay
+ * is honoured. start_tx() can drop and retake the lock through the uart_port
+ * API - callers must take it with uart_port_lock*(), not a spinlock guard.
+ */
+static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_empty)
+{
+	struct uart_port *port = &one->port;
+
+	lockdep_assert_held(&port->lock);
+
+	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
+			      uart_tx_stopped(port)))
+		return;
+
+	if (chip_tx_empty && READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
+		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
+	max310x_start_tx(port);
+}
+
 static void max310x_break_ctl(struct uart_port *port, int break_state)
 {
 	struct max310x_one *one = to_max310x_port(port);
@@ -1365,7 +1398,10 @@ static void max310x_set_termios(struct uart_port *port,
 				const struct ktermios *old)
 {
 	unsigned int frame_bits = tty_get_frame_size(termios->c_cflag);
+	struct max310x_one *one = to_max310x_port(port);
 	unsigned int lcr = 0, flow = 0;
+	unsigned long flags;
+	bool chip_tx_empty;
 	int baud;
 
 	/* Mask termios capabilities we don't support */
@@ -1484,10 +1520,19 @@ static void max310x_set_termios(struct uart_port *port,
 	 * taking over an in-flight transfer arms the after-send hold from
 	 * the character time.
 	 */
-	to_max310x_port(port)->baud = baud;
-	to_max310x_port(port)->char_time_us =
-		DIV_ROUND_UP(USEC_PER_SEC * frame_bits, baud);
-	max310x_set_rts_ctl_params(to_max310x_port(port));
+	one->baud = baud;
+	one->char_time_us = DIV_ROUND_UP(USEC_PER_SEC * frame_bits, baud);
+	max310x_set_rts_ctl_params(one);
+
+	/*
+	 * A tx_work that ran while the RTS path was switched above has
+	 * returned without sending, and nothing else pushes the data it left.
+	 */
+	chip_tx_empty = !max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
+
+	uart_port_lock_irqsave(port, &flags);
+	max310x_restart_tx(one, chip_tx_empty);
+	uart_port_unlock_irqrestore(port, flags);
 }
 
 static void max310x_rs_proc(struct work_struct *ws)
@@ -1520,26 +1565,14 @@ static void max310x_rs_proc(struct work_struct *ws)
 	/*
 	 * The configuration is applied: release any TX that start_tx()
 	 * deferred while the reconfigure was pending, now on the right
-	 * path. start_tx() can drop and retake the lock through the
-	 * uart_port API - a raw spinlock guard here would unbalance it.
+	 * path.
 	 */
 	chip_tx_empty = !max310x_port_read(&one->port,
 					   MAX310X_TXFIFOLVL_REG);
 
 	uart_port_lock_irqsave(&one->port, &flags);
 	one->rs485_pending = false;
-	if (one->port.x_char ||
-	    !kfifo_is_empty(&one->port.state->port.xmit_fifo)) {
-		/*
-		 * A send state adopted without chip data is the deferred
-		 * write itself: restart it as a fresh envelope so the
-		 * before-send delay is honoured.
-		 */
-		if (chip_tx_empty &&
-		    READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
-			WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
-		max310x_start_tx(&one->port);
-	}
+	max310x_restart_tx(one, chip_tx_empty);
 	uart_port_unlock_irqrestore(&one->port, flags);
 }
 

-- 
2.47.3

