Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297232;
	b=zU/50DU48+cKPn7lRygK6NSlxJohRmDzmQkxf1r8LGbkS3fjhPYvJiPG12RBLRFpbHEE
	 M7YTgKiTn39FSmSCA+U3zYWLuzoTuYi/WHzTR4LFu1G7pVgKQclOr6loFPo52H9tYuXlP
	 lIeCpzQ5HrhdN50COqzauqcpqs0Cp7z6CMmji+xlokODxlrUXMchopqWlz0TAiIdWsoug
	 4oM7TLXqbvjWMwHKfdHbGxMC7zCSS4xk6nLF9qqBEgjGTOk4kPEf45/RxoVaTyr+h7urW
	 +9LjfnIeeqX/qxi66Xgi32kefPCbwxWT4k7vLr4SoXFmM6i39yWHu06tNB//WHhPrnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=lo4y0NZI8iCGbQF0WVXX/wnsaUvO0pGMKrbReYkZyUw=;
	b=yCRCCRiynWhyJelYUUj2gGSWhAFc+8AmCZvTtu0wF2cYHoNwzjovVPbX5m2y19wyuGXQ
	 g3R9FmMD9er9xas0p7ShQIH0tblsDAeXGpvcOQy2YVmM2qX9pywSPjxsvNJQC4EDLO75B
	 c1+ZLX7B1Cw2TLR+b3UP7E0lnUJncmblSqpJ9Dx3+rYccaqLX3lpoBsk0OPW1C2qz44xG
	 i7ieQdvVowCZ5XT79zdDTHenR8e6xbKRy3zReZzl14aQnaqcWbK+ayfTivyFJIH6pVl4r
	 MWH78aMaM4bI//jJy0WAyanjoBL6cpD3xdz5/VQfgoxaKEw7HnzI3lACxc41rm01bfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=zIUtUaCh;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=VpUSCS3z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com [66.159.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FE7606A322;
	Thu,  3 Dec 2026 11:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=zIUtUaCh;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=VpUSCS3z
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
	by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Abo8B269678;
	Thu, 3 Dec 2026 15:26:56 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=lo4y0NZI8iCGbQF0WVXX/wnsaUvO0pGMKrbReYkZyUw=; b=zIUtUaC
	hbVRWs1mtPHIkazj4IR8ijAdUgJ8bt/qs2k+zerEFz3DBXJcbgTREYyAhOTk1iun
	4Sv2Z1JthCbdCKM/MQbLDP1eoRQPB3aimL0+oSL6ITrNklNwyofeTz/C0xhtCqm/
	4On/ZS3EvjiQOY9uErORMg6lB9cKCU3cwSUIUSz//XU50LJzkxaIau0WfNSjjeQb
	lECjv2pXtCyzIhV1KnmL5ErN/0CM/hZddxdqUIaHeNBhZKKlcq4lf+1EI1ZSMqQD
	1C3c0DywYnymgkBt988QjD3L2fAaoY5bRDP3AWzUjz5fNPZbhnDbtcJFBxtmDxZU
	CFg/79CjJDHkiqA==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020132.outbound.protection.outlook.com [52.101.159.132])
	by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4ja832h0er-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:26:56 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fFcmXEMsKRvgYDaTy9wKXc1D2VjzDCqszbLgtF84/8I4kI2VM1eaufDBinxNqZiWYNQ8ESRki82I4VI1GsDMsIxSqkkBLeTs0cav+Nx0LypvFD4s9wE2g/jOhiOeVOeQZSlyHvakeA7zraVQBATABsW6GzB11/SyP4U+5WIWNDV6prbU3I6EaO7KAw/BAxlSpvX7AsLXENraN02S0XscsRMILW4mgH9dLHEyiEOJim0Kk9CUZK/o4sza1PDXAF34E0Rwaz1NoNuaQC+PT3zIYex7usgeDbzZJl4cO+lb427qfteiO46rfrZyZiCUWw5qvcnoXVsNLtJ7Zd28koAHJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lo4y0NZI8iCGbQF0WVXX/wnsaUvO0pGMKrbReYkZyUw=;
 b=vn2ztW7MfztadZByHid+Gj7MxDndGsMLiyyOrjpPZKD6x4W9Ef4hTjquP6tjmo9wlZSSOISYVDL5BiNJO8clrBu0Y8y8MMEjVwxHC4iY3eZ4x5YyA0x52CN1sJy2AaZPmKSfCCSV9i6AfFJE3sczI9M+czcTgoAFOMUMs3vHhiF3pCFs0RpuWZZqaZvAH5HEvlQYbO7qlqTRPqm7R/IDJFYaTfT/m5Cv43WJ5Lwf6sAMDSEBvvJo7OxhrHHX/Ol++JlPDeniJtPd0hHsSVUiy8FzwXtYAHhm/B/PiuCKV7fkbpr+xdD25LoEehv31vA+1D1AHa/KkJf4poxLa1zmpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lo4y0NZI8iCGbQF0WVXX/wnsaUvO0pGMKrbReYkZyUw=;
 b=VpUSCS3zH/nK+Rmjqpud3YrZz+jGwMY7X9SHy74VFvW3ffC8hjDSkOfZUA7jCiSyGzkXObcKPf/12OLtf1HdRPUT8qQVJSn4rmoXc/4M/2Eldi7LTJDTWa4bATu1w1YvTtM7eK+zY6/NmaG6gRKjgAP0IWzkAZ+NrAooPb+zHxk=
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM (2603:1086:300:55::12)
 by DX1P273MB0233.AREP273.PROD.OUTLOOK.COM (2603:1086:300:10::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:26:52 +0000
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3]) by DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:26:52 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Jiri Slaby
	<jirislaby@kernel.org>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] tty: serial: ip22zilog: Free the interrupt on unbind
Thread-Topic: [PATCH] tty: serial: ip22zilog: Free the interrupt on unbind
Thread-Index: AQHdgckbNMabtp7v8UCN4KkJf+U+HLdIm40AgAKTOAA=
Date: Thu, 3 Dec 2026 11:26:52 +0000
Message-ID: <0AEEFBF4-C3B5-4B1F-8055-C91EFC22AADB@mbzuai.ac.ae>
References: <20261201-s2p-d26-v1-1-a39b4ded58a6@mbzuai.ac.ae>
 <2026120132-coastal-mossy-280c@gregkh>
In-Reply-To: <2026120132-coastal-mossy-280c@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX1P273MB1081:EE_|DX1P273MB0233:EE_
x-ms-office365-filtering-correlation-id: 94400617-ab46-4b11-f83d-08df51305486
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|786006|10070799003|366016|1800799024|23010399003|11063799006|5023799004|4143699003|6133799003|18002099003|22082099003|38070700021|56012099006|10067099003|261102123227099003|261022113327099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022075727099003|261021130227099003|261021121427099003|261021135927099003|261021123027099003;
x-microsoft-antispam-message-info:
 fsTqWcfc6/bSk6S5hXG5lP40cs9pPYNyOpCTfWcjtxWvCRewuHU8l6dSixUGFtruHIVtNCK85oYMg5X3wUWHHnThu5TXRPHalcGiTb53LhwOTCww/4fG9BRCoF6CZ8c20pYC1gjtNbfCYx7ULnT9i0Ju1cAFk6cg9ikPs/s3woZV1mjkGGXPlGwKnb3o+p8L3Fc09B2Xi0MKG+aNNE9/i1/MYFz+qhGTd+JUA8xbhnlk9SEBT9UI9KX/SeIWuQSxXToEZNMB3B+xHxr37wNs6cZUNhtM9vckWy4P+Rn+PKA9cajPTPMTOFShHmCpy268l2yU1xw+xT+7f9ESgCHLsXJuL5QaouK5dHtURmtYIs/eEB8FZtORvOCM1+dOsXXqdfwoQmezFYlOlE+yDOGll5iVqM9hfzd6EgRYbiM8NbujaZcLUtF/HMSlmI9sejeF+5KgSammsfgXFeFlwYMuDaVts+EL1VRNDsPfoZzILvJH7tcoweVcA5wBTBaLzCki5FVstnwmwONXHf+A0YZhmFc7nI6ETkwrL1pb/YlTou9GNTCznvXr76CAxPxwm8FHAee+vBIDwmw6dW3cQd5wAAxNA6E2jdFWDwit9wbZVt5i26id+XcH7Sie27Ftr5oUXpvKMo53HpiaG9k2PoYqeCLx1jehpJfif89UEsiH2Lr25gYwxr5vGhK9DjQQTAfs6d7rq8O+UAZWedcKcin6Ig==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX1P273MB1081.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(786006)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(18002099003)(22082099003)(38070700021)(56012099006)(10067099003)(261102123227099003)(261022113327099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022075727099003)(261021130227099003)(261021121427099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NTlsYk9IcE45L04xRjVuV1pQdy9tN25STXhjaE5tdGl3WFltK2pBWHlXVHV6?=
 =?utf-8?B?aGpjZFlXWkd0NGFyMHhuRGdnOTdQeHl4Mlc2K3k3azVFYmU2L0JQV3Z2ZUdL?=
 =?utf-8?B?b0sva0hFK0lSejYxK1ludm1QalYwaFI4MmFoNDRHaGNuL0Z2bGw5eDViRFBN?=
 =?utf-8?B?RTR0MEJQR216RnJsdGNyeUx4ZWEwaXBWOExDNFJxVVBqSDdZaGNPR2Z3cDha?=
 =?utf-8?B?VmtEejlUNEFCam9kTC96SEdFOGd6THFBTUt6d0VxcTl0RTdLRUszZUQ3c0hn?=
 =?utf-8?B?THlVZ0wxQVcvMU0xYXpmZmZiZ1R5SlVFdm9tVUVSN2xJVnBBQVZWN1o1d3ZK?=
 =?utf-8?B?dHROTU9KWXRGbnhuRmMxMFpWYlloZWJTeWk2SXNkMktYWkdGSDRmdW82RGE5?=
 =?utf-8?B?UExCM2RVSCtVQWRzZG1sTktZVjFoL0RjK1E1aElrZ3NVclVWQXNQRHJDOWVJ?=
 =?utf-8?B?QjdZdVBheTcwdUdBcFNZY0xmSWI5Vk5VMUs3WkdEY1hhVko3WmpVL1ZlM3Ew?=
 =?utf-8?B?VFdjVFNvVnJwZEx2dXFjZnM0dGxJZUZIQTVyclBQWWdHckwwYitVSkRVZUhB?=
 =?utf-8?B?aGVoVFF3ejE0NElSOHM3THd3ZkdVMkFrcmQzRXdkSmpUbXRRbkU4VFViallq?=
 =?utf-8?B?MW1SUXNGNjFWTVp6d1ZiWkpYclVOWk9MVFVOZllaQ201QnBzNmJRZWEzTFpz?=
 =?utf-8?B?ZHVoNHk1dTdpUzFDek5BdURCeU8rV1FTREplbnI0QWV4TDAzMHJaMXdtQ0Yw?=
 =?utf-8?B?ZTB3Y0JTQ3cwaEhzMkVXWllFemlXS0ppUUtPREpOeUJQb1J3blkzRzd4azU5?=
 =?utf-8?B?TStXZWFDZ1hBV3ExL1Jyakh2TXlER3YvUmZ4TS9id3lVMjZ0bTAzVmdRYzh3?=
 =?utf-8?B?Mk54NVdPVTBKQlp5ZWFKNVhZWU5iMTU1S3pNMVpDMkRqSEVqbitSWTJTZVNX?=
 =?utf-8?B?Zi92MjZVcTlyMXFXTTh0Ukx2TGtEQ1Z1LzMyc3lOMHZPaW4xc3ZEeVZmdGxG?=
 =?utf-8?B?VVhRRXR0MEM0VGQyZzFkb3ArS3FqaFpjR2E5eUhjVS81bjY0ZzNQN1MrY0Ny?=
 =?utf-8?B?bGtIdU9DTWFDRG5jVllkR25HNGJFZ3hVbXRJYWxxbEp4WFViQTdyQkFnRzVu?=
 =?utf-8?B?TjU5TzJHamkzeWZadGpmUzhWUy9sWWxxRDgzeG5RK2M5ZFZzY2R6WGFkVWtZ?=
 =?utf-8?B?QklHc0h3TlFOVjVCcWdZSy9WSFpXTUlkeW80emNRR3MraE0wQ1EzcXI2a3dp?=
 =?utf-8?B?dS8rbnJSdy8zMFBKYlJYb0lnWXNLaElOeXRiQ3B1cUo1MXNUQ0VIZlhYQUlN?=
 =?utf-8?B?ZVNqVWJKNTNaVHFrbUljQ0FuSERMeldyZzlIT2ZyTCtmelBPYjR1NXN3UHkw?=
 =?utf-8?B?V1hnT2swY3dlQUlyMXdYWXpMQlJCbEhzcGxvTUZTb3kwR0RCemViL05yK0NU?=
 =?utf-8?B?WUZWb2VnU1pIVTd4MjQ5Z3FEQzRqc0krZERHV1JnS3hnVGNTRmRaeFZOYk9F?=
 =?utf-8?B?TFk1VkwyYmk4VEZxVkN0RHpQRUVuVkhFUlBDbm1DWVN2dFlmM3BMbHpEYk1U?=
 =?utf-8?B?cE1jd1lRai9OWHZMM1FLbzZ2VVNlTnJtbDBnaUNwa3RSZnd4Qk1vZXNtMUxK?=
 =?utf-8?B?a0p0dXRCQXFaWE1LclJsS3hrWlVQa25GdEZSdmRlUVhZSzVUZU1PSWE5YnZY?=
 =?utf-8?B?a0tldHhKQk1rR3V5QXROcWpkVUdBMVErRWJZQUIrM2p5U3dOR05HTXRrc3dP?=
 =?utf-8?B?QzVLenVlM1Y3ejVGWlpheWFnUEtyWVBtVm1vdG0zY0Q2Tm51YjF2UVROWmNq?=
 =?utf-8?B?SEk0RWNrYjAyRkp0SXVadVpuOUNRSkprTE1Na2c3VGwzUGtIY3ZmaHpBVS9p?=
 =?utf-8?B?eE1KSW1jV2IzamZnYmJtWnB6Y3R2bFREUGRXN2VTZ093U05qSEUvRlNMcnVi?=
 =?utf-8?B?anRIWWVpWmZnSmFsZ3UwNmFoYmsyLzgwN0QxVlQxdHpyS3F0YkxYQUJkTS9t?=
 =?utf-8?B?MXMwVDVWczVKdGxsWGpZT0N6UDd4N3BzTFRGSnhpa242Z1Q5RDRhZ05kZmVo?=
 =?utf-8?B?eGFXcC9BdWY1MS91NUZJcXM3TTZweEk1UWl2SEF3UzNoWU1tWTZwNUhKTmZT?=
 =?utf-8?B?T0J5d1c0eTNXMWlSQ09tZVhob3J6c0VoN2RxYkZYcytwT1VaZlkwaFBnbWFJ?=
 =?utf-8?B?UWszaVpkRy83WGNPaDZhd1A4UWRiZ3p6TGJZeWg2TTg4M21NMHlraEE2Mmhr?=
 =?utf-8?B?Tlkveng0cjl2MVJTekZHcWZHOUJsbjE1SGgyajBmZnlJNFJ2K1FjWTR1Q0xr?=
 =?utf-8?B?NHF3dC9ELzF0b1F5NHhQZjJMMGg3ZFRoUDlhYVhJWHpZdjF2SjhZb3c2Mzk2?=
 =?utf-8?Q?Jzk+5K5XywKar3/u6b3s5qHMlsGzG5ZtnUmheVFbcGgDg?=
x-ms-exchange-antispam-messagedata-1: GQwG6gcj0PAkA1obsLoBoYr/9L53bIaOE3U=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3D29876E9C718C4AB9A5F2F2C6B7BFB1@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	nm7vviY/0saQ4dzDx2plkWzjlCybCO6aSi8uGdOC03iVd0SSCcl9uGmIlWBTR0vo6MGzJfbqDlPvycOPShS0+jDDujuLQR10GoaA5IpIPOqje2OIKfIntIaTD3MBIeCp5JlaK+h4KhAboRxPUbgM33XcbhYtZ3WGIRBcjfgPoeqiI2xhVSIUH6cubov65b2i4kCVDyyOiwQ42ApKIPz3iaaKNBU22tMd1vBnYOme0kOMo3QAQnQ+cqfuU2ace1kRdzIVKEhb1qkqmq0jUGq8rqHmjafL1G0z4BEVOUxJ8sZcukiT6ZjGnrYeMaCUw+YHtBRfz9rqa3/madesuj6yMg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	LR3H8ta2gIs5L/04p8U/Y1NyOY9M/eO8SHkxvKvpB59tqT9DO1vLitvwockT/6O99GxIQKddMY2bg9Q4RG8gMI+viDs1t3r+4ryShaP/FL3+pCzVLF2awLPdE4PsnYT5fFmalnqirAtbuVtAeyo0KcB8jzE8fjcvh3/0oiMQEu3u1o4iW9UzP4B639eH7MMVXY+oL3+GFjWPTItFQfZvl/qS5qd/NB3lMoriR64NPM6sdlz2g/rU+ME3HJPVvl+/tQeNo49xJWSjQgueQ6bFsDBpm3cSIegFSANylik3H6WKVuUuTP68LAGF4PHy/wOaRbABSSxEmMuK90blXobz0yR+k4w8XqCD6F8NhdSS1m7abza2plTPurJrP2ZM0o9XztYNmzaki1zHZzyuf7BAmayfuVhhyKS1dAfwsN41gAlXBG1JpCIQU6UPbZunvAR/4jjTl+B9Y2zm2ozmBmiJ/2oE5S7hNDyL1En+4EQvJhioYjzV9mpoXyvz06wSnS486+oxhErvGRBnRO1NvCum5h/LHbQL9yURXEOdxwpKlv2LMWbf+4qy6XcKPu6JohaRoEXiQkoDJs5qCuz/lFmYuVo1eWvvadVIR50MqLfCycWlBHNk+RGJf1wDmmV1DsnE
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 94400617-ab46-4b11-f83d-08df51305486
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:26:52.7821
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YXqe/y+iOovqh5XDNLKV/r4lCJIxzp2AV6ZgDvwkksjiQ6B8l8pUvBlExSNa8gUP0cXMnJ+cz81LYlFNQrtmPQomrLBvQfvPjQxtOUP1yWU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX1P273MB0233
X-Authority-Analysis: v=2.4 cv=VOxIDNPX c=1 sm=1 tr=0 ts=6b115200 cx=c_pps
 a=aL21F5vWPBEO2EPyoM2C3w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=ag1SF4gXAAAA:8 a=VwQbUJbxAAAA:8 a=IS5IXQV9Z07QD-yHXVgA:9 a=QEXdDO2ut3YA:10
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: RixweV7n1vrikyJdfLqNv9EkzZcrSOEt
X-Proofpoint-ORIG-GUID: RixweV7n1vrikyJdfLqNv9EkzZcrSOEt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX3g5+w1C223Vs
 XI1ZcKCI/H2g2l+43Od7rzERgam0xeDCru4bUfi1Q2bNn8t69ryWoe7iOQzy8Qjm5vqgz/qzmEW
 uYMyORRNwsMVL9PkgaIO0obmNqY/Qdqd9lNpiWaJ+yzrdxWms0TYpxqTdVsmsQPii/VzQjXMtdF
 hHVyP/9yPZqKaCNk18brJkle/OYktM0WBMIbOYTYGvUftZIgWX5yEDYZdAxxObBge0ud9+ATpPJ
 IdYTR54B4lfU62P3Op47GqpM1g3Ep0f1xU5BF3OZnU2H2gKuVh/6zfJwYJEOXDf82LdNIotyUIh
 u6zyASRor6qVUBCSp2j/4kPs/tnxAf00xg5jOK7vAtsBkNc80Hiy8AJpHkOXOnzyQZP6H98gujj
 hwRMI8wiemhRF2KF5qQqXFU9/PqTK+Nnr1X4arfNyRStRJ3zknxGm6ePtGZJHzkNUCx2ItqV6az
 Ej1/T0XLW5A/iG9ycig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX91Ucnzbv1EDh
 PxO4n7RpsGcZSYaEQ38GaxE/+eoXsje5yBEUjmXlCndLkRftB6rerHQpt4SZNdOY7HNhGirmYo1
 pIGMdscKlGnbI6m40cQUufighsCuRVs=
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

PiBUaGVuIGRvbid0IGNhbGwgdW5ib3VuZCA6KQ0KPg0KPiBQbGVhc2UgdGVzdCBvbiByZWFsIGhh
cmR3YXJlLCBkZXZtX3JlcXVlc3RfaXJxKCkgaGFzIEJBRCBzaWRlIGFmZmVjdHMgaWYNCj4gdXNl
ZCBpbmNvcnJlY3RseS4NCg0KRmFpciBlbm91Z2guIEkgZG8gbm90IGhhdmUgSVAyMiBoYXJkd2Fy
ZSB0byB0ZXN0IHRoaXMgb24sIGFuZCB0aGUNCnJldmlldyBib3QgYWxzbyBwb2ludGVkIGF0IGFu
IG9yZGVyaW5nIHByb2JsZW0gYmV0d2VlbiB0aGUgaW50ZXJydXB0DQphbmQgdGhlIHBvcnQgdGVh
cmRvd24gd2l0aCBkZXZtX3JlcXVlc3RfaXJxKCkuIFBsZWFzZSBkcm9wIHRoaXMgcGF0Y2guDQoN
Ck91ciBmb3JtYWwgdmVyaWZpY2F0aW9uIHRvb2wgc3BlYzJwYXRjaCBpcyBzdGlsbCBpbiBkZXZl
bG9wbWVudCwgdGhhdOKAmXMgd2h5IHNvbWV0aW1lcyBjYW4gYmUgbWlzdGFrZXMsIEkgYW0gdmVy
eSBzb3JyeSwgSSB3aWxsIHZlcmlmeSBrZXJuZWwgbW9kZWxzIGFuZCBwcm9vZiBpbiBvcmRlciB0
byBzdXBwb3J0IHN1Y2ggY2FzZXMuDQoNClRoYW5rcywNCkFyaW5hDQoNCg0KPiBPbiAyIERlYyAy
MDI2LCBhdCAwMDowNywgR3JlZyBLcm9haC1IYXJ0bWFuIDxncmVna2hAbGludXhmb3VuZGF0aW9u
Lm9yZz4gd3JvdGU6DQo+IA0KPiBOb3RpY2U6IFRoaXMgZW1haWwgb3JpZ2luYXRlZCBmcm9tIG91
dHNpZGUgTUJaVUFJLg0KPiBQbGVhc2UgZXhlcmNpc2UgY2F1dGlvbiBiZWZvcmUgY2xpY2tpbmcg
bGlua3MsIG9wZW5pbmcgYXR0YWNobWVudHMsIG9yIHNoYXJpbmcgc2Vuc2l0aXZlIGluZm9ybWF0
aW9uLg0KPiBPbiBUdWUsIERlYyAwMSwgMjAyNiBhdCAxMToyMDo1MlBNICswNDAwLCBBcmluYSBL
aGFybGFtb3ZhIHZpYSBCNCBSZWxheSB3cm90ZToNCj4gPiBGcm9tOiBBcmluYSBLaGFybGFtb3Zh
IDxhcmluYS5raGFybGFtb3ZhQG1ienVhaS5hYy5hZT4NCj4gPiANCj4gPiBpcDIyemlsb2dfcHJv
YmUoKSByZXF1ZXN0cyB0aGUgaW50ZXJydXB0IHdpdGggcmVxdWVzdF9pcnEoKSwgYW5kDQo+ID4g
bm90aGluZyBmcmVlcyBpdC4gQWZ0ZXIgdGhlIGRyaXZlciBpcyB1bmJvdW5kIHRoZSBoYW5kbGVy
IHN0YXlzDQo+ID4gaW5zdGFsbGVkLCBhbmQgdGhlIG5leHQgcHJvYmUgZmFpbHMgdG8gcmVxdWVz
dCB0aGUgaW50ZXJydXB0IGFuZA0KPiA+IGNhbGxzIHBhbmljKCkuDQo+ID4gDQo+ID4gUmVxdWVz
dCB0aGUgaW50ZXJydXB0IHdpdGggZGV2bV9yZXF1ZXN0X2lycSgpLCBzbyBpdCBpcyBmcmVlZCB3
aGVuIHRoZQ0KPiA+IGRyaXZlciBpcyB1bmJvdW5kLg0KPiANCj4gVGhlbiBkb24ndCBjYWxsIHVu
Ym91bmQgOikNCj4gDQo+ID4gDQo+ID4gRml4ZXM6IDNmYzM2YWU2YWJkMiAoInR0eTogc2VyaWFs
OiBpcDIyemlsb2c6IFVzZSBwbGF0Zm9ybSBkZXZpY2UgZm9yIHByb2JpbmciKQ0KPiA+IENjOiBz
dGFibGVAdmdlci5rZXJuZWwub3JnDQo+ID4gU2lnbmVkLW9mZi1ieTogQXJpbmEgS2hhcmxhbW92
YSA8YXJpbmEua2hhcmxhbW92YUBtYnp1YWkuYWMuYWU+DQo+ID4gLS0tDQo+ID4gVGhlIGludGVy
cnVwdCBpcyBuZXZlciBmcmVlZCwgc28gYmluZGluZyB0aGUgZHJpdmVyIGFnYWluIHBhbmljcy4N
Cj4gPiANCj4gPiBJIGZvdW5kIHRoaXMgd2l0aCBzcGVjMnBhdGNoLiBJdCBoYXMgZm9ybWFsIHNw
ZWNpZmljYXRpb25zIG9mIGtlcm5lbCBBUElzDQo+ID4gc3VjaCBhcyBkZXZyZXMsIHJ1bnRpbWUg
UE0sIGNsb2NrcyBhbmQgbG9ja3MuIEVhY2ggb25lIHNheXMgd2hhdCBhIGNhbGwNCj4gPiBhY3F1
aXJlcyBhbmQgcmVsZWFzZXMgYW5kIHdoYXQgYSBkcml2ZXIgaGFzIHRvIHVuZG8gb24gdGhlIGVy
cm9yIGFuZA0KPiA+IHJlbW92ZSBwYXRocy4gSSBjaGVja2VkIHRoaXMgZHJpdmVyIGFnYWluc3Qg
dGhlbS4gV2l0aCB0aGUgaGVscCBvZiBhbiBBSQ0KPiA+IGNvZGluZyBhc3Npc3RhbnQgKENsYXVk
ZSk7IEkgcmV2aWV3ZWQgdGhlIGFuYWx5c2lzIGFuZCB0aGUgZml4Lg0KPiA+IENvbXBpbGUtdGVz
dGVkIG9ubHksIG5vdCB0ZXN0ZWQgb24gaGFyZHdhcmUuDQo+IA0KPiBQbGVhc2UgdGVzdCBvbiBy
ZWFsIGhhcmR3YXJlLCBkZXZtX3JlcXVlc3RfaXJxKCkgaGFzIEJBRCBzaWRlIGFmZmVjdHMgaWYN
Cj4gdXNlZCBpbmNvcnJlY3RseS4NCj4gDQo+IGdyZWcgay1oDQo+IA0KDQo=
