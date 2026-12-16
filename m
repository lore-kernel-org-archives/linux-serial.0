Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.118
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405398;
	b=0POBWxgkBmLeqLYTBL8KAxioNnOq3/dKxZJTxT03GEqrd8uy2RHrUHkZGkLky/MN8Qpz
	 WlA3KOotUv+LL71Z7bq0q+ND7ChK29Vvs8Vw5xe4pJHCs92PbKqsJV4C4eVMoFqs90RQN
	 0bCyr5VZJyanbYSEC5nEHsnL6EREzu5xKuZ2pbsiAeusOq9g2BNmt/pE90oLRFsR6i5Dq
	 N30cbFaK5uKv3u9AjDG7NaGANRDtoMWS8Kn2WQ3XdDPw+M86fA6onOoVqx8oznNW0KlkC
	 HycntGZr6v3VsOzTKkCaq0Kn6BBBq/d+Q9OHgSDfkiGhEHiACh4IiUvr4YFiXyqoOCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405398;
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
	bh=rPcA+Jwa0F7hPuGCwjHexHrqMPh/a4J61YIScITd/Uw=;
	b=H3Zqd+l6dC1sp8iiAc84DWdHwNUZsIAl4eHVF2Rd9WYjkN1vdl7rx3VkKY8Icf7/9Ojo
	 nK3TmFUINwa11Ngrj7XtBiTVxnl1BSCSnGi2b5A6PxzK1gF3Cd7iKf9MJrDTulvTmV6B3
	 cxw8rffU+TSBMBkJTqkFRyCy8L3y5LUgrqCaqP3eeR4vFxThr/p5lteEbNdFyWFBpLZS3
	 PyPHwpv171JIu3A2tEO4NgYRbsTAUQ1wZw2/seAKqQTOhm4LTLSCB470Pt8G/er3R56mi
	 ktZvZGJ30ESDDxof3U+rR/i5kY+PFN2h2ZZd80nQOtDDN6kEUl4wwQbk3D/tnuLc5pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=hH+QsPQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.118
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023118.outbound.protection.outlook.com [40.107.162.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC5A606A33A;
	Wed, 16 Dec 2026 07:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC5A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=hH+QsPQk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tndZzGYru7PnIl+KHhk/AmclyG/4RXgC9dCq8qsCmr88n7CYQClf7TW3ScNVCFSoepEkgV9YHVvxvAI+3SjV0+a0XeU6aGGogsUfGpqTBwNwV6k3OKKjqT1+6tCT8NxnEP1sERVLV3DOf3F9ZnVqK98yPe1n30PvWVdxBj1eKhhNNLqOh3hAc6uLGXJYyc0RGps8dVzDs8JoCB9Gg0Jtq3mGOYIqCv4cD9HNSTE3/mW6BJoWBEbYvyGFMItaNt7W03viQ11GQqtiZCWgt1SLjSPkO5wrcZ11IaMRGClVeKqcU0kC+usBwyIyuxNNVQ+wGT5FLNoZ+OSOz6/mMzXTGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rPcA+Jwa0F7hPuGCwjHexHrqMPh/a4J61YIScITd/Uw=;
 b=mwF3p4i1kT+s4uiAFmIaznLhoZ2qX0bLY3Z3cCYKgVkzYIbREcy3qmXKBX0OOX1fWTPs2vO3dGb4oN2Kj4Qh0r6ACbchMLhhFXE7+U59r7Pf2j4jvoiCtbuidKZdd4La59+mvH+d7mES2ljpvwduq9/b+32JUSMMsLOXDRFFbR4wx2+Xebe/OnO0BVH74I87eDd3NO5hmJq54mMUEyfl26CvcU8z8oTCMMbdv9EYZ/tDziXN38abVX2IevTJy1kGkKQkGNc6oBbYaYofWcZy17/uIbjgsnNC31JddhDs7cYPyd6Cv0N/eN4cJ7+b2ZkpI9x2HuyR783j2vpylF6ZWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rPcA+Jwa0F7hPuGCwjHexHrqMPh/a4J61YIScITd/Uw=;
 b=hH+QsPQk9MFkKd7EQSCZ5RKHmeRYYjy5M+CGVUFaGNTAnzDshtr9/YPRXljIJDdUM1p6M6eDKRk4UmlFWuOOGuhJkcOqasx94eBedA980j3g45P2XWxvPraouis9myVT9hWlHyy8w263lmEASZBN7gPQ25WTp5aFZtj8lxCTTp0v+Hp9ayGzI8v9fSltTItip3SYryG5tJgiD/QRB3iX4k4XbMO/IFYnnPzX4ywDhUYeJ/4oPRuvsNEXFro1Um2L+9CiHRmmaSxDmY79Q2fJ7TvAxI+E1vfen6KEgM/bijtYRuXREpfdCitySiD3YI6Jchit7YG73at/55dap7Ph1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AM8PR06MB6963.eurprd06.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 07:16:32 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 07:16:32 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Wed, 16 Dec 2026 07:16:23 +0000
Subject: [PATCH v3 4/5] serial: max310x: release RTS when a flush leaves
 nothing to send
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-max310x-tx-fixes-v3-4-a4fd07b5a38c@vaisala.com>
References: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
In-Reply-To: <20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405389; l=2468;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=7JBK4gkLZc5/7yPodWW7InycKNq6ht4pSL456Vd8MVU=;
 b=cMQfDMniscaCDwcO+Y7lg+6i3LEBSu8AHFEd7AlujDQ0+5qhtTPs5ujDVHNAQjoLZhJfDMo5Z
 Axv7Cz+H051Cvg/VoPTibKmOM7GRyWVPpTUMQ2/sQGm4ShPaNuulh0L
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AM8PR06MB6963:EE_
X-MS-PublicTrafficType: Email
client-request-id: dc412f23-5662-4b29-8ea8-878f017a8a42
request-id: 56200c36-a7a1-46de-ff2a-08df5b4482d6
X-MS-Office365-Filtering-Correlation-Id: 56200c36-a7a1-46de-ff2a-08df5b4482d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|11063799006|56012099006|5023799004|261009223027099003|22082099003|18002099003|261102123227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	LUt3Iiw18YYJ5KCzRqqdHIhyZsZKLP+7iktHfHNgUrnadyFVWh4t/dfa/txidpIryCIsbF9VTUhIpDTAN43/2lSHd2yhbDcM5HqEzfHMWcHL2xRx/QsbbDGnVluJAHfS98e4N/5uXbxkoQg7vRIdU0usO9i1fqdHbHRCwCM5/SR6NB8Vksh5uG8P9XF2x3742+0rDW2YKBMjacgpAw7dkhSIVJCzhOh0QNA6tNNb+ny5YpiGpNVlMAEmEyuU+9+F/cE9sPIuqrHLZ3UXdw2U1noIYV2xEz2bAvI8xeyHOnvd6YU8/Bf88DRa+RUvrCpwR2SMioiy6/doPSD8yP1QRk4M5UHDFI6oIM+KnFvVLmza2xZHKySe/lNLnY1o6koJjch2uYstTie+h5FTWZNA75jRchfMkpnQOuP4tIkqqus9OsYSZckXBnHLstIJdhC3U9aTgB/3HyUSjn3xsutZ8aqKp+s1G4Xkm5xqaDnreDvmURR+dOO9q3sDTsg8Jd+gUkafzgcXp64vhr1AWyKK2wq5HdTs3GrKp1o+XnM4AjWo5e/C2LEJKA5KRvhB6CC+9F2OCeX5j5iRiiift5Ysyd3r6IyAIOQ+1gKLtwkOliKscRF8Fxk08GjtJmKy+owQnTHIbAOG0L1H6wOSxFnY/Ej9uzfeXeiP7L8i31kljw4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(11063799006)(56012099006)(5023799004)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Ly9Oa3ovYS9sczhPRWlhN25UV21sZHA5OE9BdlAyVlhMbHVTd3JJZTlkYkJH?=
 =?utf-8?B?RURjZGs0NTY2VmdUN3FEbjI3VGpBck1MQW1sUzlNejg4a0RLeTFqOGF6QWtM?=
 =?utf-8?B?bWFjZUw1K1hxRFJGV29Qb3JwT2V0UWNaQXg3WWxRSEVmMzdDek83NHVjMW94?=
 =?utf-8?B?WC9CM1d2WURmUDhjSjlabGRDVXpmU2ZwajV5TU1aRmdYekFySDdVRk1hSnZv?=
 =?utf-8?B?UFpOcjRMVFdHSFlkbVZLZ3dRTnNSYk1aT0dQUEJUNUJTTy8wT0VqMDN1RTNF?=
 =?utf-8?B?QWlTY1FyWm5xTlhqZVRLTTY0WitnSGZwYUFQVXdNN1U5dEJMcWlJZlA4dDl0?=
 =?utf-8?B?RGFVSC9WenFlaVhPMStKeHVVYmJiRHZCZEovZjhwMkRKR2JRTlRHNEk3NkV0?=
 =?utf-8?B?MlNFV1JLekg0VmZ6WUtuMXo5aUtMU0dlWVE5cVovRnRVcXduUDdVei9md1ZR?=
 =?utf-8?B?NXdmZWJCTytaUHU0OUYvYm1wZXdVRXlnRDJXeXRBL2cwa3NEdnVRRDVzYVFM?=
 =?utf-8?B?RDFHT2dVK2VvYzA4N00zd1JtU0o5Q2c5ZjFKbkJIRVZzTzdnYlFwRE83U0RG?=
 =?utf-8?B?bDNJdDFCRVFETDE5RVYxSmNxdjZlNXhOYVF5Rk9WV3d5Nlc0SisxTGFqMGlx?=
 =?utf-8?B?YjAxenZWYUtnTktpUGo1WlBVM2xFd2p1VGgzRjFRQSs5dmQ5VU0zR2lxY1NF?=
 =?utf-8?B?ZTUzdkMraVNrQmJ4YjIra1NSZVo0bytzODF4bDNyTks2Z1JxN2NIZW10eUh3?=
 =?utf-8?B?Y2lFMUhLYjB3aXRkcmRRQ1lvb0FBbEJEVGkwM29yWlJ6VEx0b01XWHBtWUNU?=
 =?utf-8?B?TTJmMGlwZGJSR0lyNFVsMm5ZSDhBN21lTHZJNGtZRUhLRGtWd3BqRktCb3Vx?=
 =?utf-8?B?bm9JU2w5dFlHZzVIdDgzTUZ6eHFmS05oaWlMd2pHbnFReWdTU3BicHN2ZnZp?=
 =?utf-8?B?UEl4UXdCclU4QUFQU2JCOGYvTjNqQTVKdklkc2NJUmU3MU1OR2ZSdXN6M0FE?=
 =?utf-8?B?NEdlVUdRZXJZM1l5Z1kwM3gydkczL2dQam9CWDk5QXNLaysyZjVDaGVYLzZH?=
 =?utf-8?B?eFQ4c2VrMTBUUkw4cisrQURFVnYxdDNRRXJzM1NyZ09ETERTZy9IalJHb1c1?=
 =?utf-8?B?WFRLQzgwUm92OWZNN29vUnQ0TFJXMytpdGtSRDhaWi9PRDZmdGpwUzVUanRC?=
 =?utf-8?B?TkVtOVFOUzFjK1RJUHNDYVdaeldLUGt1UDBJSnIxMGI1WWZuWVZDSnZTdWtj?=
 =?utf-8?B?amYwQmlEZyt6NGZPL2EybXNqcnlXYzY1THYzOWZmRnZJNHlFNm1LN0kra0Zi?=
 =?utf-8?B?Mk82UzVVR29ETjFzb1kwSVdiejg2TlhQbnhGa1ZGaisveVdrZXlBb3FaQkw3?=
 =?utf-8?B?b1VFaWY0c2ZrNUJJU0RvRUtHN05mZXR6T1VldFJOelFxQUtmMm9JMENQT1Ux?=
 =?utf-8?B?WGZiOENUTktrOHdCM3U2WFpsMS9mMVBFTmRnVjhqeklKa2dOb2tjNU1jWUNO?=
 =?utf-8?B?cXVNY0xpRFJRRkFyc2g0b2lsSXVXRmd0VUpGMUE2TlZmK2U1T2hTdldjOWRU?=
 =?utf-8?B?U0FoMUVwVHZsWGFFcnAzR2hubTJnNittMk9UckVzRmloSnh0QnhiQVREREQ2?=
 =?utf-8?B?ZTgwNThtYjlLL05heVlnbkFkRVkyWkRTL1k0N1dQNmlHZkZnYzI5dmlQT0I0?=
 =?utf-8?B?aElhOEl1Yi9KblpBYmV3RGpJUVIzNmhpeGN3MVUzaUQzcVh4RHB3bHZsdGkv?=
 =?utf-8?B?TDZaWXJNZm5ralF6Zlh0TDFBd2lxV1pSRmRHaElZZ3AzNHYrRmxIQ2luZHNP?=
 =?utf-8?B?NUtZdUZya1ZiMFVnNEZzSHk1bStVUGZscU5pTkRWL1BXeGhjYnU2dFpMRVZs?=
 =?utf-8?B?dldjd3pHb21Xb1JZV1VQVlk5eW9WbkVGNGhxd1RsRUh3cko4cW9tOU9KWmZY?=
 =?utf-8?B?MHlzRHNJMUdZcVZEMHBXVVRMR1RzYnlISU1wTmpab2M4Vlc3TzBpQ3Fsa290?=
 =?utf-8?B?MEdPR3Niai9vRkViK1JJWUYxTVhqcWpjYW96eUhCeXhZQWt3VDc2QTVRNWR3?=
 =?utf-8?B?a3lBeEF0VXFmb2ZObG9OTkEvZEFROURFdVJMR0dFamEzZHpDVndxNmVqTHk5?=
 =?utf-8?B?YXdoVFZUME9keU1YWE1KZlZhQjlzRGZUdHFXcFI3T0NoNmgzRG00V0VQM1ND?=
 =?utf-8?B?L29yZEJxMGlIQjFhbHlaYUtsaVdteEtFK0NraFVna2c3QlBjMjFPVE5EaUFW?=
 =?utf-8?B?OUczYkJFMmo0T1FSUHcyT0FBKzJEU0psR2JsVmpEVy9QU0NpRnFLczRnWlVm?=
 =?utf-8?B?Z2tvMWlEUklaTXJqbTNSbzRGWkp6QXFqV202aitlQ2Z0SWt3dHJCenp1LzhY?=
 =?utf-8?Q?aRNwPyc4SjS+2l9w=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56200c36-a7a1-46de-ff2a-08df5b4482d6
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:16:32.1352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 54/J+s0q6Ea+85PbMNbob3wK8AkSrbDlV2LUqfDcCkZhXO+nFnf+mzItfhljpEWnQwknLzRXmx/NPEVav/fCH1OnaURQYK3WMA/EqER+fh4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR06MB6963

In RS-485 mode with software-timed RTS, max310x_handle_tx() ends the
envelope when it finds the transmit fifo empty, and otherwise writes
the queued bytes to the chip. If uart_flush_buffer() empties the fifo
between that check and the write, nothing goes to the chip, so no
TX-empty interrupt follows. The envelope stays in MAX310X_TX_SEND
with RTS asserted until the next write or until the port is closed,
and the transceiver keeps driving the line for that time.

A tcflush(TCOFLUSH) timed to the end of the before-send delay left
the port in the send state in 68 of 975 flushes, and in none of more
than 9000 with the change.

Call max310x_delayed_stop_tx() when the function has written nothing.
It returns if data is still queued or the chip FIFO still drains, and
arms the after-send hold otherwise.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261116-max310x-tx-fixes-v1-0-61c01f180911%40vaisala.com
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index 41fe3c5211273a50f51f67dfb7d171328a27a391..d62ec3c3b4d116e78cf08157f4df646e5670c386 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -925,6 +925,7 @@ static void max310x_handle_tx(struct uart_port *port)
 {
 	struct max310x_one *one = to_max310x_port(port);
 	struct tty_port *tport = &port->state->port;
+	bool pushed = false;
 
 	/*
 	 * Outside the send phase of a software envelope RTS is down, still
@@ -979,6 +980,7 @@ static void max310x_handle_tx(struct uart_port *port)
 			break;
 
 		max310x_batch_write(port, one->tx_buf, to_send);
+		pushed = true;
 
 		/*
 		 * uart_flush_buffer() reset the fifo during the transfer:
@@ -992,6 +994,14 @@ static void max310x_handle_tx(struct uart_port *port)
 		uart_port_unlock_irqrestore(port, flags);
 	}
 
+	/*
+	 * Nothing went to the chip. If a flush has emptied the fifo since
+	 * it was checked before the loop, no TX-empty interrupt follows to
+	 * end the envelope.
+	 */
+	if (!pushed)
+		max310x_delayed_stop_tx(port);
+
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(port);
 }

-- 
2.47.3

