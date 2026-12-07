Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656588;
	b=RJoe+oldWRqpNVx0nUs9y7cAl9eie1vIFodJy76H0W6avYQBQpsDwlFP41sAudF9Z4Me
	 xgVEbCO5bSEZjWybLDbluMTW6f8o69L02fcS1Pi30ZYlGqGkBE2nEjBvA1yspcADPkq+c
	 ohrBAWOCi3aIVFI4r/OcZttmP6QjaGtCd53mXp8rsVXTu/bhYZOrO7hcTR+HiYY4a20nB
	 CXSLbUiRAK7Zga9NSxgyDa8JZwiz4CknpRd4Lx2RJGMUuzgiBfVkDUf9BUoJcdFcoWo2z
	 GZN1dgvCxrmH1zFCoKVWxHXfseFvFkrn95HdjZXuip9zBSSrIW7LEBAWLK0xPkIcYZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656588;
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
	bh=GysAZPywKMQZSKQj4W6IAZIlc1OSCvPHTuALxChv6jw=;
	b=FH6hMXYvAjcWVzsU+gJnBrRNU0rIwdw0o9kJ5ceN0D4KBF4ijJmZqpwwlvt3ZW3I+GJB
	 ZRY+R0k/FZa3V1/HIzfalHCIyaNlR9f6zLJPEDVNZtAXmXESb9hIfB3L8nK24ZHqaQWj/
	 im23Cft+11Km4jANAfYZbdd0V5J6eUdDgHGDV0MX3DoSQ2KxbSnD/tay5o07IfDpkklnu
	 XKLiQKmNmasJ+Z0TaNYkKto6GJQZEWrROqtVprEi53l6JVGWOPJakRI+evHcw9zdrdWQC
	 0g/nLLYhBU0VMHZUcbdorlv1iZODGTCMF5URUZDsu0QdK2X7M/neOZIa40jp0F8qCig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KZCVd97i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.71
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011071.outbound.protection.outlook.com [52.101.125.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC77606A693;
	Mon,  7 Dec 2026 15:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC77606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KZCVd97i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qiC4maqCLS2D6hOmXt1SNhkubEx+Y9oeJedchQB2gHO6Gna1oaRk/JGOHdIItiwg7WoexT7oxGdgeygXNZmSBRCqoikbiWvCxBEKqOv1aDWicQlMFgmCq7tuVhjpbhUJ0MdEqkN8TM+l4X+5qo3/9cqr7LCm+klWXJnkcmNoN2geU8Gq8JoiWBtSe19Nlww5/riN42mXdxafvWmkDYoHGSWdFB358v3i8mPdRknb8gJ7M5Sc/Md01HxnCPjw8BIUfqlenAO1g12MhcZ1+zVUBOFrD/789WJcpKfXfcifwATTUMGHpcCy+mU+QF0+CIW8eRaopRBAgHqMaKh8se4QfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GysAZPywKMQZSKQj4W6IAZIlc1OSCvPHTuALxChv6jw=;
 b=JcwRNZjuxo9MbFiPTPSP+R25spOV0Z5MLhrLKl7aF+KqSOVYTPmTbLMbskeDStwzg1XaI+IrRyKNLwBifYOojeOoFIqs1Ko0Pg6H7UsX/87XZ49ohFG/uUZiC1TYoNemSAleurk1scoXH6qzGY2QZYokYBVvD0dQD1HX992AhlAvuWihyC5T2sSJ4c6vNOBSQvAchmK4rxUNLQFRxDbcFXwMdLQEqHeTiVDFUBjPV1ImawH/AMxXBbdzm0YSH8dOhZPInBPKwlHfDkpPVPRjOGEG64/S/wv5p2UHZ2f9I1/KAFne7mKHE1fcA4dsGkVwZWtWtredc8mZzZW9nSgUXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GysAZPywKMQZSKQj4W6IAZIlc1OSCvPHTuALxChv6jw=;
 b=KZCVd97iEdcBsDwvPIkRr8ZNQaZ5TqBolnvyyzoRUCWtLH5be7jequeKGHnEe149TwTj3NJhDMJiSHOYjJTHFm2+KewNZTs8xeiKOvpR/pHsRyIv1CmciHZiwQaqJx+hcvJUTFePW7I1pStlaKFlDtNqdn/eYKn83xtTglV7wNo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TY4PR01MB17764.jpnprd01.prod.outlook.com
 (2603:1096:405:389::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:16:21 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:16:20 +0000
Message-ID: <25e119b6-5c8e-4332-a35a-e619bef30975@renesas.com>
Date: Mon, 7 Dec 2026 15:16:09 +0000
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
 <5b18d542-2fe1-4f8b-a38d-5af86993164a@renesas.com>
 <2026120712-strobe-silent-ce53@gregkh>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <2026120712-strobe-silent-ce53@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0433.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::15) To TYYPR01MB15118.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TY4PR01MB17764:EE_
X-MS-Office365-Filtering-Correlation-Id: 199929c3-c271-4d01-ba94-08df54750c6f
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Yu2QwFTn2Pyha1/4eSkIQkjuoCDYu1HgZUpKkkU28jw8Xl6jCbSPHgtMisR7ln89sb7VsNpUF00yjGezDuG9vbNYnI+X8ihQjcQarThNHLMcqbh2B8o3HaFaFkTiZYJSrCSmSlD6DheZ2CFoSy44XdZraBlcCutrkjDHzKdEq1ZIOB/KnLWdw8ttJB9djjPZDUmhyCbMCl7GCZ5abyFDe++HljEq6ng5sn8xf4/eF05lNtDUuZ5Ui2LI8aFWcRw5RSwCiK2Lid5HMlcwulLQeBSJVZa1VIx/cKSCwXOjFyXERr16FyAX18JzLXQVsKl96YY1uh7uvKIy9ImTNTkVSxlVeQOdA2msfHv5kZyXkpIdtTaTNCOL43BVAPGxVmmBb3P0Hni3aiMRI2c4Dp9iD9jf1BQ5DiGgvjcubJrJdX2mvwUQbuRZUDdHLduamE7heY8B9aUwD/g8R9stN6mqGvG40A4DJHRL1csjLCUVUS5LyZWXPuug5X1B5l7+CNPY/S6K5emo7UtpI7uDa2rsSBZJAwipQRUJ9o1V1M3bWQnjnc6MXhear+lvYQrkzttCYnCA+/0DQzeif0GGgD3zCz3UKNbXtdxyR5wR8EIgqDsLO3kOKnC9QNJDdiOa9KRv
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RFhVVWdyUXpxSDB0aXQybDdJb1N6My9FdjQ0eFZKMllYSjJ0QTdCVk91UDY2?=
 =?utf-8?B?VFBNM3d3L3ZpcHN5Y0dEV0lKRHBCckZNbkVtSlFYZFRnMmJlY2Q1aVM5T3lk?=
 =?utf-8?B?RS9OOWJNbmhEcnlJNDZQREhLek5GSGRyanNrMGdQelBDV3hsRitmNm4yZC9Y?=
 =?utf-8?B?QWEyS3hsOWxTQ1JPcWxyeGFxaDJyVUFGdDNwenliWFhGQTdrQzhrMnI3VStk?=
 =?utf-8?B?aWFvMHlWWjhkWXV6dElKc2hWWUNkL1UwY3I3Yy9XcWpSZ2M4Z2pYMUc0c2U2?=
 =?utf-8?B?R2duY1RmMWNCemJkQ1BVYVVGaUdRZTd5N2pua0pQSXJqMXZDN1dYY1lSVU9r?=
 =?utf-8?B?dWFsYU9NUWo3TFRHK21QaEZyVTdmSU9RUndzczNvd2xpR09OT3ZxNmtzZDV2?=
 =?utf-8?B?SjhEdjM2QWdXWDMySHh5L1NCWU5YdWZaaWZhc1Z4bGJmUGtBQ3VaaDR5bU50?=
 =?utf-8?B?NzllUnlYOWlDRmhQbTg5eXR3aGJ1VzFMSHg0OW1hRkxGbFBsdFBDM0dGSDQ2?=
 =?utf-8?B?U3llZXN5WGlWL2twazBxeU5weFBiUEtYUDNBeUszTlRZbklvNlFuOGZSSTAx?=
 =?utf-8?B?OWlXMmdDVGYzWWwzaVJrVHMwSDhPcmJRYnB6TTlORmEzb1FQcmVGakVTa2Rn?=
 =?utf-8?B?TFZ6ZXpzeVR2ZElTcWk5aERoVWtETENnK21NbkZKM1M5Sm5WeHEyeFFNRUJo?=
 =?utf-8?B?OGJtVDJHREVKQ2RTZHVzQ0g0ZGhjL2xLMmtpZmNnazNOZERoSUQrb2NLa0h6?=
 =?utf-8?B?azgwRHNzbGxrMXZoWTk5Zm5MY2hQQ09wUEtxQ3NpUVBpeVVBVm83eXJrR1dT?=
 =?utf-8?B?UHpEWFFMT3NKaUZ3WTZyRTVQdjI0ek5OWlR5WGJqSXpoMG1UbXdsM3RtL0Nq?=
 =?utf-8?B?ZWk0Qmg2SkJiVGcwUVRyQWFSQnlZdFlWMm4vNG4vYUo5LysrK3FiZFhYZ2lZ?=
 =?utf-8?B?NmJVR2MrczNXcFZhM2NUWUtNOU9qa3Rva2Y1ZmQxR1dJeTRqYUd6VWc5RFNk?=
 =?utf-8?B?bmVwaTlaZnNPQzZsb01URGVEVTlzYklkdFVkTTVkYlo5SWZMRURFRENwSzRj?=
 =?utf-8?B?aVRhVUlnNFZqblRlK1V4VCtNd2w1WUxzMlR2WEU1UDB5THpnbFVteERpOVdU?=
 =?utf-8?B?amRsa3UxNFJXVnVZU3dmWmVra25XNjdvVElqVjZ5THY1YWJQbzN3OXN4aUlR?=
 =?utf-8?B?VHVYcXVHVnBwSHFHK1JWd1JNVzVrOHJLR0prTU9zUkhKR2g3YlVzOC8veVov?=
 =?utf-8?B?bmJoM2VkSkdKWGNQNzBrYS9OQkE0a2JZWDNoRkRiVXY4YUhQV2NXV2Zib3pa?=
 =?utf-8?B?Ritxb1QyTi9oek1GQzFTOGdPRDhGQ05meWhVcjBsU0lJam1aMnI3cmlpeGdu?=
 =?utf-8?B?QnZFeEo1NjNwczNpSmV0bTZMOXFkbmRVbVBXZkhYUXFJNFEzZFZkekp5dUo4?=
 =?utf-8?B?SXRXMmFNYlZHWkNBVW5adnRaOHg0Tk5tSlRFMWdTQmtnaTBsdE1Va0VYYjNT?=
 =?utf-8?B?NXE5aWdCR2w1Nm1aaXVSbXhzYXArWFE4YVY1YnczTDdmTTExT0FSZ0JPQkl6?=
 =?utf-8?B?T0FMeFRCSlVMMXYwcjF3Mi9OcVN2Um9kMkgzcHpSR3psV2wxTGZDMDM4b3NW?=
 =?utf-8?B?ZU5zRW1uNGx3MTNBaWZLZ2d2Ym9nRU11THdnZXBpOVRsUmxabEFBU3gxcmZz?=
 =?utf-8?B?OXp6SGtqTjNwMVJMMlJOVzUzTlNqeFJ1LzZRRzYzT3RVMmovaHlpUDgwdXdp?=
 =?utf-8?B?NzNORy9UM3hEaVZBc3dXNFh4NjRITFc2aHVILzJNcWlQVzZoeitOV0g5ckJH?=
 =?utf-8?B?ZXRNcWQvZHZWMG5Cd0Y3ZGQ4OTgzRVQxc3h1TWdwb0lEUnRrbExvaUdMRjRq?=
 =?utf-8?B?eDA1blcvNVhGN0FIL2YrYS9ablJGQUU2TnZxRlJWc05jUUVtM0krMUFkdklr?=
 =?utf-8?B?Y2w5bFpDZm1WekhEQkRBT0d2ZG1HRGVIcEZDaGZSTUR3a1k2N0hXOTlqUUNQ?=
 =?utf-8?B?SU1NclkxRjl4bUFaWHhCeWZZWkNQM28rL3ozNTR6Z0tIeFlMS28wNzZFNHVw?=
 =?utf-8?B?MXNnbEFQclNFYm1tSVNGK3kyT0tJQTRuNTV1YlRWNDFWU25WbTIxZ29ySWxy?=
 =?utf-8?B?K3p6RkpDa0owSjVUUzV1UGVabGRCZWNqOXM0Q25QekVHTXFMNDlrZm5CVzVW?=
 =?utf-8?B?T09XMnhtcTd0Q1RsL2VTTVJPV0JTVGJCVkhjTkVwM2J1eXpESmlZbGV4cjBV?=
 =?utf-8?B?ejZyTFd2R2FuVTN2SmtoYlRBWlB6MzU2ZnBudmhGanlQRlQ1RjJFVWg5ck9H?=
 =?utf-8?B?d2lIUVBxSWpSR2JueHNtYWEzdUJuVGozTjg5L2VNbExyYVJYSXhjT0RiMjR0?=
 =?utf-8?Q?9Typ+Z70I+/BRB0g=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 199929c3-c271-4d01-ba94-08df54750c6f
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:16:20.7945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d9cFHsGFat3x9+2nYSiwws9Gs5bWRBz1AAvcjTH1oYQ/0DnC2Hb5t+o71KU4DzKBefPxWNeWwuwT3YlzjaFm4QFGuBReuqdNDuwYev/dSx0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17764

On 12/7/2026 2:15 PM, Greg KH wrote:
> On Mon, Dec 07, 2026 at 02:02:01PM +0000, Diogo Ivo wrote:
>> On 12/7/2026 12:22 PM, Greg KH wrote:
>>> On Mon, Dec 07, 2026 at 12:16:39PM +0000, Diogo Ivo wrote:
>>>> Hi Greg,
>>>>
>>>>> Hi All,
>>>>
>>>>> This series fixes several transmit problems on the SCI (PORT_SCI) and
>>>>> RSCI ports of the sh-sci driver, seen on Renesas RZ SoCs:
>>>>>
>>>>>    - Patch 1 removes the code that disables TE at the end of a
>>>>>      transmission on SCI, which the hardware manual does not describe.
>>>>>    - Patch 2 stops the TEI handler from turning the transmitter off
>>>>>      while the xmit kfifo still holds data, which could stall or lose
>>>>>      output. It also covers the TE handling that patch 1 no longer does
>>>>>      in sci_transmit_chars().
>>>>>    - Patch 3 skips the software clear of the TDxE flag on SCI, since
>>>>>      hardware clears it on a TDR write and the extra clear caused a
>>>>>      spurious TXI and a duplicated last character.
>>>>>    - Patch 4 forces a TE toggle when restoring SCSCR in the console
>>>>>      write path on SCI, so the TXI that restarts an interrupted drain is
>>>>>      generated. Without it the RZ/G2UL console can hang during boot.
>>>>>
>>>>> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>>>>
>>>> I saw that you applied this series to tty-next. However, there is an updated
>>>> version of it which can be found here [1]. You may have missed it because the
>>>> updated series does not strictly contain the patches in this v3, but rather
>>>> adds 3 more with more fixes found in the meantime. This is relevant because
>>>> in the updated series [2] we address Sashiko's comments on Patch 2 of this series,
>>>> both here and in v4 [3], which were found to be relevant and eliminate bugs
>>>> that this version of Patch 2 still has. The updated version of the patch is
>>>> here [4].
>>>>
>>>> So my question here is what is your preferred approach to solve this? Are
>>>> you keen on replacing Patch 2 in tty-next with the updated version found
>>>> in [1]?
>>>
>>> I can't replace any patch as I can't rewrite history.  So either I
>>> revert these, and apply something else, or you send a fixup patch?  Your
>>> choice.
>>
>> And in any case patches 3, 4 and 7 in v5 [1] should still apply cleanly in
>> their current form for you to pick up.
>>
>> [1]: https://lore.kernel.org/linux-serial/20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com/
> 
> That's obviously not going to work, please send just the needed patches
> as a whole series to apply.

Ok, I sent v6 [1] with only the patches from v5 that remain to be 
applied. I will send the fixup patch later.

Thanks,
Diogo

[1]: 
https://lore.kernel.org/linux-serial/20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com/

> thanks,
> 
> greg k-h

