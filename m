Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509608;
	b=eX4nmA7XesfNWG3D3guObsbANZOv1arugQf/rNqhYTtyDePKBoo4b8jAzXe6MXwWfc+9
	 /smyc8aeMVg+3CYT9NyCZ3jRKqvanZ3kqT2ZmRRts6taCnYpC3axUw/dP2J6liY1p0Wh/
	 GxwQKNnBXLsWrsWZCto7lMXwoNrprlKpgz7teDDcSjXS4hd2eBnkjwDRslJ32luJuBQil
	 nnbzAjbsSV3aSeZq7utc5uxq7RGlcoVcmhKN8VjHjeguA5+f+oRTj3hCYRJ7HrXUMe4Xt
	 ttjVBXapwY1RZPc0XpPixfvXpOnwul/3VoNP4Csj/VlD8lcDXWJTLdUEfHBHc/Yw21w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509608;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=DUe5qTg6bRZtRKV45g08MfsWl/hb0DkMde9MbIZPDLM=;
	b=G4UNUjug6c/ymn5OBkHLL2gbnhcsiPGcubyNO9xwHp0i/uRS+5NxlMPlwPwPsBiPlc+6
	 1rnjsXGs1tcMdEsba/flaFTzhUXL4O3Vp7mflTnqXcEFlNtkavP+mK2fORq5BIzyRNSmQ
	 uFkxVoNcpDYlqmjqbW1uAp5N1D3sjp98TxMn5BDZ8b0tc9hZsmVNaNVW/vjpr4DfqNTzU
	 fGtxLB4bYDw/fUjiXCz/YAqDukNE5TA1llW/Ay6rBtmkim5sktbsmvIar8alaHpU1VF2T
	 h4SOy2wXq8V04e7yJjS2S6RPfxJWXXZkJRMw1FeN9VaRaPACQ6nyoKOp0l6OqvQrbHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=0IolIUYV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.122
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023122.outbound.protection.outlook.com [52.101.72.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DFE606A31D;
	Thu, 17 Dec 2026 12:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=0IolIUYV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sWflMS8HO+D1EmWUBi/ierGAh6kXry3YYgeQhSsXwTr0nEUdACJeLNnKfIO2nDKZ9ot6XpYGu2M3qWiKOfcFSVJJSzz9Hy+Gn3TjZAPewEJTZ4C40mRw+UGazwj/BeUDuI9QQWegep3nFH1qvxhpwZ6Yp+rbppduCiDw6ToXBprMez3CCbApj9U6s+PiBFIiwhlnX3eUfLwRgmtyVqo9OsKX1uhvRSutsTnm5IdTKHy6K9dP6xX1INjQMAex3eT+civ2QVI9T8Yx6lkv5YD2BxGnsKJ3DN1FyHcJsxFXovezif7bXa4RzHt4hi2keHAC6EyhPyDygjYccgzGbyl/VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DUe5qTg6bRZtRKV45g08MfsWl/hb0DkMde9MbIZPDLM=;
 b=wLPbWQMUutuKv/GBoy252/Uaw9ihQia+6Rf4fhDmx6ZMwkA4jPByl0APoetK/ZVVGKaGf1vq3ZPNFo6+OHgweGxo5SNuHvNMQQR3mKZ0jxfqMVFBMEWaXkWQgFUOuVzKBLXvtUYrs5xGKjrGgiAStwazZMnpNxVCndtJQJybCyqflRAOgWnUkRxmvAQwkbHO6mndVe95XtqE/xvbsvW3i+WcfuAFW953NRE71+tymp9+6v/ffA67bseCkoqnx3YMlg4xGaEnqCrEFx6WXnq/THTD4Hm33XH04U/xtAn3XN8uKeWvPUAnY7+ruPbvv057ncVjQKHbDxpjVLH6QmU8hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DUe5qTg6bRZtRKV45g08MfsWl/hb0DkMde9MbIZPDLM=;
 b=0IolIUYVR1WinaklOh8wKBODBl+plhKppqL1ug2O537rj1Da1/LmdvbgCnqwhSdMl+2J4MHd5Zos/gYh110icz3BnRf9eF8IIcw32+LZoiFBbPyG013g/esrkw6OtuQnLGMkynD5kjItTHGAdYUCaEvxVwUrg5NK0gFrsgGJCFk5d2A5uxP2HYKgFQZwOwN1yIal3LDdHkakUT5nxim8+EWe32JrppgpRqwBq9RxJV79q2X1MYcglqlzgJH6MzvjouT3HgOxKH4MhCUN1iMXf8p80qn2q7R067LR8+AMpMD38UIPi5wx8JH4YqSENFyxioVLLTrkyIoDUIFfLJ4Ufg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AS8PR06MB7336.eurprd06.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 12:13:20 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 12:13:20 +0000
Message-ID: <c9ab08e3-731b-4f44-a62e-dc53409d9ea9@vaisala.com>
Date: Thu, 17 Dec 2026 14:13:18 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] serial: core: two fixes for the port removal path
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Johan Hovold <johan@kernel.org>,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org
References: <20261116-serial-core-remove-deadlock-v3-0-899237225221@vaisala.com>
 <2026121443-emotion-statue-86d0@gregkh>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <2026121443-emotion-statue-86d0@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: OS6P279CA0044.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:32::13) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AS8PR06MB7336:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1597d2ce-ec7e-42ec-beed-a35abac018ed
request-id: 648c7d81-0c60-402b-bf9b-08df5c3723c1
X-MS-Office365-Filtering-Correlation-Id: 648c7d81-0c60-402b-bf9b-08df5c3723c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|261021121427099003|10067099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	S6Vuu9CsEQ34pvPj24h5sJ4uej0qWQi7vKree2RlecIAPbZYlyugstHw5NFav7V8riEaYuZWvVnUaP3KtIPa/66bB2yb7ALxfZ9nGVWnCYhpobk6XdkP7qeX3v7VmkzLHvPXqs+HuZOrXikOCLr+zN7NTe/JqR5SABM2yaG9tMLwngU1E7FtJQpB+f/O4rvatFftXpKxkNevWl+6lhGnDJ1XIXsazbuusZcq+0UxV414dmT5hbDwNJQiFAFSMdj80Pi0fJASHxO055heYa1ECCGI36mmWlSsb5q4++ATy85rODaCM7DYZpKBM5Xf2ua+JAi9TW20UJUO15JQI1oh0S61SdjALC6vWzlBuecksHodR+eUL+hfNFANU2/gq9XBU8WyfuB8O0QYK05JhDslgFZWCxYaBwh3302OZVpgs3C+7je3/KwN7wOnGlIhrT6b5QOgRjstQuJFll23WecufEJBSoAOMYJg6etsB1pOAmuT7+tqMqdLMpUbViY7xPZ1KnGwQCWOVjZTwlrZ1yfW8ylLn5bhdTDXVwlK7usrDB640w5E2hAphTfEQFFe6ZH9VOqnCjNZCvrM5EXtayCd0DtTtqgQVgZfrpga+FW+TKYNrnZ5anxwRrNgCcEV7I/J
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(261021121427099003)(10067099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ajd5QUJjQkVjZjF0MkZ2OG5NNFpMTXU3VktoM1Y3UFoxS1V6ZW5ZNlJTU29n?=
 =?utf-8?B?Ty9ZODhiNmluc09nc3dldW9FSG1MRFFhbDZLL0ZyZFQvUXM2N0UxZmZXcmJy?=
 =?utf-8?B?UTJwQVM1SUJJMFlDK2FYd3NnSEpnYkx5VHU5SGxyT2sxaTZNdWFEK3lKNld2?=
 =?utf-8?B?Nnh1RExRbnFESnAxOEtEMVdMM3ZzZmJ6SUsvcWNiMytNVzQ3Y2lVRWJTY1pC?=
 =?utf-8?B?b0xtOERzUTltZ2pTK3JnQVQ5OU1EQU5Ea3dmcDJBUlM3SzV2bEJlVXFDTWxT?=
 =?utf-8?B?TlB3R09QRHJmcEU3KzFyMUtlWko0THhIKzlaNC95STBjczVmcWY1TkdoYWhx?=
 =?utf-8?B?dnJQRE1BMkREVWRuL0hLNlF4cVhCOGRkRWVjNG1idmx6OC9Sd0lxZWJDaWY4?=
 =?utf-8?B?TVdMN2NIMUtDRW1rZ1drSzg0T0l3M1NNQlU4UGlCWHpGdjJDTDBqTXp2VGNS?=
 =?utf-8?B?d2pGbTlOMXcyNWRjT0ZXWjF0RTJ6SEJYQzMwYmR1NmJJandKYnVoRy85NStB?=
 =?utf-8?B?NUVIOS9vdGE5T3k0akhEMXF6bXFBWFU5UnJGSGZVaHNPcVNBV0k4Z0hUb3Fq?=
 =?utf-8?B?TjBGbU5IUXh6c1VId3g5c1FTMWhMS1plelZLWWR3NlBoSjNvb1hLUlExRUpN?=
 =?utf-8?B?MmlGWjVDbmZ0TlBCS2ViRnhGNjVvTG1iK1JVazFXejRaalpGY1N0Z2R6Z0pG?=
 =?utf-8?B?NG54VjN4c0RHbVprYlE5WFp0YzVtTmhabjN2ZnMvZEVZMlhOUWZPcnpTbFp2?=
 =?utf-8?B?UU5LNDh2Nmk2U0xwUWVka1l6NHVCZ283alFyQUpTeHNvUXRMcUFkVGVvcitt?=
 =?utf-8?B?dTJYSDZiSGpleTM3d1BkUkhKVlp3dDVXREpQdzExVmcwaHNsU3dRT0V5eWsw?=
 =?utf-8?B?bzM4eDIrYmVsMFEyUmFRZXRWVlhvN0ZMNEJtTDkrWkVpZkgxUnAyWWcwZE9D?=
 =?utf-8?B?TndvMVVWcGgrVGNvUzk0YlJzbTdmc1RmMy8zOTI1RFhhU2grVmgyTnhmSnpV?=
 =?utf-8?B?SG1Eam15WWpuY3Vxb0ErUU5kSkd5TlppaDZVWmg1SE5keEJwSWt0ai9tR2JN?=
 =?utf-8?B?K3dSYzU3djBDSnhONzlLemQ5K1ZVU3RRQXpCY3pmSmFCVCs3a2R4Um9MVmNo?=
 =?utf-8?B?dUZXWGQ4SkJ1Nkc0cWxuWlIyVktoRXdqS2VJYzZzV0swc3NTNU4yZTY2azJp?=
 =?utf-8?B?eUEyL0FCNVBPRlFJRDAxeU94bXZ1aG50Z2VXRmlIcGR5U3JDTDFWUkx2UW5W?=
 =?utf-8?B?RmNBUkp5ZVBLUDJ3OEpYQWg2cjlYMngrTHkrY3lDMzY4NytjQnNmdjl1MHFR?=
 =?utf-8?B?OXVMcGlFUTlLZEtnL1o1ZXNoZmw2ZUE0NmQvNEl5YkJpTmkrb08rdllIcitD?=
 =?utf-8?B?TE43L1lVMVd3eWVDOCtCNm9uQklkUzRIWnl5bEtRZjlMMjdMOUZiQ2RodGt2?=
 =?utf-8?B?TlhUdGFWRWRvNEdZajN5NXk4YTEwem0xSEtJY3h5cEg5L3NjNFpHbEdKUUI2?=
 =?utf-8?B?MWU4RS9vZy9teHE1aVVxZUN5MUx5d3cvdEk0R2pSWU0vTjZDZExzVnB4b3Q4?=
 =?utf-8?B?SGhpbUUyUUdnMnEwcFB1UFNPZVpVdDJZeU5VSEgxNWgvMU1IVjFHNDUxYUtj?=
 =?utf-8?B?UlVGZnNua0FTM1p5ZmR4clBzcUk3VEdLZnNHMUxkUy9tYStHbTNRdEVKQVE2?=
 =?utf-8?B?dGR6c3pZL3ByVTIraDFwWjhxeEpvMGtYMzdlbVYycndNYXdCZWoyeThsZkhO?=
 =?utf-8?B?VVVwZHBGaENJTjlTR2xRSy8yVmMwVGtqbkhzSWFqUzRnMUZ0MThiQndSMktY?=
 =?utf-8?B?M2g5T0xkd0FYR2tPSkZXblA2WFJzU2hBZlRuTnpGbk5hd1UrNTdFUXVSZFhi?=
 =?utf-8?B?Q0REY3ptNE93WmxTZUpEOUNjNk9qRGFxQUJqbUg4d2dCQlU5L21qalVSQXZk?=
 =?utf-8?B?SVR6R0tNUlYxK1VPSXZTbVdaTkd6dWE0WGlia2JKRDdZVXNJb3hoWU5TT2Jp?=
 =?utf-8?B?VFJhZTZKcXQ2aUM1U214VWluS2xaMjNiaStvM3g3b3lXT0dhV2dUY2h1TWpP?=
 =?utf-8?B?SEJxT1BabjQ0UGo5NVdEZHl6TXRrZmJOMlcwcG1IVlUxcXVDOHRkRFkwTUg2?=
 =?utf-8?B?b2h5dGE0NXM2MElIZGEyRTBGUGZHZGNnWWZPU3lENmpFZGswMzBlQjlDZ2NT?=
 =?utf-8?B?bWJwbm1UdmFnUTFGZTRzSVBLUnlwWURlVWl1WU40dFVNcDg3ZzF1VmNzVmxl?=
 =?utf-8?B?QmZuTTViNWpVSGRpbk1wdTI5QXRmaXdLR3RMMDN6a3VVY0RtenpkTFcwcEM1?=
 =?utf-8?B?VFRvZjYzS2pkSnN1T3ZCSXIzNjNjR3hJU1JTaUhubW9nQ1pDeEVhTWNETHpw?=
 =?utf-8?Q?RTx2McLl4vRE6XbQ=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 648c7d81-0c60-402b-bf9b-08df5c3723c1
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:13:20.3724
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sw1Naq35qSAHNiD/2OumHHXw6Ai0yMc7TcLeAxL4+de+aqcu8MCU41NXOLqZXAef1CX9WnOa4ZwHxLUx5EwVJCTnMdUfwKrebVe0G/s3jwc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR06MB7336

On Mon, Dec 14, 2026 at 05:42:26PM +0100, Greg Kroah-Hartman wrote:
> On Mon, Nov 16, 2026 at 08:06:27AM +0000, Tapio Reijonen wrote:
> > Patch 1 fixes a deadlock between port removal and a tcdrain() in
> > flight, present since 8ca59f7baee7 ("serial: fix ioctl hangup
> > race"). Patch 2 fixes a read of the port after its last reference
> > was dropped, found by review of the same path and not reproduced.
> >
> > Reproduced on a MAX14830 (max310x) board, on v7.4-rc1 plus the
> > board support, by unbinding the driver while four processes
> > drained a few kilobytes each at 300 baud: the first unbind never
> > returned, and the hung-task detector reported the unbind in
> > wait_event() and a drain in mutex_lock(), with the drain "blocked
> > on a mutex likely owned by" the unbind; a power cycle was needed.
> > [...]
>
> unbinding a driver from a device like this is a root-only thing, so I
> need to see some real reports of real systems and workloads that hit
> this to justify this being accepted, sorry.

I have no report from a system in the field, only from my test bench.

Two things that are not visible in this v3 thread:

Johan reproduced the deadlock himself when he reviewed v1, and wrote
that it should be fixed, although it is unlikely in normal use:

  https://lore.kernel.org/all/avSAyV6QE0Id3rAk@hovoldconsulting.com/

It is a regression from 8ca59f7baee7, which is in v7.3 and tagged for
stable. Before that commit a port could be removed while a tcdrain()
was in flight. Since it, the removal and the drain wait for each other
and the port stays unusable until a reboot.

The sysfs unbind is how I hit it. It is also reachable at reboot:
spi-bcm2835 uses its remove function as its shutdown hook, so an SPI
UART behind it is removed at every reboot. I do not have that
hardware, so I gave max310x the same hook on my board, as a test-only
change, and forced a reboot with four tcdrain() calls in flight.
Without this series the reboot hung in two of two runs, until a power
cycle. With it the board rebooted in three of three.

In your reply to 1/2 you wrote:

> A mutex for an atomic write of a pointer is pretty pointless, so this
> obviously does not actually do anything :(

The fix in that patch is that the wait for the references no longer
runs under the port mutex. The mutex around the write of
state->uart_port was there before and I kept it, because the readers
go through uart_port_check(), which asserts that the mutex is held.

Is that enough to take patch 1, or should I leave it?

Thanks,
Tapio

