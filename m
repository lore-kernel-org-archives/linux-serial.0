Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296993;
	b=lGJvFmBHydR+DIPIEvjjqZ8KseUmSzttzAQyWgmQTIF/ShhrbdCtJ8YkGy5ycHfCfAFy
	 IUKHAjp+wgKmXrREerU8Jyn5Zi8fNLrK/AWGHf3rGsYOzYyUh1+NLOdYHQZojVeivKluU
	 17H6vNYDPIxOnZLJEjG5FM8/4anBzWj3w8dsm0YGkzq0gLCu3E2FSkyREFpGepT8igZbS
	 qXDKuF8MCF0ei2KhwGFGIsAcPepO4hgVnHViYGfAdR2ZZdzQPPlQk8Ga6PWYRv859mJaq
	 0zZ9fWixJe2kolpZguTxHNCnEXuOmJ4+VwI/RQ7ae3VB3ShMzBYb7JAx5j1UEYrpURw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296993;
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
	bh=bmCM7MkdD+mhTXDzfjDUl5P7LqE89mGdS9L8QmhWgBs=;
	b=DlSYhR+lDCTLhmm2aJ7GrEUfJP3GQ14W45yJm2cIm2Yem4LBN90zGA0C8+rUUrQBdTHH
	 cRuSbC+H8E4mHOjWN1sJXpRCLEDOK4rH/3shFBVd8nf9zy/5fgaHl+LqBytPvMO48JwLC
	 34XOe2IaMaeMUatR9OVdYTmfP0sQ5m7hpdBRg+3YFQDHgrUGtlc+WU3HmaqKQ7DpG6HB0
	 aRdz+Gac4uHfsIzSHqJj6IVWqIgCqHc2mOtajBJqNz6VEPzRHO6m1YqPhPNpM4winGl1t
	 HcGwv6vBrswsgaRz11PGB6Vb6FXM692tMSWYhQBvLiFRbTZfh60TpTDSHcB9t0oCXzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=Ud7EXU5G;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=tOSFaoSp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com [66.159.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA681606A322;
	Thu,  3 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA681606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=Ud7EXU5G;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=tOSFaoSp
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
	by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Ab4qw268620;
	Thu, 3 Dec 2026 15:22:57 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=bmCM7MkdD+mhTXDzfjDUl5P7LqE89mGdS9L8QmhWgBs=; b=Ud7EXU5
	GuFuKwAjmdtfBA00H/dqPq3s87IDYnrOn7YTrDeMQseJkyZJojg22UZRU9RKt+Jx
	ITbwtzKizBFShnp5SJc2GsZGDr8Fv91h5lGj029TaP1GEqhbNFEX/oo6Tz1JUYW/
	Up20WkXNpKQZURl02P2gbxSrwiLlpvz6Pcm/LNt8U5ouJUIIAaE489zstsqkpNsm
	9D3iQwa3incwSZkynDINJoS/OpMTQyfmDStFl952HOSfvD8LAuvBJk/eIrSqb1ev
	qBxdtv7ds0fnQyOdaPox8Uz0cAYs0O5p1D2UpkwkR26uQ2B/MgjExRCVtl6b0Qpr
	2ciJO/yWiWoURRw==
Received: from dxzp273cu001.outbound.protection.outlook.com (mail-uaenorthazon11021103.outbound.protection.outlook.com [40.107.54.103])
	by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4ja832h0d2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:22:57 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AwjipPydXtX/eSkxMgJV0oHFCp9AZVI0v4JJdNBrtUY/h5bIDeLYV0m5lID8fanDhbcxZ/wbd7yk0dkZ7KBSA7qDt87/5tS5D2m+cBJF6iB3mT6cIdA+Q/t3S+QwIRBIs6zk4Tn2le0iuBLUMJcC98OLDsICmzlnGN3yG6BfH3Qwrj4PEbWPzbSIitqsRnPeC1MPT1dG2A3jTnqvCP0P4Y/19+IK+8Kx1K5xq9kjCKSTjydmX/QsZLnfBpVKvL4E4zpNuMjPY6PkJmf4POhACoUYvpCvmGyLRpfQK+DF+3peS5AtXcS2ZVzWhslZ9LaG/rhMOeC05CJF111h3pFABw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bmCM7MkdD+mhTXDzfjDUl5P7LqE89mGdS9L8QmhWgBs=;
 b=Bfb2anTohTdbyRFcraRWgdiwB7aE4urR4iufdCLNMffx7NhAy8dzjsJvPP3LLUoL7tuZhZ7n9dytvbJpxfJK9f30Iu7ccT5nOXRs6+JJ5SmPvOu8Ev/G//PV2dFxuyVDSUDLurRR75yzA4gOnOmTylViBS8R3nGQ7xeS7A75HWtaMbumtTSFV55WO4eMGUI9ZtO0cHyWxZ/yGwwt/PfO51A9iiiDbwWxjhV3/aCO+M3w3WwGYlhbR/g7HPGaan4CZ6Nt8INkigVV7nmQ6Jb1WKq93SiFd9K6Y9n0u84XFcRE8x4j0Rs4GXzawWJq3l8F+bWYmT/VLHcOVKcvy6md9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bmCM7MkdD+mhTXDzfjDUl5P7LqE89mGdS9L8QmhWgBs=;
 b=tOSFaoSpNeXewo5eBeW3d3KiE3eoRFrFey/y+CmfEGQQrWARhLufelnMSWxIOROlqCUpZlS5yNXhoxBfEkxtFyznQBx5APmSfBLQ1ce4M6glfitRNCn/WC/wv4nAoYwvNkBTyQ5DKrf7jkAfhm50lqKhusXEtvFHbpAUmFadx0A=
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM (2603:1086:300:55::12)
 by DX1P273MB0233.AREP273.PROD.OUTLOOK.COM (2603:1086:300:10::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:22:53 +0000
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3]) by DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:22:53 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: John Crispin <john@phrozen.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Jiri Slaby
	<jirislaby@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH 1/2] serial: lantiq: release the memory region in
 release_port
Thread-Topic: [PATCH 1/2] serial: lantiq: release the memory region in
 release_port
Thread-Index: AQHdgckQWEoi+vHnWUizyYL+4IKRerdImg8AgAKTloA=
Date: Thu, 3 Dec 2026 11:22:53 +0000
Message-ID: <FA4FBA46-3F3C-4A22-9B55-7BD692B2FEBF@mbzuai.ac.ae>
References: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
 <20261201-s2p-lpr-tty-v1-1-599ae5139f12@mbzuai.ac.ae>
 <a871cbc7-8e38-40de-8b8f-b50c2ec82701@phrozen.org>
In-Reply-To: <a871cbc7-8e38-40de-8b8f-b50c2ec82701@phrozen.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX1P273MB1081:EE_|DX1P273MB0233:EE_
x-ms-office365-filtering-correlation-id: 24f5620a-1304-4467-707c-08df512fc60f
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|786006|10070799003|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|261009221227099003|18002099003|22082099003|38070700021|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003;
x-microsoft-antispam-message-info:
 u5PToXGGR4SrYh1yGLLwyJD3vk/T/bPBqfoC9pn9yd6JRey2NY7VPzZvZqti1WiHQjCFA0iZvitWowXgR+sZKWammhQLMwlHEITMErkrZoOIqLpxGi761PqfB3zI2Q+yXhoeJkA3JpSJCRoviwCTdjY+l56hSrw8GzMpHgJk864562AVh07F69n5D4ggDby7aNb44BB3R6d16dDFEBt2QihVgt8W2BlnvzPMEuAHn9d1uFFO4qxMPeKpdeC4QLA3KgpAojaKDj1Fyr9pUeWqLdYk7lnUBcxu0S6qCw45wiPkV6I3o42fsn9FHJ8GePucPlo6k7ituOdIsQJmHa8G10PAcZPHYhzPF9YOt1hIHidad0PtHlh15XT24tlS5MPSLQn2hhfSeH3MlM3YUHeVROVQlcnTx4hlCcb7zS8iyOKV4CvYATuuaGVGbL+GA4bXdqfmewZFrI+GeRS17ZvCZImN1RWuJ4sQubiVvug6Zv6kYeZrQSEyr/QXieT+5QmqtanSaQ+1HocY7MYy1/Fw9hTogSKvnT5gul3/J7dhNHX8cZ1qtvpBTpwsMt1x7a7V1I3/F/o0lH4kPYBrC9/KJGJOqvgXFQ4Ul+ICtHxa/QCr0W1Tr1LGcMkruVCZhpmNPmdqQUHvWLj+QHxCTk5DgmPyltw3gdHifPxicUyFiZfLuVLY4sqsZAup03ksHpIBYYyXxSmM/VLZNQ/gobWeHubQBTMoDKs6tD/cGiNCqpI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX1P273MB1081.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(786006)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(38070700021)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?RjUp7DGYpBa1qN+IPniluBe3trqJwfbM3roOJxbW1/G+yYWa1opuMhaMjsjZ?=
 =?us-ascii?Q?D7k77NHMzdtOthMRz3jXBnmFnFPcWLZhTnOXFD15AfMo6CanG3R3RH7kqjr8?=
 =?us-ascii?Q?8Tq6vP4+56xFUczMLj1VTRqx25anTBh8+3S5xc0hBA1QDyqHSPb29BK83T5f?=
 =?us-ascii?Q?6o2nwk89iontV1AvEn5T8kyAVmWava32XDPDbxhfFAJTBZJLISXTWnaznm/G?=
 =?us-ascii?Q?/L83V5cCpjdXy0qjGSzY86NcohCa4ydijAYcSRoZDVn+Q17KIaIrHINxaMnL?=
 =?us-ascii?Q?E9Ou4Z84w5sjw8AZtDdtM5wOgLr3Y7ttRBADUxpQhD0P2eOQIp9GMdU1aCes?=
 =?us-ascii?Q?6G3vDZg89Nobyr3cWavVgm7rrSnjXS0dIAsVGq6AxYaBy3zRxCIu/CIL7USJ?=
 =?us-ascii?Q?rLCsHqmdYxOeQQKxbu1lLcEI44+9gpLB7GQKuqJH1MwelMBm2y5VwzbXlH9R?=
 =?us-ascii?Q?Y4GLP4TMscgosfX8laTPOtz8HLPI8PYyfSABm76q76mNH1feC2qxs9djzBZv?=
 =?us-ascii?Q?C8VVdJs/IiRgAbgJMpKu/VEDIakDIrlBEAhU0OFHvX5wG4LhZaPtuZ+8fYou?=
 =?us-ascii?Q?fNj8ZfomafpPy914YHa5k03EgUkTwWseDbeGs8ju776HwHpkiXctmN5T1PEh?=
 =?us-ascii?Q?pelGJuLGpWnd1mgrhkcqITheDShnFip1VPP8CtE4AlKNbVn8dzWoe3i6FmJl?=
 =?us-ascii?Q?jZKt+MiLot6pP0fc2sYQDazrlTqoGODlD7aUHTmNmNvx+eCgSuBFyn8ivc6W?=
 =?us-ascii?Q?GwzzLhC6vfzTbJWUPjhWGqJOPE++ryOJXF+l+hxBnZTjV2qpjA8b2BWmPYtT?=
 =?us-ascii?Q?5Jwq8rkMdNJLtuOarsmkbrfCG+a3YFdRO2eKv58EmhANkTvgZzmXqSBCuBpU?=
 =?us-ascii?Q?93xs25qOK4eKxUHadupfCwzfsvr/BD40oVK0/ILcS7GzUHi9p4aH5Lj9Ehdz?=
 =?us-ascii?Q?Hv0s2Vng6mz5DwwHdSK4wzxirdTcGtGssTp7K5wrRC1b+Dxs9F+QVLzPdMxc?=
 =?us-ascii?Q?HUYGPY80wOIvr4G7YbV+VOXpg168VuipnZ4Kn2Jkoe6I+VjqxHXtj9ubs4gc?=
 =?us-ascii?Q?pHKEqxwzNZ9hY53/WIFRnwCfXnCnzpuUQSQHynTSav9+I/QJYHs/iz+UYF9Y?=
 =?us-ascii?Q?vWb8LbqL+yTNSKSbQl4f0hiVI6XJlrc/JemdAjVjGw4sTNzQ9u2x4Mp1zoZ4?=
 =?us-ascii?Q?4x7UPnNPk5fKaIMhAOki0mtbiaERYqp/hITTCGaJ3pN3ys/4xRKs5s+ol0ip?=
 =?us-ascii?Q?wSnFrnCvuBZxfwO3cSQPs6cUFMXynmXHqBS27GHy4zUtsCRM4wy6n6D3a/df?=
 =?us-ascii?Q?CPMJS5AOzRTVDe9+H4CPEZ4PgtklGUKTgW7N6btkJqyDamTJq1CgExBOsXZF?=
 =?us-ascii?Q?x7V0gN8YnaqadXfk+zr/uwK9PcIQdIu6ni72xDrm+/JAT0WF41FHNorB1t63?=
 =?us-ascii?Q?BKnR8XiNy38NwjDJXXcjWdvdYAxX9HBe2UylGQKtCSj384FXQ/FfHCqyBaX2?=
 =?us-ascii?Q?c+Ndfb4odFSFUugDtWGTfpI1yPsYH0ET7RDzUHDHOKfzKjFyq3w68Cc28/v3?=
 =?us-ascii?Q?MgyzcnhdWDgZpqwS7buEqmHrfux1YMpemJh1wWtYk3KF0S8eyd6RS8nTT3JQ?=
 =?us-ascii?Q?yB8KABi+Dr1s9cKWq1Uii6utH0xQ/xAX1u46B3sgv2/yRI2sCGKfFODn4p9i?=
 =?us-ascii?Q?2AbguO+d9XyrAlmUq9RmcTxPf4Z61BVvGkM1KlT0tY1MX30OTdf0rsEs//KM?=
 =?us-ascii?Q?jbK87g6H51N6g1JWBavv913mQH+VhBCVJN9EXj9FMeEvyMEx2KvB944pA0IT?=
x-ms-exchange-antispam-messagedata-1: EWO0PA/Nd6ApHXfQNwkNr+k4QAIRpB2GyaE=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <AA77802613A66A4FB4C9402F3316B033@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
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
	CWZQql/AEhAbnceAbeIqdTod3GhI6U2MBsG9uO0i4/HGPuqgzvQqcehL5fV+Qesi213/40QCpVu+wYVD9JXKMoFMtG8++aNqDZUardT0toC3u3k0me6UKXL1XTMD1td+rlJoYleW/doIePuqW3RWrSy2YUfp0qWzJ8jIHlKBJVaJ1f8VWdlivvlDsVsfCTZvVqZZCvA6J7pC4n5i06e72LVWCpsLEkYhFvmYuYCEmCBKvHmTYufxbNkn16+iluTpd1tyBRmY+xfEnTtBcwhRO1Ia6pe7ievOooH/XNNP7/bXC1FX2bLez6osKGZtpqYMTZ4N3Sk9CmDgec5NWqfJmw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	3wpsvxH7H8RbuBjyqR5/+KKXt3cBtV2GQqKn1a0T0me3fbL/rt4M/pyNd3KxxECvo8GlUV12FiaewBECKpsEDcHFW+b11elca/QH7hP9AgDxVg5xeEuKpE/985vnzhK9NbuhkMH99OCGykKEZvAsMXRH4C/FRMhBTAoKF8JEfzGKiYRYYSI1E3xzM25r5MwC53zahqncdrnlKSiK48nVLvJrlC2ktddRXIi9NZ1h3Fn/xZ7XE+uLj6GqNBXKLr3ErABwvS2dBofFJKYsXnWXB6GvoE1BBjHlKbxRufi55aV9NuIN8RhloBNevvo6FxUZ26UKoKyHoBdEHCysPNOT77qGvWzPHP7DH3ngESnRRvWaxMCBW2CM8FGFOcVHBEpn0mIn1HIn2/XizVtHL6YGSITL4AqCjADS2ZVXZvegrjLNLJmRWHRd0HVm73azN8JKAOts/fBcqvYoZh+CElnX9vFj4JB+q8CNpJcfsbhI/b9EYem6v5E+WadpA+bbqnTWnT6EnJ7mgHxfELKCNZWChs1lxzHKW5H/IUmT+QVbnroQULnxt5q8EKkWOmOIfea6wE22trsClxPaV23SUBFjePe0HUKlds4FGZzX2wYmmtONfRk5muIn7CUlIlQYWfk5
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 24f5620a-1304-4467-707c-08df512fc60f
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:22:53.7581
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d5DxmNCn1MbdkxFZQtOZimONfQ1241U3wFFeyrWkL3r5y27wd6jKVSulXPd/BFDOqCzjmKLTRf3vvzGMqP3oeaOOk0cwendJMTj+CHSvzJE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX1P273MB0233
X-Authority-Analysis: v=2.4 cv=VOxIDNPX c=1 sm=1 tr=0 ts=6b115111 cx=c_pps
 a=pWlWlDPRcGmg8nMmq/Iptg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=Vxy2kpnnAAAA:8 a=VwQbUJbxAAAA:8 a=-5KZqZDbn7UwC75gTUcA:9 a=CjuIK1q_8ugA:10
 a=mQL3ssppXrSh16SuiSjD:22
X-Proofpoint-GUID: a1qDCI-6NE7ak4yUMIzxfzrthuosOWnR
X-Proofpoint-ORIG-GUID: a1qDCI-6NE7ak4yUMIzxfzrthuosOWnR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX5V7fFcflGNfW
 43iI29nR1ewXlhPk0KO1J+/K4avfVzm9M/BtYvkWg7EaITSpZRRL4wiurou5fDiC3xZJdoIGWjb
 jqXsgtZey6FcuZO1wLEISzeoPB7UI4haXJaKLnDcp38WVbv/I5SnxmlDFO/UamkpUGluT9RW1Nq
 sv1Xft3kG/mtCcdJN6J+h+6bz57j3idZzeiFCbYGm/mJT7Uii9KvvpvGEUNYBbfe/YOrIIC8Pdj
 W2jYfkYNAaHXWeGBxWS3BMCG1U/BlzS2d2pxXxsETelbqGjeNeHZjo6pR8kVst54jpmlvNOAZ16
 6+BuqqqeG/sy6QIThzBYBcgaWDUNP3jxHEUrxtMQSZl1zWB/ixH02vr3wBuOEWYnojrzeYz7O3r
 XiILjV7xxVssx+zLrgysVtXmSeWw1WqkWVv1DUxCbhwhcixExD9xEdsTu6H4BSo1SyyFAhMBDGm
 42+Ev7zkXNYogu1OfoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfXxsJrTWwg3GxN
 DMpvhbgsWNUNxzdq9Q6pCcz73ARP/BQuwuWrNFIshrHPZSJErH2H+jJY2dS6mqvhDV/APC1dUJl
 uz035/rhPE9wjpEORXqGAH0XZEuYOwA=
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

Hi John,

> The imbalance is there, but it only shows with TIOCSERCONFIG, which
> nobody runs on a SoC UART.
> I do not think this is stable material, please drop the Cc: stable.

Agreed, I will drop the Cc: stable if a v2 is needed, or the tag can be
dropped when applying.

On how it was found: it came from a static check, which is disclosed
under the cut, and I read the release_port and request_port paths to
confirm it before sending. You are right that the trigger is a root
ioctl that is not used on this hardware, so the patch is a cleanup of
an imbalance rather than a fix for something users hit.

Thanks,
Arina


> On 2 Dec 2026, at 00:01, John Crispin <john@phrozen.org> wrote:
>=20
> This Message Is From an Untrusted Sender
> You have not previously corresponded with this sender.
> On 01.12.26 20:20, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >=20
> > lqasc_request_port() requests the memory region with
> > devm_request_mem_region(), but lqasc_release_port() only unmaps the
> > registers. After TIOCSERCONFIG, which calls release_port and then
> > config_port, the region is still busy and lqasc_request_port() fails.
> > lqasc_config_port() ignores the error, and lqasc_startup() then
> > accesses the registers through a NULL membase.
> >=20
> > Release the region in lqasc_release_port().
> >=20
> > Fixes: 2f0fc4159a6a ("SERIAL: Lantiq: Add driver for MIPS Lantiq SOCs."=
)
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > ---
> > drivers/tty/serial/lantiq.c | 6 ++++++
> > 1 file changed, 6 insertions(+)
> >=20
> > diff --git a/drivers/tty/serial/lantiq.c b/drivers/tty/serial/lantiq.c
> > index fc75476c0935..37f74ecae937 100644
> > --- a/drivers/tty/serial/lantiq.c
> > +++ b/drivers/tty/serial/lantiq.c
> > @@ -498,11 +498,17 @@ static void
> > lqasc_release_port(struct uart_port *port)
> > {
> > struct platform_device *pdev =3D to_platform_device(port->dev);
> > + struct resource *res;
> >=20
> > if (port->flags & UPF_IOREMAP) {
> > devm_iounmap(&pdev->dev, port->membase);
> > port->membase =3D NULL;
> > }
> > +
> > + res =3D platform_get_resource(pdev, IORESOURCE_MEM, 0);
> > + if (res)
> > + devm_release_mem_region(&pdev->dev, res->start,
> > + resource_size(res));
> > }
> >=20
> > static int
> >=20
>=20
> The imbalance is there, but it only shows with TIOCSERCONFIG, which nobod=
y runs on a SoC UART.
>=20
> I do not think this is stable material, please drop the Cc: stable.
>=20
> this feels like some rogue / fire and forget LLM report material
>=20
>=20
>=20
>=20

