Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206345;
	b=UTy1l9ZSpmuu3a7/10dbHqXTPJBJoV+SppjMinkRxqDwVLq2dqXbgsldFCda0A4lAybQ
	 LfrpA53j3rmzngERhQxL7i9S5r+M3bcfNe6jODq5eoOni1jz9RG8OHvRMkuHqWWazKk9P
	 R2se3jP1BT64usLqKzzclk25cyLQ9+2b0ZNVExTzSgAOgtlYuhv5Q5IInu9zg/w7ANqv2
	 y4qn5tqW15MQBMV1PngP9+3iGLoUUnVb69jl9bQKQfzniaz7arhijGOwHqtXbtof8czoe
	 ARplQqTeZlJm2bcAbuo8lFaog8wntnlaTEjHRntaY+MxcmCHTU0rXGhBxDLi2D/Hw6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206345;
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
	bh=Lu1crI8DD/F2Yc5Ccc+M+zyo973OumUPvdBm35aKlR4=;
	b=ifrVp8olDEN3RZ151iBO/SpYxx+bnlSCipUmGDgpKneHOL4HZ25tt2AbLJdtO3bHD2VX
	 obd8yFMA10TCjkH9RIviMm463la+DQtJ9hkT4j0I0jGCQvS4XaKPVdMY+8HH4iRrBBXG3
	 /2ha6O9Z/zcv1oCNGUhAVEUHjG5qns6Y/gv1+g02qWuU6vkNFrT4kZzfKIzTS0ilzFSB4
	 6pFzHOzWOJqwhuTsfT1c9+QC0++lyiN5o71vmbZK2bJ2A5wdI4ruRfI76sIEW/jd2vDmW
	 afpHtuIDqIsb9R4AcZK+QO9cx1xygxnNcxvHS5Viv4lOzm9m7ZGyOg0z2UeOP8taqJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=adXjG3Y8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.35
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010035.outbound.protection.outlook.com [52.101.228.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259E060A2601;
	Wed,  2 Dec 2026 10:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259E060A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=adXjG3Y8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m9HLY0HAC1lvHoIDrljDxwGEXJfDd56bU8LF7149Rf+C333kSCUoD5Zam5eTGxipkHYschEEbSqg0zDX2xVvOwRVzC9MfbYExU61Vo5eFIBJUlrvQfS185KNZWU/Mc56B3+OZEVM4gBEDNqEoh+ZsqCPwVhIzRIZji9R35tPS4YU3p9n5CaHlK7MMYAK8l+nxZbUiTvsV3S4PZRvyv5Xs9WwroXNwJsCebSEMxPk0B44iIvWpHAcBTfht9CWHTqcvu/bgjrqUkmZn+gT3tPhiRjDee+qFcllNxyEZocarFB27Iy13mXF2SWVQTOB11avz+3ANojnhdEoNpePiekNtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lu1crI8DD/F2Yc5Ccc+M+zyo973OumUPvdBm35aKlR4=;
 b=jHUK3X39c9n6ZFU3/hkJy7abc+3UEV41Mb3tnU6vIVgQ54JEd+PCv8gCRsVDai7qRQpFL2osH4gn2ThPE/xdRo3/CIKxWF2PLCXP8yojDgb0vy9rv4iJVAPkvwHe9Z81mWmT1VwFmosAudaAnqHdEDBM04YshoLnSqu66c86v8hkN8qpDEbBeiFjSN2jo4U9kJYZo7J4OXIyKeLJBq7H3ERIZGf+R3RvKaApL5fZL5N2Si5Mgqiil/25S7ef5qF4mXLNOZBgwG7EZ+vYZeO83bPxPfJ0UwuVCoDQyCpQhSb0SUN5hQ1eaNTKRtGSIeBacXFR4DXStGtGATHiz0G0tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lu1crI8DD/F2Yc5Ccc+M+zyo973OumUPvdBm35aKlR4=;
 b=adXjG3Y8BZTgw1ojEMeF4CRcST4WSaaBUVZ+a7WWRgHsUnKF+C3bzbYCdqSbi3fifY4dfWg5Iwqn6OaKT/MMYTRv3h/8ooVX7gdxxoynWmYaSrZ3NH1McVifZsNqSzl4k5hBxtPgzj1D/Ni+myhUXRGeE0X71hJ8lJu8RX2Gf2c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by OSZPR01MB8578.jpnprd01.prod.outlook.com
 (2603:1096:604:18b::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:12:20 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:12:20 +0000
Message-ID: <220223d7-86b2-4638-a22f-911a46fa4010@renesas.com>
Date: Wed, 2 Dec 2026 10:12:08 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mainline-linux 2/4] dt-bindings: serial: renesas,rsci:
 Document RS485 properties
To: Rob Herring <robh@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Biju Das <biju.das.jz@bp.renesas.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Thierry Bultel <thierry.bultel.yh@bp.renesas.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org
References: <20261120-divo-ssgrlpcsrc-2996-rs485-v1-0-a989baae3559@renesas.com>
 <20261120-divo-ssgrlpcsrc-2996-rs485-v1-2-a989baae3559@renesas.com>
 <20261201230829.GA476474-robh@kernel.org>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <20261201230829.GA476474-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P192CA0008.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5da::6) To TYYPR01MB15118.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|OSZPR01MB8578:EE_
X-MS-Office365-Filtering-Correlation-Id: 642b54f5-9e6a-4b27-3898-08df505cc036
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	psXHNP9EeKTrEZCOEI+ZQcKXrKzEGZCbp4JZBLh3zVmROq6dqOuOamw5XaN9ICmYSCeeCcKCmjHbWVNSWpEjLLWWa+dF3iXxyK8rdPKp73Q5WVF0tjWZOC7TY16exP5OkBuDDqrB/JvIUlbxgI/+0k4N09DTqnoysUjvS2J6BFM1y7cZSSHRoUaI23gHvrJf9V7EkzuQjQwmkmVMn0Woku2SE7g6bp/n+++w2jCf+1ghm1FBMNmhlY83TAqw+h7LGObDnORxx2yR7F0fpd0ZnsPyM6LYolE0xcnxOJkvgFyOTassNq+U3qQyN7h4kIMjCTtAa8FobYCROxmf1AhlhxId3ylPiyvwyh/Z4iaLJVVQCHA1OuoRpQtjj7FQIYrHK1oA1QAjq+nWuAvjuzrgSxft1C6Ls3AwZ2k/JtlkWC/dPdRL3+2ECXGUs2wqsDPkNoS2uOPfOqbk3hNI9bGbybcqI2elp/HXCHCuMPQGgGf3nMve+ZwVdSQ4V6BijKHsCHUEJbL3+394B0VPyrnf0E3V4LyAtbH1OrYSzUYC6JnD2vxrsXUWtKt75ZZ6pes8FXP/iZWpjn+0ttW1VqH9OonBtXSgqfNXZvu7LBxeAP2r/wtiWduo+sYkn+NhzSbkXCkA/ZkwyHi8Ee619B/CeE4cyUaDFjeQnkcCHwfXQUY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFBtN3FwUlVnWWVXS1dublpHMnNTUFJ4ZmtmTmlVY2Y5dlM1UnU1b1lvQUZr?=
 =?utf-8?B?a096RGhVU21QWkdVMzh2UUE1bjJhenVTNW1QajVWYnd5UFZqUFFiM2FNbklt?=
 =?utf-8?B?a1JNWmdNeGNWdGl4SnBOdFhod05lTWtyaWJsdXhRVHEyb2RiNXBPWkx3ejZk?=
 =?utf-8?B?N1Y0WVpOcmdTMWNUZjFIQVMyQmFkU2FGTy83ZkIreTZXd2xpZ2pYdGF1Umd6?=
 =?utf-8?B?QVFoT0p5MWdacWtwVGRvTVRpQTl2VFBOTnN5czBUajdSZzRiV09yMUpNNkVQ?=
 =?utf-8?B?Rk9pNmNOVjNGZ3FqbllzVDJEZHUvWHJBODd0b0YxYmhseWEwREJmYXQ1YSs0?=
 =?utf-8?B?eUlPUm5UMFNEZ2tudkZmSmMzeFc1NklVeFlWMmc3MjZjMS9oWENUemIzdXNq?=
 =?utf-8?B?TnVYcUN1R3k1WUhzZE5wQTN3VnR6ZVRja2greURxaTlDRmt0dSs4VFFsZGNZ?=
 =?utf-8?B?cmlhUVl5Q1J2bmNBbDFHdlJ0RW8xUzBCQnRUT1YyRG90TC91VDZIQ3A0RUcr?=
 =?utf-8?B?bHMybW5UZWt2ZDlCMVN2VHFlOU9wcGJKS1YzczgvV01IVUVjeU1QcGV1SVNr?=
 =?utf-8?B?K0NXaU9zaGVmc0cyMkVSdWgzU2lNVXBRYmNaY0dJeUI0Sld4ZU9QWU1NSjJ3?=
 =?utf-8?B?bFZkSGozenJaRDA3MVhNSVZpUmduWHU0OEF1b2xsL3lyMUdSeFUxazVRbjBI?=
 =?utf-8?B?RTVNVXFZVW5yZzBjUFA5SVYxbVBsR3RRUXZPNjlTczlEWUxZMGJCQVJlWXg3?=
 =?utf-8?B?bUdDUnlCZW1XWDc4SVNEdnJNV0lsRWtMMG5OeEZKbkplZTBFUWZlZ29nNzI5?=
 =?utf-8?B?R29VbnZZRnozVkNOdlJmZ21DWWJaRjJBWTd1WVJRRU4zTXR6ZjJFckdaMzRZ?=
 =?utf-8?B?dmo0a0hqbHIrMklXVy9nL2lLSldpM3dZTW1nRmN1dGVsZnFCNDRNc1VqT3ZV?=
 =?utf-8?B?QTNCdnZFTnFER2NRUzRKS0ExQTBjeEhCMlBweTRVemxrV25Kb0NxN0hsa2Nu?=
 =?utf-8?B?ZGhzc1VxWDVUSkwyWHo1TCsyMEkzcExMQWc5aUx3UUhXZ0F4R1hUQVpDNDd5?=
 =?utf-8?B?eGpiZVpQYnNDNVlNeTlyUXcxR2Q0bWlrSEZXVW9MblYyL0gxMFhzK0U5Tm5N?=
 =?utf-8?B?S0lpc0lZSnFlZCtVYitWTWcxaXRSUkQ0RGUrZWx1SG1yN1ZLUEVzQnl4eEMw?=
 =?utf-8?B?WmhYaWRLL3dBQVJ1SEZNNUlKd0d5WjhwUjZ2UnplbXg1MmEwZk1TRmQvSGZa?=
 =?utf-8?B?NFByYjdSZE9ZTEpXWmpqL0hpbG1odkNaRm1KTWF4SlN6R2o4RDROUWhEc3No?=
 =?utf-8?B?ZkpVWS9YcHlSOEhvWGkzdWszWFEvdUZuSnRsRngzeVlXRi9FTnRJL3RoMzFz?=
 =?utf-8?B?Zkt2ZE5OWVllYzNqc2o0OFUrVFZ3RUVZTEhXQ3hRd0FmZ21zUndkUEZyWG9Y?=
 =?utf-8?B?MnNkN3daTTZrZ2ZDTUVHRVR1NlY0OEV6ZzdoeFRXVzRyQitTd1I4TjYwRkRT?=
 =?utf-8?B?QkhWYm1zRnUwcU94YmxsbjBudVNTb1R0WlpWaHJCbis1MHdKTWhsWWRieHBw?=
 =?utf-8?B?TXJBYkJOQXliVThNeXNtVEttRi9vc3c4eWdFNWdoTzhyeGh2ZTBUdkJudnlF?=
 =?utf-8?B?Y1VhYjJjcWlhR1hLTE0wZ2M0K3FzOHpkQXVBUzM3QTMrdThSSDZsS2k1eitO?=
 =?utf-8?B?WXpiK0lTRklvUjMrUEJMZXY3ellPTVZkaEFoZlhkSE9RS3ZIUVRld0Zzc1hU?=
 =?utf-8?B?ckY2Um1HQjFBOUV6dGN4SXFoNEcwcDAxb0I2YnRubjM2NFNzMThGNHBKK1kz?=
 =?utf-8?B?MUxrLy90SE1DbE8zZ29id1ZjK3MxMWwvTHMxaTBJSXBldHkyYzJKVDllaE5J?=
 =?utf-8?B?bys4M0lFc28xTU8xRW1yR29vS1RINWZWN0llTEZ4ZVVWV2UwcEt1RjBibStu?=
 =?utf-8?B?a0JqUHZoQlhJNUl6aUxzWE9BNnhSbVpaSVozRlNwVkpBcW5lR1JyVGVQRE1R?=
 =?utf-8?B?TmxzSzBoRU8zdi9rczh5T0tXV2d4aGs1S1VTMjhHSUJNaDhrR2xXclR5QWp5?=
 =?utf-8?B?UEJiY2NZNitpbUVWWE4xaHBGa2NScFRHaVZKWlRvTzNsMFlwWmtLSzhxQnVL?=
 =?utf-8?B?bUZ0M2hVRGplYnluNThLTThFSWwrTGVNWTNyNDJ2VDlVY0JGcWpJS0dzVUpy?=
 =?utf-8?B?YStXa21EV0JRU2JVcHlUNUU5SGNDSXJRTFAxOVJqNEhEbFRmZHpEZGo4NmYy?=
 =?utf-8?B?eFBHd1ZTaHg4VjNyQzJueTU0K0xJV2NETlhmMjNqZzlzWWJ4VzlkSWhzQkJt?=
 =?utf-8?B?MnE5NUFZVDBtWjBzSHFrbndpSmwxMjAzZ29hQTFzc1A2ZCtXNXdaNHhNK05n?=
 =?utf-8?Q?e/jg3Q8odUeGAT8I=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 642b54f5-9e6a-4b27-3898-08df505cc036
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:12:20.6151
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6L2tMhYWU2wQ1ZzvUk/vff3anYrD+V4/ZEq6zG5fsT2pRqLUISsRHe4fvXrXNtQpfI/58zq5IyGrEJM6wHzFp/n6oYzualT845t+RdERAW8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB8578

Hi Rob,

On 12/1/2026 11:08 PM, Rob Herring wrote:
> On Fri, Nov 20, 2026 at 03:49:25PM +0000, Diogo Ivo wrote:
>> Reference rs485.yaml to allow standard RS485 properties on Renesas
>> RSCI serial controller nodes.
>>
>> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
>> ---
>>   Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
>> index 85ebb3056066..9adc7878127d 100644
>> --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
>> +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
>> @@ -97,6 +97,7 @@ required:
>>   
>>   allOf:
>>     - $ref: serial.yaml#
>> +  - $ref: rs485.yaml#
> 
> This won't be needed as rs485.yaml is going to get ref'ed by
> serial.yaml.

Got it, will drop for v2.

> Rob

