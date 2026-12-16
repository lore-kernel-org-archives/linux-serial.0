Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.142
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405397;
	b=yqQXFANCBGBUMD0JWDlD4XI45hrh58uHzPzEG2o5psy1R1ROB07x+yb0tz1xp74oylS9
	 9Y3WU+KSYuVjDpS0dOJh7sCVolQ+ZKbKjIfZRLItHgQKqyVlBx6/M56gmwQorD5XN3HmV
	 bIG/uuEVP9ZykLESqu9sfKiYS07DnfDibZX1o2TXFs/YI8rwLqJMXf3gNYt6eYw+Akeae
	 UJFpnGiZ/PhaazMYZFLGJT54EOI1DsFi0HuhZ1cJBI71ExN/Jqjc4zS4KzHQjh7Ug/OpY
	 yqdNWvZe5sOr8dIqtO0fnFKr0GsF+9SIXJDsT7r7TxRXUgKyw2FO0UYAa1DHSWW6TIw==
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
	bh=BmWtciuicJexX8pYpqorFd4RIEk6AszzUVYCz2wdNq0=;
	b=OL1a/ZHj1Uc0nlALkdjNTvPilj6aMKlo61IxMvO7jvR7PG1xpFSvIi1nEzu4PRLomlCK
	 ois+iCPlJALuw79s2tWkE4c7QrXZW2CJfaAO+8DHO+ahVrU2/JcMdYW+ZKgjgG3v2XCHu
	 izqHthCsN+rm3n8wacpXG2byGsRAdpQyIKzpBsBrSjCzxqtamBMH6ijxLOmvUeIRLhwpi
	 AYumjM9inqii7j+UFwec1NteyeQZwwIv54y2NkBLRa3M/YFcxW6GWAx3F1Hgu0p6inuiH
	 Pu6CZYYiHBKn7Z9JqJh3OhbddRGRBdqEIK/Xubr1e0hOcIxZ/A3NfTFadnePR5O+4bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=zjTfGm2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.142
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020142.outbound.protection.outlook.com [52.101.84.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36443606A320;
	Wed, 16 Dec 2026 07:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36443606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=zjTfGm2T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gNNwXfC/l2FDeUnLAN22W/a99uP1DGTOZKLgNXlHJ6H9EZbg3dRyhtMEdAuAoSQzT4GUerEO4KmbPEgteW431tG2ECFLXbxLpjRkngllyd91xL1alMzAKCz4/Yfz6K4Ew7Vk7+eYfX1IlqJhdkLkpHmEiFiyTAvFectg4Z+Kix1D8cuMBRQasMfEIvsl1q/cBl2nlpiDH8Sfy++pLQheES4usPSmmmMyWLwJx9qjaI2Ohy8HHHkT+U6d96/LE8UKrYXPVcJO3B1VMvbc0uAtsXM6WX0gXKvpbtvW2D1NbfSRNMKfuPU3J08AHrqlXiMDoCc+eeHDB567i20wckRDXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BmWtciuicJexX8pYpqorFd4RIEk6AszzUVYCz2wdNq0=;
 b=eOkyg1/K6xmGbekx98ihb68b2c7OpTNvvjiLuHgYkKO3QGZx/xn3DAlXFtcslJajS0pXaaUyltVOQkHPhZQ4o5VdnYpBSjN043Md8YMlqeAH6NEfLdcl20eFry1TmOBKD4dQdEu+MxZYuyetyqfuAaHNkDZpO2Yq1bgnEW44rg17IMQ14QXsrjVyB80fbvuIjCvqfT1B+TdkdxriMNG1WdI6RF+XIyAJAziPbbKfzAP3jaTSbDNWpP0nTYrDnpKv48lrIsGDKPv3OFPICRSOKSoQbycfYYuWNtFYC0+RjCVSqOxri4jRknA/eMegpRdGRrzgciG7pBUgo67+2BZzSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BmWtciuicJexX8pYpqorFd4RIEk6AszzUVYCz2wdNq0=;
 b=zjTfGm2TAdsU7N1Dz4rDzVPQ1UnMCvCWhAjZqIyf9opkVcJY/SJJQXmOEaZpGh51e5w1uFhgWMg9mkqc92WD4P6bs7YpBgkIYh/h5WCuBgaC3Y3T2CuNfOmWbArYz7o1uXzNGGp9Mc7GylKmeUkD0PRErPKrn5vUByH+YFBC8BA0o6un7fpfnOrFTcsLIUzJ7Li1SBv7AgWwb9LlwHTLEPfKNCE9M6E9h28H5OXXns/z0PH6Oeba6zN0AbOCLcycTJkcrOBRz3nWLT3CXnIPILGi3m6ApQ3FXcxBTFosHpMqORX9fkeRDytF+U4hKVXYedO6SjqxX2E3htxUHKVZKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by PAXPR06MB7503.eurprd06.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 07:16:30 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 07:16:30 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Wed, 16 Dec 2026 07:16:20 +0000
Subject: [PATCH v3 1/5] serial: max310x: do not advance the TX fifo past a
 flush
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-max310x-tx-fixes-v3-1-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
In-Reply-To: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405389; l=4626;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=S2OvnDxGJPvlk7qNOgsAQ6p/zqXur79MioFYLRixn04=;
 b=+jSmJ5hxQ24E/c9MWPfWkmCCmlxF7usgjP8rRowh9Zy6f6KfcflFBbl7IGhwXyYJ7EL/vzzSg
 GVMBwfTbHKiB7Md7QH7jJ2s2zTy7oAbArpra5/yjJBgrg31PCKT7vNa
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|PAXPR06MB7503:EE_
X-MS-PublicTrafficType: Email
client-request-id: b98fdbc3-b6bf-44a9-a592-019ea67b75d6
request-id: ee080fd8-f317-497f-4616-08df5b4481fc
X-MS-Office365-Filtering-Correlation-Id: ee080fd8-f317-497f-4616-08df5b4481fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|23010399003|366016|1800799024|376014|11063799006|261022105027099003|261009223027099003|261021123027099003|261022075727099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|10067099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	+t/Pyp1iOkz4w+113A7boYCag6ekns8WuMf13ZPnS8kyYheHFB7EBaYbzjzqnxP2Dv58SwkaVprfK/Ob6F6cpCPSKt5kgKctQOFxYUJxE0XC0YOEMSGB2Kbpz2NJU0nSLaE3ZokOpR6thJ8SNFRaZnZQZWD3BBZMkZXxqwoABxMtNTnhJI05fRjHieV8LUjPd9vzfeOaKsNhhommUs1M3sgetmWD3LUo/hssugsQ+P6qrEHPKBkT+qS6qKq63IXu8StgXsmeURzkRqz64onh7VTccEipow8Rdz3BgkwGCE6msd4mOF4XtAxiXLSUcn7JLWfFn2+sJatnoi911hvKNQ36TW1UsZO3jN0f2hEweH3PY0EmwNpHbLTQ4rd8gplU+zXJ5UUSBfZgSsz3znWoWejK5XE+FflsN06WIqwWwe6OyaFizzyx4ChBjY5jjwY1fKpKBYd87jzY5S6hIjPOzJd11ihj7wZL3wCMSLPO5pmSKa8DMBWoJpbvAvY4xeK9uWvy5y1Y89+aiPgce6YsnF4ak+S7uTcHR0hTPTN6lFMH1GWtG6exb+EF+DEvQ2pXDpvzpr1Uc+PQSfLFWGLz/dR0JhI0QjAqYNsh5so1byDXiFlEsZCuRH0DUPUp3lY34PQH3soogyS451WYwiClih9jPb7itnDqcVr3c+D/90xLVGoRInBrAc1ocGSgoRj93Du3AAx9HEx2DUkT/KXR3UaWIElRaALPjkXsKKglgts=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(52116014)(23010399003)(366016)(1800799024)(376014)(11063799006)(261022105027099003)(261009223027099003)(261021123027099003)(261022075727099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ckdiOWx3VStjRXRpcmJLL0puTTBmV2ZPQVNydGt2SkloaVpQZW9WWkVPR2pI?=
 =?utf-8?B?VVB2VmFDeVh6dGtVZVg1bTJPNHArN2I5cWs5V3VSZEkxem9LZ2hkejFpVVg5?=
 =?utf-8?B?NFdjeHAvV3kwbUIrQ25IVTBlOGpHMUtOT0s1clFsdTlFbXRhd3ZTakFwN1JG?=
 =?utf-8?B?eUNMUGtHT01FTjFqZGQ3bGJBZG9oMXU1Y3VnYW1zNkF3ZUpOeHBoZjJFMW1H?=
 =?utf-8?B?RkNUKzl4UXNsVmF6VXdZYktWUUJycWlpenRYbDV2d2JOakVSdGwyeHcxbTgv?=
 =?utf-8?B?QVU2U1RCajNCdlIyTzYzbVlRaEZWdEl4WGVCemtXZ2daai9PeXlZb29BWXB2?=
 =?utf-8?B?SnF3aE5yMmlueWxqbjdiRms3eW9xenpxNnlIQktlMy9heldFaDJPRjZscmp2?=
 =?utf-8?B?SU1kNFF1YS9FcW8rVUhKekk5YU9UcHh5bnZLcGlyNkdkcDFzNW4rcWZ1R3Fa?=
 =?utf-8?B?UWU1Yll5RVdCTnVmUk1SZkNTemRONldTaTBvS2wzNzlNT0FPbElXSWtKemxS?=
 =?utf-8?B?dlVXZFJBTlU4OHdZMnc5NmtRQUMyRVZHZ0lYcEYxZ3hEUjdnK2dOQW00ZzJx?=
 =?utf-8?B?VFFqQUlCbkMxWW9FeTVFeDRERm80alVaamt0dVdVM0ZPUlE1WEI5dFFGMVBD?=
 =?utf-8?B?UHBOOXY3UWpvRC9ic2NLUjRKSmJVVFJ6amZjdlRQUndickl6eXBPc2ptUXRz?=
 =?utf-8?B?dWVIVGk5em1EUE4vV1hvRFRzWkhhdHZxY3RxSDlmUXJWNmVzRUZ3bzhtSnhJ?=
 =?utf-8?B?eVEyWXV3Z1YzT0xsZzVsM0xQTlBoUVNjbktZNDBhckpmaEFDMUEzZWZsVVZU?=
 =?utf-8?B?SXBkd1FPZG9meUd6QlBuU3BVS3AvTWpBV0gxa09nZnh4SGNyWWJSNDBWWmtj?=
 =?utf-8?B?TmpvY2JtSDg5b0hvdU55MXpteitSQ3JVcjhVZGxnZ0UzK1VobUVZODlFSE0r?=
 =?utf-8?B?REZlRXYxR3Q4YkJRczdSRGdjeG92UVh5RWxHbWs3RmhVT0lEMkMzczkyRHV6?=
 =?utf-8?B?M3B0dUxoeHZuRzFUMS96N09yYncvZHduWVNqZVJMNXdmTnBSeTUrN1Z2c0l0?=
 =?utf-8?B?RGhrTnpmVDRzN3ZaRFBacHNLTlh6TnpxUVVVOVQ1S00rZFdFb1FjMVkrSVVC?=
 =?utf-8?B?VG1zWGVicWZxMWVwT2lIZnloNEdQa3JJZk1IMDNrcWY2Z1M0djl5UmQreU52?=
 =?utf-8?B?N1RMOVlUczZiNWhhY3dLTzNNY3ZTelBZdks3MTlJR1hoTm95OURIRGZ4ODl0?=
 =?utf-8?B?QnJBMFB3RlBWTW51QUUxZ1Ara2o1NXAxVnNnUzBQQyt2K1FqczMxOGZhV2oz?=
 =?utf-8?B?U3hYVjltdlQxU0h4MGpvR0VZTTZ4Vm9FWkFTTlJndFJJTER2V0p0dGpMU0Vy?=
 =?utf-8?B?TE82SjhpbEVPYlFFSWtONnYrQnpNZllrZWRXaDhhQVluZDdHN0NVazJ0RWxF?=
 =?utf-8?B?OGtYTFd2b0hLOWwyNS9rekxLZ0NXamJFSk9NQWtVRCtkR3VmN09xdHFIdnl6?=
 =?utf-8?B?MTdiWXRwdzBIZUZrTTZzdHZBWklWUkQvK2FzbmF2aitHU0VQTkJaMWpIN25F?=
 =?utf-8?B?SVlhc2c0NnpVNFFoNHFzc3d5ODVCSmo3Z3NZVVVRMTEvL04wZ3E0bXNLWEg1?=
 =?utf-8?B?YzlpVWpkajlUdnNiZ1daK0VaTDl2cnhBcDlsV096RFV2cDN2UVBINnNycU4r?=
 =?utf-8?B?MDQ0WmtuQXVKZ2QxZTZ0TEI2M3cwRUw0MjhraHFGOHgrSDlVTUp2OGdDdE9r?=
 =?utf-8?B?ZTZEWEVTWTB2TSs5OWtGQ3FyNlk2OFVyMTR4eUxCdEJxRVUzK25WTy8rUWph?=
 =?utf-8?B?TTVXaDhhZEowTk9WTWdCOEgwMUVZK2dIRXBycDdIbzhRUktMQzluRTROTmhv?=
 =?utf-8?B?L0lWSysrakhMbHU2dlJGT2hyeWZCeDN4Z2ZuOHpqcWZoRyt6MWdxVm14Y2hJ?=
 =?utf-8?B?VU1LZjRPb083ZDM3dDg3MU9vRmlyaVdZQVQ2ZHo4bkpDMElKWlZOOW13UWRu?=
 =?utf-8?B?aEJCTHhCYW1DWDE5Q2FHaWVvZmpLeVBQOGk3SFF5WG5Lb3FvdzB2M2tjUXdB?=
 =?utf-8?B?MGt6ei8rNHZxeWRtK0QxNGQ0aTRaT1lRNGxhellPTUFTdWJoQTBaWk1uSmhl?=
 =?utf-8?B?SmszYTVvS0J6bDJUL1NpMFkyY3U3WnA2eldDYzVDNDdhZjVxWWNpRXBDVktn?=
 =?utf-8?B?ZzZxODRCOXNCMFQ1V2xYR2xPZG9xSThqb0NueElIM0J1dEMxUktaUUJ5eHlu?=
 =?utf-8?B?cVNKQXFCU3kzVkNwaXNxNE1vMytuTmg5OFdJYXFidnJ0K0hjbGg4WFhDWmo1?=
 =?utf-8?B?dUErQjREdU9IbFE1V3pRbFVIemlGMkFTNFVEaWRNdmNDUjR4RkR4cVJ1ZnFo?=
 =?utf-8?Q?kVr5SeZo79qMkAig=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee080fd8-f317-497f-4616-08df5b4481fc
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:16:30.7057
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J9Z/IWJwi/IPvwKqXirOerxGKogm0WJHHL94tg14eE4UxAfuHMd8WpbJhGhxihN6IVPNGy/7Lo5MS2who1He3yJK4FwW3Zk1OdN9kJi6/DM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR06MB7503

max310x_handle_tx() peeks at the transmit fifo, writes the bytes to
the chip over the bus, which can sleep, and then advances the fifo,
all without the port lock. If uart_flush_buffer() resets the fifo in
between, the advance moves the read index past the write index.
kfifo_len() is the unsigned difference of the two, so it wraps and
reports just under 4 GiB instead of 0. The fifo never reads as empty
again: tcdrain() sleeps forever and the work item keeps sending
stale bytes. Seen with a tcdrain() in flight at 300 baud when the
port was hung up by an unbind.

Copy the bytes into a per-port buffer under the port lock, send them
from there, and take the lock again for the advance. A flush_buffer()
callback records a reset of the fifo, and the advance is skipped when
one happened during the transfer.

The bytes stay in the fifo until the chip has them, because
tx_empty() reads only the chip FIFO level.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 46 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index 39f6457e45856560dfd5369325e0a1ff81ef8f18..a70f6531ff4695612e9e039d29178f8131b588fa 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -317,11 +317,13 @@ struct max310x_one {
 	bool			sw_rts_during_tx;
 	bool			cancel_tx_delay_tmr;
 	bool			tx_teardown;	/* envelope being torn down */
+	bool			tx_flushed;	/* fifo reset under a transfer */
 	bool			rs485_pending;	/* rs_work not yet applied */
 	bool			tx_break;	/* break_ctl() owns the transceiver */
 	enum max310x_tx_state	tx_state;
 
 	u8 rx_buf[MAX310X_FIFO_SIZE];
+	u8 tx_buf[MAX310X_FIFO_SIZE];
 };
 #define to_max310x_port(_port) \
 	container_of(_port, struct max310x_one, port)
@@ -911,6 +913,7 @@ static void max310x_delayed_stop_tx(struct uart_port *port)
 
 static void max310x_handle_tx(struct uart_port *port)
 {
+	struct max310x_one *one = to_max310x_port(port);
 	struct tty_port *tport = &port->state->port;
 
 	if (unlikely(port->x_char)) {
@@ -931,23 +934,41 @@ static void max310x_handle_tx(struct uart_port *port)
 		return;
 	}
 
-	/*
-	 * It's a circ buffer -- wrap around.
-	 * We could do that in one SPI transaction, but meh.
-	 */
 	while (!kfifo_is_empty(&tport->xmit_fifo)) {
 		unsigned int txlen, to_send;
-		unsigned char *tail;
+		unsigned long flags;
 
 		/* Limit to space available in TX FIFO */
 		txlen = max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
 		txlen = port->fifosize - txlen;
+		txlen = min(txlen, sizeof(one->tx_buf));
 		if (!txlen)
 			break;
 
-		to_send = kfifo_out_linear_ptr(&tport->xmit_fifo, &tail, txlen);
-		max310x_batch_write(port, tail, to_send);
-		uart_xmit_advance(port, to_send);
+		/*
+		 * Copy the bytes under the port lock, but leave them in the
+		 * fifo until the chip has them: an empty fifo with an empty
+		 * chip FIFO reads as an idle transmitter.
+		 */
+		uart_port_lock_irqsave(port, &flags);
+		to_send = kfifo_out_peek(&tport->xmit_fifo, one->tx_buf, txlen);
+		one->tx_flushed = false;
+		uart_port_unlock_irqrestore(port, flags);
+		if (!to_send)
+			break;
+
+		max310x_batch_write(port, one->tx_buf, to_send);
+
+		/*
+		 * uart_flush_buffer() reset the fifo during the transfer:
+		 * advancing now would move the read index past that reset.
+		 */
+		uart_port_lock_irqsave(port, &flags);
+		if (one->tx_flushed)
+			port->icount.tx += to_send;
+		else
+			uart_xmit_advance(port, to_send);
+		uart_port_unlock_irqrestore(port, flags);
 	}
 
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
@@ -1094,6 +1115,14 @@ static irqreturn_t max310x_ist(int irq, void *dev_id)
 	return IRQ_RETVAL(handled);
 }
 
+/* called with port.lock taken and irqs off */
+static void max310x_flush_buffer(struct uart_port *port)
+{
+	struct max310x_one *one = to_max310x_port(port);
+
+	one->tx_flushed = true;
+}
+
 static void max310x_tx_proc(struct work_struct *ws)
 {
 	struct max310x_one *one = container_of(ws, struct max310x_one, tx_work);
@@ -1732,6 +1761,7 @@ static const struct uart_ops max310x_ops = {
 	.break_ctl	= max310x_break_ctl,
 	.startup	= max310x_startup,
 	.shutdown	= max310x_shutdown,
+	.flush_buffer	= max310x_flush_buffer,
 	.set_termios	= max310x_set_termios,
 	.type		= max310x_type,
 	.request_port	= max310x_request_port,

-- 
2.47.3

