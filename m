Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797054727;
	b=J/u9ZWarunDc+xsi+6MwUep0NjT2miBAi8bAkCLCnlvPmn5L1OLQjazS1GiPJ8PnXfly
	 70OZGhyd7OwI/Bay2d1TjGD2yfBJImez/fSk4iLc2SmjXNuWDS6Ke+WpyrItTzLWEWXnC
	 f+oUJsxsd9wObzgrMP17LmfXkLAnOO3TewPNPE7MLXS0pDufsjIB6I4WROecjlI2nvJ/o
	 Fm2XFMq8mwISRHRuqWClq7nvOUXY0nQ+erLFhT6vlrfUGDVOjkubCDJDFM03Oa0utXz8g
	 KKV5XQefMyTSGPCc/ZoOY2TrQl8LefMLELiYyjmPK0kvkxHINqojqKyf7w3zFHo576Q==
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
	bh=86jqwfQEf5Hr+cLDpBv13/WrjuIS1k5g0Ck0q2QlEGA=;
	b=2UQw9HxBpS3Plv3oKTp0sey284ogmT6IVvnzF6l+rYMa8tL4qcwqyvQ9KIxONwFz7+Bz
	 tOjmV4IHKyK2yNaOB8P57kU7EFO7CLjG785CiJHJXBKWqjaAYolFDdMFtedPpv492+iXU
	 5pVc9UDxSlUvjKMsvfNlJesvaf+qN8qWJtf32/Wp+elfwdDO7Pafg0zK2y2ANfnx82xXX
	 YaGrxJIX7gmT7p0zBXCjrgKlwfLZarQSoPkMZzER7LHu15iFiVD19Qt0MNFAtt0suJcbw
	 OAUCDZvVBQSc4vVUtf/cRp6Lqf6IfvR01W9wtHeQFghsL12JZ6bjuJJtc++/0UyOZCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=PHKD1ro9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.130
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023130.outbound.protection.outlook.com [40.107.159.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55336606A325;
	Sat, 12 Dec 2026 05:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55336606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=PHKD1ro9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RSC51ygbAtzEuclrnJPl/MKiaYmsayqIAn8+6AkO0WpNvxlwT06ktAx7yXfYvog6z+VcAeKQ1lMQBdZRr3O1sqqAqT8jLUUwMSZMDg/fWRjWkIrlFqC2w8Ktix72n1+1MVUGWedZTtuQYf14kQmG1C8e16xidxnnYiFSXze/pNO/vYTsw6EV6qcFtwr8niK3Bo6Ukb6lKdyKq5M+aDq15WR7OZjni1uuFE8AdE1qy5m7d7cM1elLLdN1GIffS7NS2k+HF5r005OBezSE+VdjYTGXWGeDZ+rrTzRm7oRcldpjDRG4tgTJ64wiC1eyjYgzW2akwwsB9mdNO0qktTcH+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=86jqwfQEf5Hr+cLDpBv13/WrjuIS1k5g0Ck0q2QlEGA=;
 b=i/QPjVFE3/VIbhzBGcdCKt7OSCX0FyQDPepixlT9gapg8T99Jfj8nwXPNWZPniIMcOaXBwkQdINkTwaD6XEdBTNEdFSHExjTEd8kwxMTz2e9qDk1OjutTPyJKdqK4MWETqBTy4mRXDOef9Hy0K9W2uB8hhA/Jp0g3fYUIXalWtpiX0mL2zGmeykURuUcxd7aMUfczFgBCRtUO3FWdQyNp4paTsrcM/5tSVxB+wuxzaPrSKshUcqwQbA0CQD7pL+SVnmpNgvxpssOci+xNvEOSIJ93Q2Y8YofbrgslynNFEiMX/10NNrHXmgHs1UbfGluWKJhSyh2PWXgJzrncRsC4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=86jqwfQEf5Hr+cLDpBv13/WrjuIS1k5g0Ck0q2QlEGA=;
 b=PHKD1ro9bywGDRz5sIiY/LjVpXudx3cBQU7MmbXVoZocb6CbjugpbphvajWBbaT4d5qOo2jCJOw/eG37w4yopjNgBdoNlUzClxR25VoJJfER1r4ivtEJuMPgQUtW5IVdxs5yU0Z/1XuOm+3y32RCijlYoNfsrc8bI50tglEon1+G4lzhZElSFKvZR4DFDct98ZRuQ/Q54VT1PJn5Hkr03ALCzQZnYFYjaASA2xNcXUPQOcO5KS8JrVVW3Kv7biE31HRh4QJwPWxS2ITNs7Ve5E9dbJB5bo6SxNQLg3PJgj12H6ZI2YR7RK82grhAIuxUsyzXCyoJvbpTp2BX5nEh3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AS1PR06MB8588.eurprd06.prod.outlook.com with HTTP
 via P2P; Sat, 12 Dec 2026 05:52:01 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 05:52:01 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Sat, 12 Dec 2026 05:51:52 +0000
Subject: [PATCH v2 3/3] serial: max310x: hold the port lock around the CTS
 change
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-max310x-teardown-fixes-v2-3-32c637efcc40@vaisala.com>
References: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
In-Reply-To: <20261212-max310x-teardown-fixes-v2-0-32c637efcc40@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>, 
 Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797054718; l=1228;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=KqBa0PCUJhHHO5B6pYavlZlkkjyTYrlMHLLw7LnQPnY=;
 b=eB0VOdK5cqEdJAWCk1rOsLeDY9NY/jX5Imx6dg7wATBJVuksVH5nNXanF6lQV0OeAHWaie18/
 UV5iv9oa215DBFqEj++FfeIYwXKmmK+y6OoTuZNBTI/IbVYw3mhFk0f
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AS1PR06MB8588:EE_
X-MS-PublicTrafficType: Email
client-request-id: f3d6e007-52fd-4a30-8e64-dd39c99cc6e0
request-id: e5737767-0ad9-4e3e-102d-08df58140a26
X-MS-Office365-Filtering-Correlation-Id: e5737767-0ad9-4e3e-102d-08df58140a26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	GLDX7z3nX2cc9MngcMBOBrLOHc9UhTx2xU3dpTJLcWSc/ZN3uhEjhKIA1VYOfHH4woQoZuo35Hly0Z/SYOYUVj1JobIixvb1UCA4/vQoZ6HKqXVIfjx50BjGDhqoRsVN+zkO7bBwYPtvUyc+0TvcMRCWGh5qPR+KcD4I8D1brhhgAW8zzcERvlZgFN6Don6JpC5QHSA0olrh5IepVhj4bc8HOJYgdteaaYjh3INAwY+TEx2BK8KUYA2EPNWVNWLWe60aHxqaq58f2X1XDVAeKC+xdp5BgnuUOaiSG4ZMJhec7a6NcW/5JCffpA+ohlli8yDRrl4uTLvzWBurWYjp1XtdE8LhfPzsfnyMTpnDXoCCgJSoU6r9NEIke9HVE+8d9Uex25U0vtQeJ73vBd612D4d1Y+/1ApAcsE8BkFdorejkLJ+yjavl9RT6EJE+j3dMWVmKL1qpMI5DedBsB/DnSPKk3VFGr1mlwwIv7DuTmAWARzu3++sv/qUwWq2dJtHhuzX1YqrIukzbGNPj0gzn6C1buhQb9LchFxOonuDhG25Mzx++p/dCknJ6w3Cjhfz4EotjoMDuzsLXqOjJK7MKJX8IHyjdhKl4O/jSkaPbIFrGGOzEuSvvbTXLpvX5iQDerDfCufT4esdz+8zHzlOen51d5dMTrsM3ZLZhdObhJN9ctqgrwKgRuZRXBOLVTizlJJRNIlktI3eBUyxcVeuW2ylTSYkHCnGRrtBB95lM+0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3lnd0ZUQmRLSk95V2trazZMaUhybUM1V2Ywc0VWOGlYRXRScUJ1cy9VVlA3?=
 =?utf-8?B?S1pzMitwMEsxaU9PTGFCYkM4WWdFUEg4VFZmL3RrZVYvMmMzYnVPVGFVcVBC?=
 =?utf-8?B?dnFERXBiT0JlbC9nMzRhalZ1dHlaSzNhSnlZQWpzRm5nK29mMUtGdFU4SXRZ?=
 =?utf-8?B?c2pubmdoKzJiUko1cGFPZE0vdzQ1cVZ4ZUNmM29ZbXo3aHpjN3BnNHk4eU9B?=
 =?utf-8?B?ZFlNaWJ2YTdVRW5CVnhBK0M1OVozZEZqekpFdUoxZ1lnY3VSV0gveXJabmlD?=
 =?utf-8?B?UXJkZUI3YVBCSjNqeTg2YUcya3RLYkRKa29YZFVRTEdwZ1N1L0FNbDRQdHJP?=
 =?utf-8?B?R0x1bEQzWVBXWkorek50d1VuLzZabHFVaXVla1U4U3hnVmZYSG9ZNnYwUGg4?=
 =?utf-8?B?VExoZ1VtUitWeEVvZnFoVEdDaHh2ODRYYTF4TVJFU200Y1JkOHdiclQ0eE9s?=
 =?utf-8?B?c2M0VVdkdGp0NFVvY1hDRE9Vd0hTWlQ2aVdNc1lMdS9FRnEzU28xVy82eHlh?=
 =?utf-8?B?RFdRVzRsUjhQNUpKOGVpU0E5ZkxrQVU1bFZoZndiakU1b3hhWUIzUnVXaHlj?=
 =?utf-8?B?U0pETGhLa3k2STYyVlkwQTAzd0twT0RIWWJDQlZLNm1WYkZlM011T2JDRzM2?=
 =?utf-8?B?V1I0NjZoNDZsVnlhL0Y4MUEzVXpHQzFhcXlIODVMNzREQVhWbkFZZFVLM1Iv?=
 =?utf-8?B?R0ZaMXNnTlFrNUl2S1pCRDNRdjVBOTd2QkViVWZnSG1sNno5VmsxU0VmYm1n?=
 =?utf-8?B?cjhMei9TT1d2cDFwaU9OeDhQMDVjelhXVWEzTjVpSTAwYmk1VnpuRHB1NERX?=
 =?utf-8?B?VCtQVEc0alhzQTdXdjVMZC91UXkxeVhEczJ2aG9zOFg3SmIvNEZoTFVwSkhG?=
 =?utf-8?B?aVlZYnViUnhmNmJTMzVmRFNVZDdlVXhrT3VDaHpzQlJmN2F5OFJrT0dzbWsx?=
 =?utf-8?B?YSt4MHhxWkhLZWthSUFJRXd2MnErbmt4NW9uMHI4MDJOK29qV3E2UThPZnNT?=
 =?utf-8?B?eXhjRndNdGpScHRKVDY3dG9aZjE2Y0xPTGl6cTFQRDZvZWlRcVNObnFnU21z?=
 =?utf-8?B?R25yMEZWby9OdFRlNGNqM24rZU96VWZSRWNBSDhSZ0NNWlNsWGwxTzVXbWVm?=
 =?utf-8?B?NHM0elBVMlZIRUFBYjlYTDl3dG9XVG1JVEhUcTN2MXJmcjI4Z0M4ZFNRcHFH?=
 =?utf-8?B?ZHp3V3p6bXBKSmdmTHJiVC9PMDRwMUxib0VzTFU0Qk10cE8vWUMyRWdmK1ll?=
 =?utf-8?B?MXU3Z2NaNlliTFROcHFWeExZaFA1TmR0NVRsRGFEblhWWkMrMXBWT3prTTBa?=
 =?utf-8?B?bkdDWWtDVndUSVc0ekZmbWdDZ0t1bFZPbUNkeFlGVEdsWjRVSmdXTTIvRlFC?=
 =?utf-8?B?VjlWQU9CRmdNQlpwRVZUVXZQZHFxditYQmNSNnZOb1dJL3NMd1M2cjZJbkt3?=
 =?utf-8?B?RUhGb0M1cU0vaHpxeG41dGE1K2RwVzNFSk9OZmNhR3JZQzZNcThDVWdic0N6?=
 =?utf-8?B?bUdrTkdsbmY3ZFdtdUV6RkR5RWgwYmdzRFJwUTMwcXpxL00zYVR2TVhZV20w?=
 =?utf-8?B?NGQyMEVQbFJSY1laZU1BbUViZGZTckY5akR2dExjQS9hOGx1cjYxVmg4MTJB?=
 =?utf-8?B?RWJOTjR0WVZ4aHRQWnA1enc2alloSmtVdEVFaURPMUtqaXVFaUhOYmtUdFdv?=
 =?utf-8?B?ZU5DdGljRGw4Tm82QTNGL1NYazRlaGF0QjFwUHE3RzRwNG5ONnpPR1hSYkxI?=
 =?utf-8?B?VjFxSy9tZ01adkpJNklraWFjL0dlaDcweFVVOC92dDlDZ3BjU0I0NmdlNTlk?=
 =?utf-8?B?OW9qVWJOTjJzaEtiRnQyNkNUa3AwdjJMOFlFY3hyWGFsS1liTDBCVC9XZlJ1?=
 =?utf-8?B?QmVsVVF5aDE2YVZMSmdGRGtiUVEwRTZLSHFrTnV1S092UnZicEVKdlFDSm85?=
 =?utf-8?B?ZXl0SGcxMTh3UkJWOGV3UWRSTHhlVnlLWWZsdTQrMHZWTG9IT2F3Z3ZRckxl?=
 =?utf-8?B?c05Xc2s5ekh1WXB5d0FUWUE4ZmVTUG12MjV0K003bkExZmFiUlNUY2ljUXFj?=
 =?utf-8?B?WDlpdFJsUXE2UGRZZ25veUI2OFNwUzc3YnpLSFFCQjZySWJOREY0NE9LUW9M?=
 =?utf-8?B?QWJwLzMrUW1oaG5FdTFyMjFhTkFHYk9XWmdaU1NQWXJQYUJHMFVKbDR6THFz?=
 =?utf-8?B?blBXUTJveG85QUc3UWw2dWRFV1JjeHkzM1FUME84QVZmOHhSOUhkeWl0ZjRK?=
 =?utf-8?B?U0hWblhWN1E4VGx6YnMzNHFnaDFhb1RRbWJzVW5uVnhGQzZsOC9DbVZxMi8w?=
 =?utf-8?B?a2FyUWU5c012czVaVWYxV0xvSi90LzhNU0hoTnFSQXVZb2NPQW9VUDV5aGdv?=
 =?utf-8?Q?Fq8Z28F3G6DXD6Aw=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5737767-0ad9-4e3e-102d-08df58140a26
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 05:52:00.3198
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wK2YbCdasbO3dFh9G/rIHgMYE6DpJZ4AB0i/e1cdZufIKaHX1hBOVTYtB7J0Id+obi+pypbc6AsBZLpRiWXCK59MqpKiQRn4KkYp6FuFs/8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR06MB8588

uart_handle_cts_change() must be called with the port lock held. The
interrupt thread calls it without the lock, which lockdep reports on
the first CTS edge.

Take the lock around the call, after the register read, which sleeps.
Use uart_port_lock_irqsave(), as the delay timer takes the same lock
from hardirq context.

Fixes: f65444187a66 ("serial: New serial driver MAX310X")
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index 71696a049be129fcc8907a8d22ea39cbcf39853f..6ba754e9b3b020d661013bb49158e21c6ab4739c 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1043,7 +1043,8 @@ static irqreturn_t max310x_port_irq(struct max310x_port *s, int portno)
 
 		if (ists & MAX310X_IRQ_CTS_BIT) {
 			lsr = max310x_port_read(port, MAX310X_LSR_IRQSTS_REG);
-			uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
+			scoped_guard(uart_port_lock_irqsave, port)
+				uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
 		}
 		if (rxlen)
 			max310x_handle_rx(port, rxlen);

-- 
2.47.3

