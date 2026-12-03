Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796333683;
	b=nq71cSJCaaVS4vbVoriCsC3wkkPzOKvCF/jA3SV1mM4o7w4FkkCkCliCC0dbN/uvcVl+
	 Yn65/PRipy0UuuPyhG9kNNHGYVoKt0c1eTF9hWOFZx1fLxu5GGQRokoAB0jxBCMg438Ps
	 8ldMivpmKHO/xxphn8+CBw8DwdYEQUf19cW9At/Y3woKCEhLUeF03i/CAVM1K7EDJjh0N
	 WnP1CIv6x+ThYXgKFbvmwDg8XbAfAMmXwxndNzZzNM7zNMaUbAC17GxTMEIZP90ZmbPjc
	 CEpz7kOP8JJYDDN2fDJDYTkQC8RFjeZFeZO6+/bisUdEuZbCiEvxVtMPctNPJifK4Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=joeeKqeEq7EdgsEDk89ERJz/4fQUSTIKUA5ro46ykfs=;
	b=OHESAShKIzftekbVxakfVfdPkG5uh7F3KwGz9E9LZVs4j1BFgTxzey4/vn0uQ+lJA9JD
	 mVhsZp9bH38UEnmoECbjc9T3xclER8x3iurpRvOp7RNIU5QI6IEUwXrbSP7d6hvGVrG8m
	 MGWxwKZIiMb19QhegvLLkcp/lGiGzvYSejo1qkLuUmABh6ZKKsOPGEPUpLYLj/wD+KzOy
	 hwVl/5Yhy0bAgygVzPzdy92C9tEvlHPiG8sB/VrYwje+sgimyJHSqG2CQSSmibp3EXoHI
	 Bm6GsUS6VQlIbQhl5+LffIrpo2Hacn0w7Cpk9NiFNRVAasJdf1kKTrx0Bjf7R4K336w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=HQSgp28n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.6
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010006.outbound.protection.outlook.com [52.103.2.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F90606A322;
	Thu,  3 Dec 2026 21:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=HQSgp28n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iJYICBaRtAttzS8Ge9G9l5G/tvvhdrOXIVWpixQ9tbXxIDnCgOuGkus7oGPlSf0G8ipg//BdMT1TOQFwRjI0978z92u7oLMi0Rzk5Kc3UoN1IXg5ceRHeEqfuL46pbOb6VMN8iEM268q5I35jyF4ivpjFyEYOMTJTJl9VIMXBfCFAO0WoSdiDTd5h1aiwQmEoxQpt7qUjACThyuHRcmx/va/RvgqeyBfDEnGLwHllq0IhyVIl+jKY5OqvR2fQD9uJK87SzoXfUQIU77n/LNknJ14k6aLZQY5OL1aJMnUAP+aQ7dqSlTLDB/4r6d1sumqid/EI1Sqw5SZVzpZ5grq0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=joeeKqeEq7EdgsEDk89ERJz/4fQUSTIKUA5ro46ykfs=;
 b=ZyXrWEM95qg2BFSvcptN1Zbyz9mKamJAMV1AWHOG3ma114ydzH+FVPMgfjtQLb0tbcf+x72xV+oYP+hTgZWsR1eQ1pD1gMqlHMHXyVXDgIX35Ejr7NFkS/hUSVxvOxNwyIStIvCQZaU6lbFbYwsIeC3f5dF87rkdQwGqvPsQQla4Gdb2yHA1BMOSSWyaVhAfrQ3tCxk9aKd/9NkZI42JL3h5gJ93xn0bTlQSZC/D9Q7qPJu9/iJYYQXIQOkbbQ8AI1asDlEgyvB0IjBSbGmE4N5N3kws34fLL2L5fBURcaKyDqMHZHUdCoqdKeVY1+FqR4wqVpHSS9CRObpyB0irYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=joeeKqeEq7EdgsEDk89ERJz/4fQUSTIKUA5ro46ykfs=;
 b=HQSgp28n74PlRlUqXh09vRpdbU9mlb4E8lBU9D8+QgvREpd2T7rVRa8T5dFKRgc/Pzp3XIx9qUHl4ATnuYXw+xoVWeuF+UHuYVrmR1D2sgWwuSz+TTMu2y4irZ1G4WfbUQqtVJPryJ7YQO73/Ta6Lg7cJVK15/dnyiHQZGjDVCW491QuQQ8Iq3HYeUlzFUvJGrGQoOraZm8OJiBn/hLoRqeFs3fxTqxX2jxp4G21Pa5PSZpBhtVrg7M5I6a8f0uRAVeoKSXNu4lyNmQlyG70CI1k5O26EF7kHQ2bmkUU2lhOnveE5htmYBjYD+jJ+U9RMviD4h+EEv2kiA6Ac3mV8g==
Received: from SA1PR20MB994539.namprd20.prod.outlook.com
 (2603:10b6:806:4b8::20) by LV2PR20MB994586.namprd20.prod.outlook.com
 (2603:10b6:408:354::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:34:39 +0000
Received: from SA1PR20MB994539.namprd20.prod.outlook.com
 ([fe80::3a8e:481:2eb8:8d70]) by SA1PR20MB994539.namprd20.prod.outlook.com
 ([fe80::3a8e:481:2eb8:8d70%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 21:34:39 +0000
From: Austin Schlegel <schlegelas@outlook.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] serial: tegra: fix DMA descriptor use-after-free and stale completions
Date: Thu,  3 Dec 2026 16:33:50 -0500
Message-ID:
 <SA1PR20MB994539C2F59F5AA2DD008F3F89D14B2@SA1PR20MB994539.namprd20.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261022-serial-tegra-dma-uaf-v3-0-129f6d67f673@outlook.com>
References: <20261022-serial-tegra-dma-uaf-v3-0-129f6d67f673@outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0380.namprd03.prod.outlook.com
 (2603:10b6:610:119::8) To SA1PR20MB994539.namprd20.prod.outlook.com
 (2603:10b6:806:4b8::20)
X-Microsoft-Original-Message-ID:
 <20261203213350.25455-1-schlegelas@outlook.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR20MB994539:EE_|LV2PR20MB994586:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fef2b7e-7d5f-4781-4494-08df51853bfb
X-MS-Exchange-SLBlob-MailProps:
	9qw5+ftluCBM04rZffbgGeDNXPMguI7eSq75CJ+hA7MUxetlGa5kxoV9D/DDhXp7ADtbK9r/PcW+81cQG7KEyk24B/65CNIjylru2qnPwdQHlZldCHagwkkxJeSxmxE2e7XgX+M7c2VZMkUseeIZcpW+zyRbQbEoATSt2vSWdQhYcSeS0zqRvYYJ/MItkBpg7yjFUeuqDyYIKqmI5LLa/jYaRA/FRisoDjz3SgpstXptVCPlRck94gINPcU2SzaHYKID+2n38qxIwvCRCXcigADz4g9hQlbOmZm0/pZWd5E1Ehzcs0ghz5V1ANawVvtkLqjR0bQtWi4Hhs7GGGwRbm9QU97eJNoqVKfFx8PXDxp4UwPsrIMS4ISHNwpdYX9QwYDm1/FUb6TofVp/hbcKZY0ulL/zYb3WdNv4gwyAsG8QvvaY88jgJ01AvRrS4w1j8GqTgx5cSpjNoJxF32em81WjwRzcwfuhQ4czZhbierxYtKqA/SNtXiLQCqp0WWgW5+sphcfG9tFQRZw8OAs+cCrLLWXCEwycgoWHUlboh92HLmtzsIJxmQsDZAkcMdoklZWrCLDfGhtWpciv+hCMVtKkjD3ze8QZb9vDzuVUxdVkPcq9m8lKpSfXvPeqKG+LZ/odxNbvaxMF4zrZ2AihsbieVEKFj7YOG+wzZjs4WZvrmRl8/s3f0OMkdhzZGkG6Cwc70LthEeU=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25031999004|4140399003|5072599009|23021999003|15080799012|260925184616899003|24021099003|25010399006|39105399006|22141099003|8060799015|19110799012|3412199025|440099028|11031999003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?fKHXShwc5UqNOHHHPCGiKPhrYfowwE/LQwG3Cf68PzEdu4UD/J6FL/vFl45a?=
 =?us-ascii?Q?VGgXIQzxnrU+UdHjIyJhsArsgAJu4OamW3rKO3ay7nFr9qn5xiMI0oYTYj+V?=
 =?us-ascii?Q?bab1/cL7Z6Wh7BeJict9Kdze6WvbgRB9guCcnJmZS6p61cue3yAqIvrTqyTs?=
 =?us-ascii?Q?cRICysKUBy/chQvd1B1IPn7nPh7o9jbYggFazezfI1TrXMPjkz0K0XQWIGO8?=
 =?us-ascii?Q?lINywlfNYBRaRfJ6SFoCVCBBVJ5ILwydfD3yEmfmsFW70gEKuhaZesjoVM2a?=
 =?us-ascii?Q?B16LEte/WmEI6Os5/qCISCFeO/KfyMxoGTcE4fmuzdf90ZKLH5JYyXb+g3HN?=
 =?us-ascii?Q?2JqeLznWduuO399uvoy3Z4F4r5GFjkqyPl08oV3odO2yA2bjG8GWuqGOkWnp?=
 =?us-ascii?Q?PeJUkZkIZpAK598F/RwjoHi1+xrZTXwLMHUBuncXWRWL+9nWGbHAfC5wPIrc?=
 =?us-ascii?Q?CHhm9yBNlpDwmTmKNwNmVWwlgEOMvf2Pgb41fmWlKwKpXVsgGXj7KsMoIO9q?=
 =?us-ascii?Q?CO5FGBwgfMsdFu6IGZB9xUjzfhMwJCab74c4iy15fQqGv2uzjX9ccEIxeRL/?=
 =?us-ascii?Q?zr0kgt5/a7QZknBd9s2XmbnHCfGLdEeu/isKQlMYuV/0BEecfxgPAsnhzCsa?=
 =?us-ascii?Q?bWi8xUaF0POBZNzGWt16WEhTGCBoWq4VNOnU4MNy50rAuh06QUkHKyxgtB9J?=
 =?us-ascii?Q?hst6QIxt4r8yMhOuy/buO0WXzK38CJQ1dTZkPypMuk5+MAcrfC12BXkdRPuF?=
 =?us-ascii?Q?/S6+Ktq55qe+VAtvqqJPlvUhpq9q5vAxCeI4ydK+eHW9IvQx54WFZj8RHb8q?=
 =?us-ascii?Q?vQW84gW7iKe/pQ3MyTbZRbJsPAQlHTgbVMmXeiK8cmDyloGiQMFmugN/uJC5?=
 =?us-ascii?Q?o2fM0GoRzEFrPFdwKTjkkGCtJ7YsG2cn+pj1rRuJhBLnHirCC0D0FS4I+6As?=
 =?us-ascii?Q?qcuv2zRfG2qnKDmRSZP18bqKFhhG7r4zTsnqaxXq2eP5WJsFTpQJAxXE1UTY?=
 =?us-ascii?Q?kIAqZ2oQ7RKJJEyMQyzAcZdRpCJw9Px1fBQd9BvQJ6X5zB4=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iX3ARaa1vhHZOYGQdPYDXIhxaGAFUv51Ep94sjUSzfM8gflQhhR98e8hMsfn?=
 =?us-ascii?Q?K526M6Ng7oYv0qoUtciMd2vtx2WocXmpjtrdPNLLJ4HrGtgEkTzS2Bk1Yaiu?=
 =?us-ascii?Q?taFyTA0/IVuzGM7jly3Evnqjpmlja+n9hcHXHO71udV1bkuiDtZDzzc3ldHb?=
 =?us-ascii?Q?5xFcOXB8yCpYuaSrg4oFjhB3cK9osH26r6mO1jZufIf3dM0JifhDGurN59XN?=
 =?us-ascii?Q?MsWVAxVazOn4mOvPLYpYypb/n42pKG1aSOVXbUNeePVyqPSJ96ZIHFsfbKAS?=
 =?us-ascii?Q?NpReFQOQuvkWP1jiQBtHjAFiwzxlxDI0H6A9Qgs+J8mvjeiDrkb/0Bz7DjDe?=
 =?us-ascii?Q?Z1DyZTipg0wwrCIoHicdxEMeUA+fvP3uhoZ9dRlW5HYBL6yBKVIb46eR2JZN?=
 =?us-ascii?Q?mnmckDAri/8rCJg0jPfkN4mIqL+pnzlyBkgn+VL5cSwk+HEYcecS/2dymLo4?=
 =?us-ascii?Q?c9tgC02hQsj7myU9ETz1mp1IdKLanVfm2BNbuBoXtXRoHA642bDPpdL9CMUL?=
 =?us-ascii?Q?1W64qr0v8creO8ghWr9YWGOtqI1kewEYQXgdrNrpbybonU9kQp7uvg2NpcjK?=
 =?us-ascii?Q?S87bwD1HnPGuwSaIBTNiSEWKmKxTFyrZwcn0TChjMXD0Oz9X8sdCiCMCssQl?=
 =?us-ascii?Q?DLKjGdcDB6vybPBWo3AUXfZuBU1sdUaVrl5Zl8e0JyeHHb8U5zatTEL6nytg?=
 =?us-ascii?Q?p8ffuIb0Gi0WWQPxCiTrxpd47uyBKsOvtQDMPRc09qWszZxhJNKI3zcFRIk4?=
 =?us-ascii?Q?6Wsoexc+oRSH/AeHCS0vMt3eSlKJ8Dhu/3IQX59ARR2AmixTDcsiWXDtjXNO?=
 =?us-ascii?Q?/VvXXQAEk9cjGDKLqj6rNM56ivOd2lWYWi4O2cqf25HkQkzx3LYu8zMR0FaO?=
 =?us-ascii?Q?qvLrvjD8IDC4Sb7q6TvV+0Ztxxtni09OElvRG2IXai5mAZW1B6V3lHq3jAPj?=
 =?us-ascii?Q?YmmMM0ewqbFn4aRehEj5p9k2xypBiGiPS9wZS6UPA7des3i8iQ/jnUQrERBu?=
 =?us-ascii?Q?PgJCKqP4kTcSjqvRM7Oek8jO2h3ssLR1AKDjJJkcebzo92Q/65UnLcECGt1X?=
 =?us-ascii?Q?7OfEaewCpdMgw77KFzDSu3l4c26mPwB1IWIKgkBFb1p5RfQe0XB18Afn+yLI?=
 =?us-ascii?Q?mSphgbv7orH8W69w6zTS727VF/qIS68xuM51d+wzX3UIrY7FSV2hI9Bw7UWz?=
 =?us-ascii?Q?GwQUBpabRrNbautThxf72XFcF6IL86sKdgPOTbzOy+YRv4lsMLq1QdRamsaq?=
 =?us-ascii?Q?A2BswlKTUJ8hkw3+OatU2XkhkeaiOvsRDVyOOtNw5M7Wqmwx1xda7KaSpA85?=
 =?us-ascii?Q?OwoSWk0splfOyc8LzTSISA8oEFdhoPOKcOC/dM4Z2tn87bhBY/3N67j93706?=
 =?us-ascii?Q?+9DzLyaupPB5HdzBycppuavWOiasL5t1mn1gXk9UkAln4uF76vcDE+L46fTe?=
 =?us-ascii?Q?37JHI3oxrqQUR6mWHJD7jg3QviVoyaZz?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fef2b7e-7d5f-4781-4494-08df51853bfb
X-MS-Exchange-CrossTenant-AuthSource: SA1PR20MB994539.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:34:39.6258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR20MB994586

Gentle ping on this series.

Since posting, Karl Mehltretter tested it on Tegra210 with APB DMA
(Tested-by above), which covers the DMA driver I couldn't test and
reproduces the TX flush bug fixed by patch 2 on hardware. Sashiko
found no issues with v3.

Happy to rebase or rework anything if needed.

Thanks,
Austin
