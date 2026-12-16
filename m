Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405397;
	b=OC5HJNCme96QgvnZ1n/DpMyTWIDNX0U/Ji81G2Et8o4F2kc8UxFxWnjj0PjuiXuCnS+U
	 xnBDX4OXj/4fThgD5nUokEtwlwV0Wus8NlCNHXQ3Fpg8gQZ8M035I/KstfIEZEeZlME0Q
	 RpDphxyMS811EiKmJF3LDlnahrN0uLUb9oGN1N1qyZ1z2m+lsQ0nnqRWLBbY9fXaHuKNb
	 2LZe33zq1Sw0JE63kVwLwUKFmNijFnCUaRdvIyjATeGYwbqQoWwO3oGs+D8xniXbgYrNG
	 XFWkql5XbzMslZfCh8a32O0pmYIUGw8vjj83hJVpUiWclt6wvDzS6dEusPcRG/74Yog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405397;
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
	bh=qWkkc06WbUQxBZnhOIF6U8ZGJbYcMnfR3AKm+60b+YY=;
	b=x24Zbn0UUVFeTDTLxgZegJutIZpLjAyOve2bNBbuQ7Ronl+1fq8NeSvPqON2zhqfMSdO
	 nfFg9t4F/Xxx9oJ80lAcMBGlstFuhPJIWp7X6MVBO2TphjIE9vhnG3c00W/z+Ms1JCKoO
	 QAYmNRCZis2lPL1UBrvbKp7tagqCYWcFFQo7kT0XgPhMuv1pMbEdbDcHKXz1r/imbCJmH
	 0qqIvSUwYsW1O9CrZuz6z+dPLGIVNA+y0iGbBgwTBoUckvOaGDvy0z+E/EmM5dobJ1Jfm
	 a05Nyp8QS8z0DVbjE9GL9RhLWMy3Ps1xTcVSKdeh7mydXcPGHuKoCKwdez3E7aRRE9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Pubb6MMO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.83
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021083.outbound.protection.outlook.com [52.101.65.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B4A606A321;
	Wed, 16 Dec 2026 07:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B4A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=Pubb6MMO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HMKcmZK2coPlUU1ys5z4/ynP1wFMmxE59t1QcgiXKA+BbnbCXyKZwLciziMnmk96NGcidjLAn3svennM2eP6Fwd5dSKsm1G0dnIQYlCBFoL5PeBfHDBD+Umq1kqunh3XgO28EhaMlGcOSsVacPRyUT6oEMzUtEwmCBnfpd3bWmXB6Set+DCymhc4rXj9WPJfvtQZv58zhm9AFoF64tiebK5UxFA3/qSpMfAxdw8mnEB0IkJA+FbMCcYkL4BUg0U74kb1jpzZFD4txZgGP7b3RXfTsC9YIHXH2is16ws4JIoExYA3hCCGK7rt+oKkXuOdawSe7zaBuTlj9Mg0qEH/YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qWkkc06WbUQxBZnhOIF6U8ZGJbYcMnfR3AKm+60b+YY=;
 b=K/9KWNjF1rKGjr9gTXK7fumvejQv1P6GhZnGIMpyzh8NeCQmRfKHDMbVlr1qN5kBHGQeWn+6tn7qGfA4LZKdk8eQgAUvo9qBADmdU/3u4VD9FpjjHWxLQxzpaMaCqkJn2pwNkQnNsf9qO98556hdlB23ZgD//ysui1nx8mmCSVeuUdexlQJr3/vZUY1vAaC/iRSahk5CAn2ATZ7J70eq8WR0RqQC2onUm4yyvx9s9y5NOtbJmSIc/HIfeeatIyXd2Q/lXDDORHbjJtHltj8BF/I8fM1NW6HjcgZutLDe84/zBjK5uY6O62ciQKuqxCWp9dAu/fsOUkqTrVYNSl9KWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qWkkc06WbUQxBZnhOIF6U8ZGJbYcMnfR3AKm+60b+YY=;
 b=Pubb6MMOO8NKz7ABzojPtU9Vq5UMY+CCTMUNqIS6HQib+pthjN4x2MrkEJ+Wg7T8BOKTJdj3Csh6N5VvJlIf/klFICilYbsyGg5Y/JmoZaC32mz+AIXDTq8saIflQkLi6ar2qOf8BYJ9mF2F4Fs8qsrRVmoK9nhCoxbMqW2Xk9X9uTtVPMb2M374G5t/evXZDrWembXU8WRIsmFtmy2D+8XNhDPwybk7abPGmXif82748QNp9Nhm6WAm/Uh3thqLysAA3FrQKqKEvyZIJUb5qk3Gb7yLMGYMZlC6Z1pp59AwSrXo6gqA6VRpVU+LeeTcHLI1B31sObzdRDU8g1BRCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by DU4PR06MB9575.eurprd06.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 07:16:30 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 07:16:30 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Subject: [PATCH v3 0/5] serial: max310x: transmit path fixes
Date: Wed, 16 Dec 2026 07:16:19 +0000
Message-Id: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMM6ImsC/23NTQrCMBAF4KuUrB3JJDS2rryHuJi2UxuwPyQlR
 ErvbloQFF2+N7xvFuHZWfbinC3CcbDejkMK+pCJuqPhzmCblIWSyiCigp6iRhlhjtDayB64Il1
 IjWVOLNJscrwf0up6S7mzfh7dc/8QcGvfmPnFAoIEg7XEFgtZIl4CWU8POtZjLzYuqE/i9IdQi
 ah0maMybaN0802s6/oCWb1fMPUAAAA=
X-Change-ID: 20261112-max310x-tx-fixes-eba3803195ae
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405389; l=5174;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=j/7ekCycRxsEPKbZcsi7uBggDmcjTkcY9yQBEf81/Y0=;
 b=aASt3SMO2ziXx+O6QW5sO7YhAaOCip8MZ24YvHFeZgs9cEiunL4BK+aJRx4FtEDcXbeYuLiQe
 0jaLGG4JE9PA5bV4e9X/izzuXThCjXvTLH3a+DJaFXR+0/hyqxKscPC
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|DU4PR06MB9575:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8ed0dce9-be4b-4bae-9e49-4a646cffeef4
request-id: 0139c5db-80f3-426e-1dd9-08df5b4481b3
X-MS-Office365-Filtering-Correlation-Id: 0139c5db-80f3-426e-1dd9-08df5b4481b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|23010399003|366016|5023799004|56012099006|11063799006|261009223027099003|3023799007|18002099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	TnECCPG+RgxvV9tdN04QoOWO3wNU+4P0K5LBfuI+Q440fLZ4iWP+xpXMcQqBqyQoRC+eYWemqm2H4Ne7LRF9bpGPW0Rmg0Z0qGuHMFjLOJyeZLjl25B7Ck/JAwe1BjVWVNH4aczXtBb6BNbbCJkuZoWMEerGaSwwYbd3GBBDrDXusX71sd6euYZsvaiAYmibnoGa+bV+zddB+zo49GvL1+1NLWKAJ6UNOINeVw3laMILXyqBiqOdLsTciNa4okV5IHU6Y/Za43KSuZTOOrqFJHwwTTOV79/4AGi0TfzJxssaVXRvw6IY99vBMAZ6NZPxinjX45RLyTbSgnsdQBCnQTWHFTAUOy5S/HcPrRqed72XgcNWfNGB6momMWKHj3/FWXEGQJlIoZS4n7sTFBqwqPJoR5owGIQhOHfe0DUb4oJXqfsS1gsQw6UqYXgPNs6Zy5lJOh/xxc3+pgvseYI7mHvhi0//3pZoNofVp44i7mY1F10o5op0G8YqH51hP8Aa0Ssd1JBaurfmfxQ/d3p6RxuIFUKrfp78qpsoQB0xiGKrCQ+ibFYmZijh8VrIGUJr2wDJ2DgsIcYCZ4cVI5bOSemumYlbBx4oURr+xteF20c8ISFvWU3fTPul2UZKH0K/Mx/hdzPIiD/i4Tz9ORMbJlpZBBarDf1/4YlWjOPxFBA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(5023799004)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?am9vUTJBWEtjMnhNOTllQ3V2Y0lHbkIwWUtMWEg5b05ubTF3VFgxZVJaNDU0?=
 =?utf-8?B?YVltK2VRM1NLRXZoSk1jSVhJeXpqQi9oaWlaSTNkRmVILzFUa2VmbzBsZDF0?=
 =?utf-8?B?RVV6SVlZckRUNUg5aVlhWm0xYzhROUVQdGV6aVFGT3ZjeGxXVUsyamlNVVFR?=
 =?utf-8?B?eDVCWWNDSlNDbk92L1dLdld3TXhmK0FvSEhGN1dUcERhQTBycDRpMFZjK09u?=
 =?utf-8?B?SUdPYmpNZDl3OWRoRUN3cVh5U2tJQ3NmQjdLeVFhS0NTVVoramFIV1JXV094?=
 =?utf-8?B?K01SUlNQY01vNkV1d0UyVzhrMzdpVXdYeWg2by9Hc0haOGQvWFVMNFNnUy9S?=
 =?utf-8?B?alRMUmJqS0J3RUx5SnorenNtaEp4ZlZYdk1KUkZoUzk3VkorWllUT1RiOHVI?=
 =?utf-8?B?WVJiNWlYcUhDNkdMOTdFdi9jd25qZ0VVVkhpUlZvb3k2VmNoNHRhcWhSZGp4?=
 =?utf-8?B?V1lhdVR2VG5XMEp1dWFCQm9VdW1zNUJOQ3NqQmJTTTljVGVKU3pobjdRTGY5?=
 =?utf-8?B?U3hlRnRzMm95OFZUV2F0VHJLTlNyV3FPSVNmRnhEL0c2VXNhWGJBc2hERmZY?=
 =?utf-8?B?N1VDWmJtV1RuZC93Tkt6NGJjSVFjNEhqU0N1NmdkcDZYUGgwMmU5VUlWcWpp?=
 =?utf-8?B?UjZ0cXhyZ3ZjMCtkd2FPdGdYVmMvYytHcDZKSTFubEFLMXhhSWVrMzZGMCsv?=
 =?utf-8?B?YjZrVXBYeFV6dzFRcEx2OW5pczQxaHVieDlJUnl6U2NpWXRDenlRSnBKN29q?=
 =?utf-8?B?MmZ1bXJLd3BVZVJ4ck4vVGcxNCs4QkI3M2wvcXVRbUZhOU9pSjJZRWNTUlhw?=
 =?utf-8?B?aG9vbldIQTJCOGpIMVFXci92UDI2Q3pPdjBRMW1WQkFwdXhZWlVITk5iblJO?=
 =?utf-8?B?MU1hclRUclpRdSt5ckJuT2IxNGhWQ21Bcytydk9yZnZsbWNDNDlXZklubkh1?=
 =?utf-8?B?bThrWjd5eU9SYXZGRkFPeUZOWHRoYlMyRHpNcjJaM3pka1MyTERvMVF2bGxJ?=
 =?utf-8?B?ZngxNjdKK1gxT1RhYytlOHdLRDVlU21pdnVNa0pCa0dRcXp2TGVqVzg4MFpE?=
 =?utf-8?B?cmtWY0NPTXBkUzZKM3dqS1BKYmRkeDRES0prQVF2L05nelpkSVVvdVlPdXJh?=
 =?utf-8?B?Y3hJNkthM01JSlMxbmZhM05jUFp2SnB0UDZHY3krTzFDbGdLK1c4bHF3VDNt?=
 =?utf-8?B?WjlURCs4bTE2czA3SWVUVUxkc1l6TlJsNE9CSGg2N2thZWI1YTVuLzhpWktQ?=
 =?utf-8?B?OEJkKzVnUnBOTkNJVnBXR3d0QUJRbkg4Q203QzRtck04bmpsazRISkFicE5t?=
 =?utf-8?B?SFV0M2tGZDRuT3ByYnRPakFhOEtOc2dmNFZTenBWeUNhNnF3M3F0ZERBbE5N?=
 =?utf-8?B?Tk9rc0RRZ29rRnEydnh6YW1KNjBiYXV3MzQ1U3FuYnRWcXlFdVRoYlNvVTAv?=
 =?utf-8?B?N3NNdEUzcDRaTGlyRFpMQUhJZi9seVlYQTlLdERyZ2xaQXFrNkVxc0FoVity?=
 =?utf-8?B?N1pLTjRSV2NXbmZudDYxczdrTGlLMFByckRjM1hmRiszS2dUQ2twUk1JQys4?=
 =?utf-8?B?Mnp3b3B3TEluZGw1UjVCM0kwREU1TzlKaGZOdWV3YVFYbFJjeUZkdzVkdUpn?=
 =?utf-8?B?d25Zc2tDdzdjQWt5bDhzak1BYVRrMTNWVk5sQ2NxOXJFajlRTmtLNFU2ZDFG?=
 =?utf-8?B?L1JudlRJOEVJZUNNMlQzcEo3aXVRNmFSMWVMS1IyaGdaWWhvcDZKMFc3S3Fw?=
 =?utf-8?B?Umw4QnRvdCs0Z3BPczczdmVnd1BUdHhYTERvRWRhQnduY0R2akNTZ1RQam9V?=
 =?utf-8?B?YjI3TFZvYmUxRS96L1owb2E4ZGc2dWtGMnJYYkE3SjRNM1FLZmpSbFh0OEhh?=
 =?utf-8?B?dWhNTzMvUWpXWjVrOUpadUJTSkhXNFRCZUJESWZHZU1vMUt5TklDd0pGNlpl?=
 =?utf-8?B?dmxtNDZoUFhCOFBQdkl0TDFaNkFvWGlyMEFTczUvbGF6K1JFdnhyaWtwYTZ4?=
 =?utf-8?B?eGdtVVZTYXBLQWZsOXdTNEo5U2puclNwd2RjOFRYSUc1c0E0TmJ5dTZjS3Y1?=
 =?utf-8?B?NnFTa1JSaUV1VHR4clRjOXBRUjYya3ZFMUtlQXVrTEtQZ2lzaldWMGpPZlJo?=
 =?utf-8?B?NHFBeHpNWmJCcjlIMVFmQUZiSmxpQ0tzYVpUVllWZXluS1VpRzNmM1NMUi8z?=
 =?utf-8?B?dkI3ZmNVYjJWRytUOHJ1TG8xbURoSEU3U2hySGl5cVhkclZGWkNicTN1ZHFE?=
 =?utf-8?B?bDhieHNjYmpqNCtaakhzTUtyWTkvLzgyeklWSUw0S1dwY2lmRWhkZ2JXekNx?=
 =?utf-8?B?azg5RnJTQlkwY0haV1kxY2ZtSzJOM1ZXVnk4QzRjMEpIcVlKUkg3NzRIZGFH?=
 =?utf-8?Q?/QiINjaIZD4Zlis0=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0139c5db-80f3-426e-1dd9-08df5b4481b3
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:16:30.2342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hLetTTxI9iReJXImOqEQumDMdhvrzXetBAGVQqBZ9BYnMM5IoRreVha/sv53A8gY8V2BogM/+HjcElQVcauFgNzmqguAkZjszIMKWeTq2TE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR06MB9575

Five fixes for the MAX310x transmit path, found while stress testing
the software-timed RS-485 delays that are new in v7.4.

v3 handles the three points of the sashiko review of v2, all on patch
3. Two of them were reproduced on hardware first; the third was not,
and is closed by the same change as the second.

Patch 1 fixes a race between the transmit work and a flush. The work
advances the fifo after the bus transfer without the port lock; since
the kfifo conversion in v6.10 a uart_flush_buffer() during the
transfer leaves the read index ahead of the write index, and the fifo
reports just under 4 GiB queued. tcdrain() then never returns and
stale data is sent until the port is closed.

Patches 2 to 5 fix commit 33632215e1bb ("serial: max310x: drive RTS
in software when hardware delays are too short"), which is in
v7.4-rc1 and was backported to 7.3.y and 6.18.y:

- patch 2: data written while an envelope is closing no longer leaves
  after RTS has been released;
- patch 3: a late TX-empty interrupt no longer pushes data or an
  XON/XOFF character out before RTS is up;
- patch 4: a flush that empties the fifo under the transmit work no
  longer leaves RTS asserted;
- patch 5: data that is only queued when a reconfigure moves the port
  to software RTS waits for the before-send delay. By the code it
  also removes the RTS pulse that a reconfigure with stopped output
  caused; that was not measured.

The faults fixed by patches 2 and 3 lose data silently on an RS-485
line.

All five carry Cc stable. They apply as they are to 7.3.y. 6.18.y
needs adapted versions of patches 1 and 4, and 6.12.y an adapted
patch 1; it has none of the software RTS code.

Tested on a MAX14830 behind a single-core i.MX6SX, on v7.4-rc3. New
for v3, with the five patches:

- tcflow() timed to the start and to the end of an envelope, 18000
  calls in 45 minutes, a part of them under CPU load: the character
  never left outside the send phase and none was lost. With v2 it
  left during the before-send delay in 54 to 128 calls per run;
- a block written right behind a TIOCSRS485 that moves the port to
  software RTS, 11000 reconfigures: the block always got the delay.
  With v2 it was pushed without it in 428 of 3370;
- the same with the queue flushed during the reconfigure, 2000
  flushes: RTS was never left asserted. v2 did not leave it asserted
  in this test either.

The tests listed in the cover letter of v2 were repeated with the
five patches, in one run of two hours: flush under transmission,
unbind with a blocked tcdrain(), RS-485 loopback with data
verification, 7685 baud rate changes under traffic, 12540 polled
writes, 9542 block pairs around TIOCSRS485 and 9500 timed flushes.
No stall, nothing lost on the line, RTS never left asserted.

The envelope timing was checked on a logic analyser with an earlier
version of patches 1 to 3, on v7.3-rc7.

Known and not changed here; it is in the driver without this series:
by the code, a TIOCSRS485 or a termios change applied at the very end
of an envelope can arm the after-send hold while a new write is being
pushed, and RTS then drops under that write. Patch 2 closes this
window for the transmit work, not for a reconfigure. The tests did
not provoke it.

Tool use: Claude Code (Anthropic) was used throughout. It drafted the
code and the commit messages, wrote the test scripts and the hardware
test plans, and analysed the function traces. I decided the approach
of each fix, reviewed every change against the code, and ran the
hardware tests. The code and the messages are mine to defend.

Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
Changes in v3:
- Patch 2: a pending XON/XOFF character keeps the envelope open
- Patch 3: an XON/XOFF character is held until the send phase, like
  data (sashiko on v2)
- Patch 4: new subject, one comment reworded
- New patch 5: queued data is not marked as sending during a
  reconfigure (sashiko on v2, two points)
- Patches 2 to 5: Cc stable added
- Shorter commit messages
- Link to v2: https://lore.kernel.org/r/20261117-max310x-tx-fixes-v2-0-b395126fd23d@vaisala.com

Changes in v2:
- New patch 4: end the RTS envelope when a flush leaves nothing to
  send (found by the sashiko review of v1, reproduced on hardware)
- Patches 1 to 3 unchanged
- Link to v1: https://lore.kernel.org/r/20261116-max310x-tx-fixes-v1-0-61c01f180911@vaisala.com

---
Tapio Reijonen (5):
      serial: max310x: do not advance the TX fifo past a flush
      serial: max310x: re-check the TX queue before the after-send hold
      serial: max310x: hold TX data until the software RTS send phase
      serial: max310x: release RTS when a flush leaves nothing to send
      serial: max310x: do not mark queued data as sending during a reconfigure

 drivers/tty/serial/max310x.c | 174 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 137 insertions(+), 37 deletions(-)
---
base-commit: 64a2533d276e3799993c5591b1e657fb6b48c1f2
change-id: 20261112-max310x-tx-fixes-eba3803195ae

Best regards,
-- 
Tapio Reijonen <tapio.reijonen@vaisala.com>

