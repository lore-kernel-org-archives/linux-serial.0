Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652135;
	b=0h0MKCX7YUvMLqhHGcKS5jmNbfQpcdgY3Y3c9rdEd3INEB+FBk/U1Xpq6GFep+Nfm5pJ
	 SGwHT3W2XLmPyA7J+UrLzRzw1olFDuI574AWVP0P7aRrDeUeviW7XBRVpGibEFTsbLxlz
	 sBNlpMjrgzzljfqanLvsJx5weDxxY8N9tUwrRPPThmmzohMz4Jfr6Vw0+s7bxOobhYriw
	 vspYCQ3gUbE/sFrq77Q4kZ0SFFXn33XulzeXGCi+h+cwIVvvdrdnVHqSCP/G420zuz/0v
	 cV3maiivAZEmrxhpp571sOqT4GWrNNadrMvPKVZqFB1slLbNVyj9drHEOH8abvTtq2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652135;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oua7F5MeycwxnwExBMt9ZJY4aMiwwmvE/M+2P6lbY4w=;
	b=lGSi/JoH3Pxb0+8vgbN8vui7UYzwSSpzfhAdQfdxT3Y0NJX9GAlPVrgtj4ktYumlSq/0
	 AvNUYv69GyTkkuc2UYEjq9MJ98BUvLPUurqTL25v9r8mGux6fu2fpXV/9CfFVNNKBpGFZ
	 aSkyVowGERtTao77GQkCZNdHb0cs+FMh37487Jz0Uc/YxWdUnajlGKngVPwVB777Mq5Z6
	 eecAdP9GuM5lerGzyoBCwyzyaRRpQUBMVQRn08B4NAC+Rwo+pKP0r+0/2bnigIumLM0gt
	 Epz8a7DN1K95o4SxNhXAlOS5jYijTJ/SY0m4xBAZPm2MJHjY3/+/SY7HOxmFE9THCOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=k0rhW7iD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.38
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010038.outbound.protection.outlook.com [52.101.228.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85941606A31D;
	Mon,  7 Dec 2026 14:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85941606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=k0rhW7iD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K3SBhpgUehbAXPR0eDmZUELUSngrFkCjyQPVZbPZV28O6iDWPph//7dCm4+r24SFAB10oatz3Kkbg5mxMEdamnC7Uf9koC61KQ6wJfM3JYOoiN5reWzVtSY8jJTyg4US5qlb8CjlDp0M2oChgxpMFUO5dnNr8YHFEo6X4QUpe/5uvndX0DDJT1THiptJe+dy5OTSdAwjF2fKj5HJquxW+48zRIlvedBfDxGEaMePe4PtjV+CBeLS4DNh6p7ol1clPV6fldqs+MPIaVPt0jF8yaGiOsLMnoAkiVB40pJh6JSq4lpMjVXHGumCqveFWOBaLsjbOei8R2xnVX42z/qbCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oua7F5MeycwxnwExBMt9ZJY4aMiwwmvE/M+2P6lbY4w=;
 b=ki9AG1CU3235TeRHl7aptFzZpbgSOIByVSFrmluTd9AdKLFr20JZUNBoDN3xM7d1FCV5ZzBjOl/CKqoqz8mye98cQ9NotqI0pzU+yt5R/ZIw/M5HVg/qE01OMHiWOGTNl42irRMxPRl2A7c/6ydFzAZDVQ9WCNQbJM4CsdADmZm0haFacIiMYSJxcH+vN5dF/6zPG03bEM4jeBMTMvz/cA8CrZe6rTvG36WV0dzadsm2HCyYErzJ1KgswL0HMg5ELiw7xuZr4xKe7IbZAqJlHUabg7K66towI6TrUQMPWU2ng0QcRmBbg8Tw1C7bK+wVYsDcRgDGBGWT6FgVTiSFKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oua7F5MeycwxnwExBMt9ZJY4aMiwwmvE/M+2P6lbY4w=;
 b=k0rhW7iD0UYp6Tv1xtrgjUSaHl6n9OfjAL1lD7TdxZN2alf9LNrtoUJfancPC2hHEPBlJot1U2/5TwyocIE32gi88wLsrafopFhgDKDabx9C2Y0KYUtYPLT+JbFXOS2IplqXk4dVLIsdAFJ/+oHMcZ8NglVx2W0NOmuEs8rZQ2c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TY7PR01MB17176.jpnprd01.prod.outlook.com
 (2603:1096:405:32f::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:02:10 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:02:10 +0000
Message-ID: <5b18d542-2fe1-4f8b-a38d-5af86993164a@renesas.com>
Date: Mon, 7 Dec 2026 14:02:01 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] Fix transmit handling on SCI/RSCI ports
To: Greg KH <gregkh@linuxfoundation.org>
Cc: au.dang.jx@renesas.com, biju.das.jz@bp.renesas.com,
 geert+renesas@glider.be, jirislaby@kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-serial@vger.kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, stable@vger.kernel.org,
 thierry.bultel.yh@bp.renesas.com, wsa+renesas@sang-engineering.com
References: <20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com>
 <20261207121639.20449-1-diogo.ivo.sx@renesas.com>
 <2026120723-womanless-preorder-da29@gregkh>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <2026120723-womanless-preorder-da29@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MR1P264CA0072.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::13) To TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11)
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
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TY7PR01MB17176:EE_
X-MS-Office365-Filtering-Correlation-Id: aa76fa5b-c408-4dcd-f8f4-08df546aafc9
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	K1Ocv/PWvmFNOPZB/P10GbJA24377S/f2QVA2aGLMMJee4t+0Udzpt1e6l2PvDo3L9VDIihxYOsJDUyPpV7nU9JjhfTgKEy0XbmHrUKh1+TOUcjhcXdCgC4cZUyO9rWZaIVokP3VsiOQ3uUJUe0KaDxYIoiCwa5tIBiBuY0QpWjk0l1XmtUdXieqz+fQzR2U7BFjcAxc0ObVGCceESzebHQA4L88xFl8U7FmbNKSjeB2n4wPscXlQC0nKy3yNRLpZ0VVaLSKo0mSvQ82EPAHbQIGslBjS7MRiZpIDJw5UeYKxCpAUz+obVlMSUsa284kkQSAdBY+dc25XkHu1mfRYSShfLNR3vt+kER/EAT9jpGHwTKeH5y1m9g661ZCjHbUT5HBSFVfBK/dOxe2fERxoV0rRAA2XjGe0qSXUo0iDVgrw+Fc/H+Psfyl55Nt7kaVXQrXmIrRTDTeahwmw0LniG5OBAmYvGX8p0ZBJcSSM1BufZlH5Uxro/ROwTcN5RB3INQjO24w2G6W3knGzjdgUcS//vER3q/e3SZMQMKLVHGlB9cAxrEZNBecAUJMZdbFa7s7oY4WYglRpXkJotp1cTvZgJQC0ZhNIeYQtb8dFvBbYWgyH7k0gS61Ff0Jbbqq
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YWo2OG1waDA1ZWkvLzRpakNlWnFCeWxOUVFnRys4Qm1YanM1ZnBHRWYrcnVT?=
 =?utf-8?B?SE0zMmVIN3RMcjltdFNrU2I3OTdqWTE0dmc3QzBVZFVnTlRnMkVZbGNTTzhU?=
 =?utf-8?B?T0o3TUNqZGRjRTFiOHZDT0Y4UTZJeHMxdE1qaU1TblpLcEZmVmJpVk5BN3ov?=
 =?utf-8?B?ZVRmUC9jaEdoU0xPbGJJOUJRblVuQ3prUitDbkQ4eGhOUG54aWR2U1ZSa1RI?=
 =?utf-8?B?bTJYcEhpeXNhWm9LSWVESDV4MHRCSDZjWnN5TU1ScnY5ZlRMT3JEcE5JSzR1?=
 =?utf-8?B?eEZoNUU2TXFvRy84SXo3WFRlVVNtVkN4dUdhaVhTTXhraEVIVW83R3VrdElp?=
 =?utf-8?B?ME41cGlzKzhtZDVOdVEzK1RIYkJ4Qk44bzhra2dhY0FKblZFeTI1N25XUGtr?=
 =?utf-8?B?R2E1SWY2Sm1wMWNzVlJtN3hJRTRua1pGbVpDMDR6aXFmMjEvRXFPVzd0ZFhU?=
 =?utf-8?B?UE1jbFVoR3UvQ3dTZEptVGdlKzFVdDVQN1JoUW5BNGVQK0xSbHI4NU9nWEln?=
 =?utf-8?B?ZjliMzQ1c2hldUVaUmVTS0FlTTdCZWliZjRxb3lWcGl0ays1aDFpN1NzSStZ?=
 =?utf-8?B?Z0M5OFlOOUhNanZvZGZvczdBbFVXUFY0Ym9IazFxdlA5V2hVOVZwdTlYLzBG?=
 =?utf-8?B?SlBxcmJzbEt3OExFYWRhcFpwOTBzdkF1M1pjQlJZNUFkSFFWaWFhRVpsSVN0?=
 =?utf-8?B?SVBUbVhxR0EvcUVMdFZYNVFheWFheEtqcFNPN2tGSUV5K3JuV29xSU1wRzk5?=
 =?utf-8?B?V3E5bmJYNUlYY0FpR1krS214cmJXNEJnOUtZT0twdXA3WU1XTzh5Ukd3NXlL?=
 =?utf-8?B?QXZvWG9UNy9NOEk3NE5qRG12TU5xWGUxM1MxTHEyRVJkRUo1VVJJODBBYlZs?=
 =?utf-8?B?b2tCSGpoWlArR3dDSkRBZlNRUW1yQVg0RDhyeTl0Y2hUSWF5Z2w3L3BPR0xC?=
 =?utf-8?B?NVZDMW13ei9RMzN2SUtjSGpkQVpGamNmbjhTcGR1NUI3NzVWQUduelNjUUVp?=
 =?utf-8?B?L1NFcXdBNDVnN3dlekZyc1l0RVE5R0ZVU3JoMVJvbU1IQzFWcHJsbmpjcXBH?=
 =?utf-8?B?c1JNV2pabkpuZVI0YUg1RUNrN2RVUWU0c0RUdm43U2IrVlpmR1RxZ0orWC9l?=
 =?utf-8?B?TTNGV25xd29EYmFBTG9nd29kUGZZYUVmcFdzRURkY2tKenVrekNmSHJaRTlN?=
 =?utf-8?B?K3QyRnhIU0NxcUdMVS81SDhUdUNZbFNDcUw1RjVSL1hpYXFrT25kWUQ2bkFr?=
 =?utf-8?B?QTB1UUJrVGNnUXkrL0duVlZuYU1aelEycVRJWExHRXRqdzQ4WjFEUng4UHJy?=
 =?utf-8?B?dGFiQlY0WVQ5V2daRUk4OTBLYzMwVVphUTdtd3FWY2RycVJiRFhXZDJ1NTJx?=
 =?utf-8?B?MUVCbTNWWmtRdjZ2amhPSFZ1TFpYa1MzM3gydDViWnJBSG1pUlp3UFVEcHpP?=
 =?utf-8?B?L2tDaHhKNmJYV09TdTJhUFFtL3RlcG81UFN4bkpUZlBEV3gzZW1EUGlLSEo4?=
 =?utf-8?B?ZUVkZUJUNkJuYjBTZXpFR05ZcElxK0RBVUlhNFdOUFdiQVNyU3J2SGJSa2Nr?=
 =?utf-8?B?SlBMSFpKQkNoYnRCMXVXM0FBbE1EaldsczZsM1lOcFgxSHdrcmJKZE4rV0Ux?=
 =?utf-8?B?M0dXa2RJQ25XWHlLSTI4MGw5WXkwblhYZk96MFdGUW9RMVRPZ09nSlhYa1Rk?=
 =?utf-8?B?alRud2dwcjVnRXZJeENHYUNrTDRuTGxzenhSMUNnUUpUR1Exd1NSUm9uc2Q0?=
 =?utf-8?B?RCtCVU5rL2lQL3pMSW9xL3pDV1BmdlZQNDMrdjVqVjY2dCt5RFZOay83NTNw?=
 =?utf-8?B?c0NMNlJNOGlrZDNSdnJ2VW1FUEVoUmNvLzVlcWNIbHNYb2ExR3dWNTlFcU9G?=
 =?utf-8?B?OCtsRFZINFVhcHRvQ3dMR2Z0YUViSUdUUkFGYlNGaEdjMTRRWm5TQTlaU252?=
 =?utf-8?B?MGxIN2FRZkxyU1MzK2R3VUdTVVZFdnl4TDFLVjhXV0VYdUVxZTNSb29rZlBj?=
 =?utf-8?B?a3ZacFk5bU5SckpreFI0cEEyajZ4RkhEYlpNRndJRkhKalhpTG42Kzg2L25p?=
 =?utf-8?B?N2ZTNjZkNzdFeFlzU3I2OUFhR2xWa0M3MzlRR2ZpWXJCMnNud1FNUkZsbmdD?=
 =?utf-8?B?OGo2OEJQbkNaeEJOMlNFY1hwRlRnTkRiMlk2WjYvaTlTZFZVR016R3Ira3hT?=
 =?utf-8?B?R3NNNE1YVS8rdVViSFRUcDJxY0FZRHZpTWZKV1FObW9MTXFCTTRxN1NWcUIx?=
 =?utf-8?B?Qk5PZ3NPdFhGZCt1Q2tVZkJXbVRzZEpBQkJTaitTZ0JjZjdCSG5OYlhhR3do?=
 =?utf-8?B?WDBmOVpSb3ppZHNaUGpEWFpYMUh3dEhFZGRsSTk0VjgvMFI1QWorZz09?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa76fa5b-c408-4dcd-f8f4-08df546aafc9
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:02:10.5725
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eEuQmMCP9mMdRg4xcF2WS5AjHvNu4jHbtHAw7yC/wga6c5nYdx/RaEbxBSJphg2lauMWo9efWruII8MZ5yvVA+uD0VG6gyYga1YGOyRSDFw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB17176

On 12/7/2026 12:22 PM, Greg KH wrote:
> On Mon, Dec 07, 2026 at 12:16:39PM +0000, Diogo Ivo wrote:
>> Hi Greg,
>>
>>> Hi All,
>>
>>> This series fixes several transmit problems on the SCI (PORT_SCI) and
>>> RSCI ports of the sh-sci driver, seen on Renesas RZ SoCs:
>>>
>>>   - Patch 1 removes the code that disables TE at the end of a
>>>     transmission on SCI, which the hardware manual does not describe.
>>>   - Patch 2 stops the TEI handler from turning the transmitter off
>>>     while the xmit kfifo still holds data, which could stall or lose
>>>     output. It also covers the TE handling that patch 1 no longer does
>>>     in sci_transmit_chars().
>>>   - Patch 3 skips the software clear of the TDxE flag on SCI, since
>>>     hardware clears it on a TDR write and the extra clear caused a
>>>     spurious TXI and a duplicated last character.
>>>   - Patch 4 forces a TE toggle when restoring SCSCR in the console
>>>     write path on SCI, so the TXI that restarts an interrupted drain is
>>>     generated. Without it the RZ/G2UL console can hang during boot.
>>>
>>> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>>
>> I saw that you applied this series to tty-next. However, there is an updated
>> version of it which can be found here [1]. You may have missed it because the
>> updated series does not strictly contain the patches in this v3, but rather
>> adds 3 more with more fixes found in the meantime. This is relevant because
>> in the updated series [2] we address Sashiko's comments on Patch 2 of this series,
>> both here and in v4 [3], which were found to be relevant and eliminate bugs
>> that this version of Patch 2 still has. The updated version of the patch is
>> here [4].
>>
>> So my question here is what is your preferred approach to solve this? Are
>> you keen on replacing Patch 2 in tty-next with the updated version found
>> in [1]?
> 
> I can't replace any patch as I can't rewrite history.  So either I
> revert these, and apply something else, or you send a fixup patch?  Your
> choice.

And in any case patches 3, 4 and 7 in v5 [1] should still apply cleanly 
in their current form for you to pick up.

[1]: 
https://lore.kernel.org/linux-serial/20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com/

> 
> thanks,
> 
> greg k-h

