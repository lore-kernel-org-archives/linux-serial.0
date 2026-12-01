Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143238;
	b=vDUlnUHhMB3IHNKK3MHhC4Yq/mJ67rrPLbkr7lE+blUWDJQBtDlgPUohnqM80VyZrYNx
	 BvnIUSJ9eKf1PUzjmhJDjGgBQ92mLdFV8M1WzR0iNsU8iQk8hr95EEQexMPrcQ9NvMQy8
	 +JApXtKf7R8mU+RBbOZMYzq+FjulV6NpRI1hF28d/GiuLDKh+Wi/bO/D6RWFLkxgU9UeU
	 UDKHAoWY1fpPWDZ0yUNgT/Se2dnzaUU4AjOEPa4Y8Aho6IK6524BGISx3KK5DO1uSCZC1
	 TLJqWyv6/a9k8/d4dvqTMUwqvTZMizxg5LowwIax+vQ70w11Tc9lI+SyhiIvQ1J1QWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143238;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=lKInoQceAh2Nz1KQwQYFw/KwIp+8BOY+17XPrZxQKw8=;
	b=m7DfCfZhj10sXkdkqQ2cKeyT0steJsj6Em90iQgVdf1B5UDVRlTrglkBuDwsk+J9Y9xG
	 QYbb1q5pGD6x2Pn4gkuuZ9URAcafOWrj8YBWAvnUJr4GO5+l7bKRIKqd7wX2PgODwX4uR
	 jLG5wwbKD6BT+7gB/Hf3KkHA7XaY8nDtuywPYvo3EnQFspuI9ZZrvmBRBQrG7dkYj3BaB
	 00J+2WaWk5PB+Xq23K5tAF8qBsOJ2y0EbPUeP1t7FCGO+pfBm4g4D5ZzviZ7B/6xinKAW
	 5B82hgjoWBbpL/tSDyP2DK6LM9O/mhjbmUYHT+/dqq1ClPGJmdDffq58MhodsjpYVnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="Yz/Ws7Yq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.34
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010034.outbound.protection.outlook.com [52.101.69.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A598E606A31A;
	Tue,  1 Dec 2026 16:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A598E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Yz/Ws7Yq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eItLWzikG6zSzbg3dACZcByl9BBNDRS/iK3ctgEQ4OoucLu6MZI/PAOHdMtfg5NTnOD+FVJU7pQW5+K8ZEmj4Km5Iv0gsZHK88x7oYaf11wRBMYFZc9Nh685sbCUAHHYuyjklTNRMWu0fw45j37yiclKYzWRTrQYY4MTt0cnc5i2LIxNMmQJP5CNRGPW+9KAuhc59b0qWqPdENGVDRFH/eHCNihvx6vNxLME7ogY5HWly59RCIBO0iqm5vlAGrYItq2IxAWH95H1zwse+bbCGk8fMcm9XE7bIFPBSoe3pHg1RVNHaigP9Rp8CdtmDBkCpKPPRpgeJeydmg88qowAWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lKInoQceAh2Nz1KQwQYFw/KwIp+8BOY+17XPrZxQKw8=;
 b=h9CYzs/SMuyTz9I23gGV7TC0MLIdeWuBFr7N82tfcDvgUdNoDjS3LGP6LYfX+UwRlr8md28c/b3z6vHlzcJgQN+mDUw8c9Ux4argZfsIJ5YVZxrWSQwiw+BXFfUSl/bp4kAf+YLaxhKeXI2nD/yH0HCuihQrat7yZIcCD7zg9RHiMm65oDojLza2II3bNjKXN8PtJ/8KE/DwYZeEaRwZuMsTRnFCOmajpO8MwXpLATe1KarHWez3tnnVtZ6sOBmcTdsQdOzp2TGm6Ttkbi6ir+ZKq5TwCRPsAljLnhidTIkb4ZQiVk+L+fDvJBk2rY5SwcbJ8TFTHrPHXcs8jPfCvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lKInoQceAh2Nz1KQwQYFw/KwIp+8BOY+17XPrZxQKw8=;
 b=Yz/Ws7Yq5yhCBl0siTfNKjiRLKPLqY5SuG+dl6fTnoKS0kcG4Lh+H9AcC2jsepHNleBsKyMrY27u0ExqiChYL/EBR4yvy+y+mDed4DfIFP/uoADo9zyIXTkmXJpN7ZMP4Xrdi6HUCzVG19Cql3yL1BoINHiqhzn8jzSbxSMHrRTz3rAQrURvkOoMX5X7posuYOZ2L/F+w8/9z5/y8hLv7sLPFKcBJfboDeHcuzGqroDjznWQu8Xk7NVMH+CqnQ7f1kNEwWMWRkz9/z7mTMkLjBK8YCH8NPUOHgMY/mj9uxmjFXpJyX7sAS4Xz2xbV6BqU6qLjF2XTQl/I62fA6m79Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS1PR04MB9455.eurprd04.prod.outlook.com (2603:10a6:20b:4d8::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:40:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:40:31 +0000
Date: Tue, 1 Dec 2026 10:40:18 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: cleverline1mc@gmail.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Radu Pirea <radu_nicolae.pirea@upb.ro>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Markus Probst <markus.probst@posteo.de>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Michal Simek <michal.simek@amd.com>,
	Fugang Duan <fugang.duan@nxp.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Le Ray <erwan.leray@foss.st.com>,
	Lino Sanfilippo <LinoSanfilippo@gmx.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Matous Hybl <hyblmatous@gmail.com>,
	Miroslav Ondra <ondra@faster.cz>
Subject: Re: [PATCH v2] dt-bindings: serial: Move rs485.yaml reference to
 serial.yaml
Message-ID: <aw74coFR_UPvmElv@SMW015318>
References: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
X-ClientProxiedBy: PH8PR21CA0013.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::22) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS1PR04MB9455:EE_
X-MS-Office365-Filtering-Correlation-Id: 51573776-1ee7-4fb0-d02e-08df4fc9d038
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|7416014|376014|1800799024|23010399003|6133799003|22082099003|18002099003|3023799007|11063799006|260925021911599003|5023799004|56012099006|10067099003|260925021311599003|260925022911599003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	ibFLZYvJQ1GMRomLpll7ifHhZQd0y5/Okm3dP2qz/NA8BwQCjupfxTUfXwVNqVQBEQr5vB/LGBw3Keok5HqqwkzohM8xu4KT9zjcbi2jKIIBf6AdTIym2e6q30HPwc8X5YQ1dereUlOCgLMCHxH7ga4Md4nWRUu6zECytfQJUZTK1z/qfk+kMdJ8s3/IBrfr/mnuUTYLctqGmVPikEabbyVhKYnPMw+y6JCqHSpRTBl6qriKLlOZdAmznbuWplnGu12/935M/TGgWAsoHjUQa8KVzMA7abJE6GvvVTJjjnZWI+dYVTniXbWgxQivJVFLUU7RJuZ8nRVFOx0KrB29/2qeFLQs+4tQrjUyvd2QpapOzHu37n2fE28ZPfySQSj5JmBfIxvWeoSk4MBivsY3AlbsofLSDAh5ioG4aDPlg7kMBBhM2mPqv+Sb99540TSg5dSUb1eVoMFTVEdC7qlGbwoKj4K8gnuUY+uF9lMMVumShGgFZ22sN8bfc5Ek0piERQqwyNzDGa/1JTom04BgRpXQU4yFFBBT709sgmCA5pkE2HYWO90RMvBXvL3oe0c7aRSwjWjtgnXZXg11osbW+l2mwBikw44QZvPhHo4gy7Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(7416014)(376014)(1800799024)(23010399003)(6133799003)(22082099003)(18002099003)(3023799007)(11063799006)(260925021911599003)(5023799004)(56012099006)(10067099003)(260925021311599003)(260925022911599003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YUhGNTI2aDk0a2ovSER6WWFHZjVJZUdVbG51MzhyRlZqK09DMEhmaEE5aU16?=
 =?utf-8?B?RVBtMUdtMGJ2YlVob0ZVR0c3eE5Hc1lSZTlyd1RGQjlsUmpSbW5sbExWbklp?=
 =?utf-8?B?ZjBCWkMwdXdMc3V5U1FCWkloeGNZcmY4VXRsZEFSQWtRYk01aUhJWEV2MlI5?=
 =?utf-8?B?d0txUUxncGVqb3JKR1pPZzBvbWtldGNva1Jia1JpUW5PaTgyUDJKSkZOVHVN?=
 =?utf-8?B?SlY2ci9ML04wcnp2ZWtIUk1xU2RXd1NxVy8wRW41ZTY3cU5Zb0pmcmgxWjEx?=
 =?utf-8?B?Y3ZOZVdTMjlVOUJpT2dwaEtiTDRnOXRJWGdXeHFDdU0xYlJHR0MwSnhRMnh5?=
 =?utf-8?B?SE1rQWRmTFlvVHh6WXp2Vk1KaXRlMFAyRlcwSmtRcFJ2Q1UwRWVOVGdqZWNt?=
 =?utf-8?B?cFVXVEhpNmtGWlVLZzJGcGE0eEs0UWNHQ0dITUZ4QVNYQkwycVRwK3JQYmkw?=
 =?utf-8?B?dytEaFlrN1RyUUJxOWlpK0lJRTNDeUplSTNFaDRXckFRajJOaUU1S01kYmdJ?=
 =?utf-8?B?QzBlNFVKemZyY1MzZnNhQTI2QmZSa29RZzhvVEVjV2k5TW1IS05GcVpVaDds?=
 =?utf-8?B?VzdBYnc3a2c1RDJiOXV6R1hGV2FjRGxFTjJPaUtCMDdNZTJMSTFkZm54Nm1w?=
 =?utf-8?B?dkFUK1dnWHZsY1hnV2ZYZWJYMUFPN3NoS3h0ZVJ2aDVKdkN2dFJaK01FUzVo?=
 =?utf-8?B?cHg0WXIwOVFpTVZlRlhCb0E5V1BnOWRqYTJFdHBPL0VtbC8xTjR1TjF3ZUV5?=
 =?utf-8?B?Y1d0V2FRWG54ZWJUVDNGZlVqNjhSaUZzV0s2SVlLbUxoQWRxVWtyakN2M01R?=
 =?utf-8?B?L0EwYW5qdWZCaW5GVHRuTjQ4Y2JBc0EwV3grc1VvNS9Sb2xSVnNWWXRLWWxR?=
 =?utf-8?B?czJndFJSVHdlK0VuK0l0d255Nk0zVGl6RThVMEZnQTBtb1ZDTWdMZHU0Wkdq?=
 =?utf-8?B?SmpDTGhlWjNvQWZVcGFnaVlFYkZjOC9qelVMb0NOdkNCTllHVFRWZFZMOXJX?=
 =?utf-8?B?cnF4OUw2citHOWQyVzlEYmRJL2JOVDRlQjBjeWs3Sm1EZ1hBSkNuOUhZWGZh?=
 =?utf-8?B?WHlwTGdYZitsanFDbnJEYzVoYWpKalFzY3dqOEZhV25xeVIvdEc5bFp6NFYy?=
 =?utf-8?B?MDRrL3RlOTI2YXJmdGZtajM5b1BzazhKMFFpTmw4bGUwWkVzQURMSk5CL3dL?=
 =?utf-8?B?QUcrTkRMUUNqdXRjN2lJVDBPSlQ2UEJaaHNBTDQ1ZmJPTndNd3JPcTRBNFdj?=
 =?utf-8?B?c000TUU1bFFuSFpRYkZtV0dUdTc2M0pOalhaSTEyTW5xU290Z0E2bVBVNXpJ?=
 =?utf-8?B?V3BuOUgzMHpvRDZmMUJEdCsxYUNQMTlWZGJsVWpGUXBNZWZNTGFXRUpNbWhQ?=
 =?utf-8?B?N1kydkJnMWpBa2FmbDluNit4RzRjT2ZsbnllSk9sNVNYemdqVjBCajQ0cWZ5?=
 =?utf-8?B?T2EwMXhxWkc4YmkwVUV2YW5WdFlJbk5KQWRDMXcyWEpOQmZLcFhnSnpzYkpS?=
 =?utf-8?B?dGs0ZVExN2lyOGFQZGw2Wm9uRXZoTWdyQUduZ0NRcUlVMDM4dnNUY1VqbG9p?=
 =?utf-8?B?dTIzWlVOZTAxa2E3RkhXa28zQXFBU1Rxc0poRXdSS1VOa3R4WHcxUkQ2cXRO?=
 =?utf-8?B?ZzBSWEN6MnBHWHZPWHJET3hPTlZ2cW1BR2E5NXpXTVRmdHNveG91VzZVRnlD?=
 =?utf-8?B?TVJlM1dVemdPdThFTXp2L3lvSG43Q3p6VEVFcnVPaDdxZFNQMjNjWjFGTkxF?=
 =?utf-8?B?TVVXYkNrMThvVWJvV1lia0F3a1gvU2ljd3ZJQlN0eThYdHVkS3ZKYmp4REZE?=
 =?utf-8?B?enowbDRRYmVDQ2k2Y2liOVk5ejE0eFBBd3FjQmtnYW13d3BabURSV2U1K3FU?=
 =?utf-8?B?bXdEMG5uM2JHbVR5L1VOSmR1VmZzYVI1WnlzalNlMGd0YUpheERzN1VpOWVR?=
 =?utf-8?B?M0JNdzVyc1NqcWxEUUR6OFNidTN5L1pFVVhjbWZxMnl4WDdkQ09GQ0dWclhn?=
 =?utf-8?B?M0Z3V2pXZTQ2RHgyTnFGblROYUNhNUdsd3hTUXZ5MjI0WmpJSG53VUlMRDNK?=
 =?utf-8?B?aTc2QVdRSkZXVFN0bm9XNXlLbGRuSkg5QnRrVHlGNjZSNDlndzRYZWxCM1Fv?=
 =?utf-8?B?V1dhcFRJNUtHYmVjU3BJWDlTUzVEMEM2S29jcDBPbmYwaGE3YjE3OUhnZSsr?=
 =?utf-8?B?b3FzdTlGRTM5WWhUQ1lXcjArR0ZBSXRmNzN1eVNvaXN2ZkVkUTVVV29JV25P?=
 =?utf-8?B?RE1rNXJvOGRwbXBzUUVtSnlwRHZUcy8vcDREZHRHUkd5OS9IMGlrcWhIOXI0?=
 =?utf-8?B?aFo1dTRUbm02WTRjSmh0R2hGMWVXcGJrWFk4aU5malBnUFZ2M2RLeE1XckJP?=
 =?utf-8?Q?I9812+pv1fLajiVamsKED7J+80etsdTuPEqca?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51573776-1ee7-4fb0-d02e-08df4fc9d038
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:40:31.2517
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XQh11nIY6rrZLCqnAWdSKNp+4G1G75hr/X6dOhBBav3tZAaii8JtKtbPXPkdvqXgn6XEpSFq9R5QJXK0srBDmC5egEN7z17irG0XGtxMnb8GX9Sb5YimPysNVGsf+zYu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9455

On Tue, Dec 01, 2026 at 08:32:29AM +0100, Kryštof Černý via B4 Relay wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
>
> RS-485 support is not specific to a particular UART. The rs485.yaml
> properties describe the transceiver attached to the UART and how it is
> wired, so a UART binding should not need to opt in to them, whether its
> driver supports RS-485 or not.
>
> Reference rs485.yaml from serial.yaml and drop the now redundant
> references from the bindings that included it next to serial.yaml.
> UART bindings that reference only serial.yaml, such as arm,pl011, now
> accept the RS-485 properties; dtbs_check rejected
> linux,rs485-enabled-at-boot-time on the PL011 UARTs of a BCM2711 board
> used for RS-485.
>
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> dtbs_check rejects RS-485 properties such as
> linux,rs485-enabled-at-boot-time on PL011 UARTs, although the driver
> supports RS-485. As Rob suggested on v1, the properties are not specific
> to a UART, so reference rs485.yaml from serial.yaml instead of from the
> individual bindings. Thanks for the suggestion.
>
> An AI assistant (Claude) helped write the commit message and this
> cover letter, following the commit-message, find-fixes and stable-tag
> skills from Sasha Levin's agents branch
> (git://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux.git agents,
> d8d07dd58c62).
> ---
> Changes in v2:
> - Reference rs485.yaml from serial.yaml instead of pl011.yaml and drop
>   the now redundant references from the other serial bindings (Rob)
> - v1 subject was "dt-bindings: serial: pl011: Reference rs485.yaml"
> - Drop the Fixes tag
> - Link to v1: https://patch.msgid.link/20261121-pl011-rs485-v1-1-0d18008f4a12@gmail.com
> ---
>  Documentation/devicetree/bindings/serial/8250_omap.yaml        | 1 -
>  Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml | 1 -
>  Documentation/devicetree/bindings/serial/cdns,uart.yaml        | 1 -
>  Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml     | 1 -
>  Documentation/devicetree/bindings/serial/fsl-lpuart.yaml       | 1 -
>  Documentation/devicetree/bindings/serial/maxim,max310x.yaml    | 2 --
>  Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml    | 1 -
>  Documentation/devicetree/bindings/serial/serial.yaml           | 2 ++
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 -
>  Documentation/devicetree/bindings/serial/st,stm32-uart.yaml    | 1 -
>  10 files changed, 2 insertions(+), 10 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/serial/8250_omap.yaml b/Documentation/devicetree/bindings/serial/8250_omap.yaml
> index aabacca2b2fa6..b3c1596873349 100644
> --- a/Documentation/devicetree/bindings/serial/8250_omap.yaml
> +++ b/Documentation/devicetree/bindings/serial/8250_omap.yaml
> @@ -11,7 +11,6 @@ maintainers:
>
>  allOf:
>    - $ref: /schemas/serial/serial.yaml#
> -  - $ref: /schemas/serial/rs485.yaml#
>
>  properties:
>    compatible:
> diff --git a/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml b/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml
> index 375cd50bc5cca..efc9cfc586ae0 100644
> --- a/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml
> +++ b/Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml
> @@ -127,7 +127,6 @@ allOf:
>      else:
>        allOf:
>          - $ref: /schemas/serial/serial.yaml#
> -        - $ref: /schemas/serial/rs485.yaml#
>
>  unevaluatedProperties: false
>
> diff --git a/Documentation/devicetree/bindings/serial/cdns,uart.yaml b/Documentation/devicetree/bindings/serial/cdns,uart.yaml
> index 11292de42c67b..3c90c71fdb26f 100644
> --- a/Documentation/devicetree/bindings/serial/cdns,uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/cdns,uart.yaml
> @@ -60,7 +60,6 @@ required:
>
>  allOf:
>    - $ref: serial.yaml#
> -  - $ref: rs485.yaml#
>    - if:
>        properties:
>          compatible:
> diff --git a/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml b/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml
> index 9c6dc16f88a6f..3d66fd55f645a 100644
> --- a/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml
> @@ -112,7 +112,6 @@ required:
>
>  allOf:
>    - $ref: serial.yaml#
> -  - $ref: rs485.yaml#
>
>    - if:
>        properties:
> diff --git a/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml b/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml
> index c42261b5a80a8..6e1cd91ddd015 100644
> --- a/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml
> +++ b/Documentation/devicetree/bindings/serial/fsl-lpuart.yaml
> @@ -10,7 +10,6 @@ maintainers:
>    - Fugang Duan <fugang.duan@nxp.com>
>
>  allOf:
> -  - $ref: rs485.yaml#
>    - $ref: serial.yaml#
>
>  properties:
> diff --git a/Documentation/devicetree/bindings/serial/maxim,max310x.yaml b/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
> index e598dda4d13f5..efa7127c6e73b 100644
> --- a/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
> +++ b/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
> @@ -67,7 +67,6 @@ allOf:
>      then:
>        allOf:
>          - $ref: /schemas/serial/serial.yaml#
> -        - $ref: /schemas/serial/rs485.yaml#
>
>    - if:
>        properties:
> @@ -88,7 +87,6 @@ allOf:
>            description: A single UART channel of the chip.
>            allOf:
>              - $ref: /schemas/serial/serial.yaml#
> -            - $ref: /schemas/serial/rs485.yaml#
>            properties:
>              reg:
>                description: UART channel number on the chip.
> diff --git a/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml b/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
> index ab39b95dae402..880f7adefd1aa 100644
> --- a/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
> +++ b/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
> @@ -82,7 +82,6 @@ required:
>  allOf:
>    - $ref: /schemas/spi/spi-peripheral-props.yaml#
>    - $ref: /schemas/serial/serial.yaml#
> -  - $ref: /schemas/serial/rs485.yaml#
>
>  oneOf:
>    - required:
> diff --git a/Documentation/devicetree/bindings/serial/serial.yaml b/Documentation/devicetree/bindings/serial/serial.yaml
> index 96eb1de8771e9..ca62b3a606ed3 100644
> --- a/Documentation/devicetree/bindings/serial/serial.yaml
> +++ b/Documentation/devicetree/bindings/serial/serial.yaml
> @@ -19,6 +19,8 @@ description:
>    where N is the port number (non-negative decimal integer) as printed on the
>    label next to the physical port.
>
> +$ref: rs485.yaml#
> +
>  properties:
>    $nodename:
>      pattern: "^serial(@.*)?$"
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index e2ca126d58ba8..f669262f81521 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -11,7 +11,6 @@ maintainers:
>
>  allOf:
>    - $ref: serial.yaml#
> -  - $ref: rs485.yaml#
>
>    - if:
>        properties:
> diff --git a/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml b/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml
> index 2ed526139269c..6f5598d139c77 100644
> --- a/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/st,stm32-uart.yaml
> @@ -78,7 +78,6 @@ properties:
>      maxItems: 2
>
>  allOf:
> -  - $ref: rs485.yaml#
>    - $ref: serial.yaml#
>    - if:
>        required:
>
> ---
> base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
> change-id: 20261121-pl011-rs485-6e5113a8faad
>
> Best regards,
> --
> Kryštof Černý <cleverline1mc@gmail.com>
>
>
>
