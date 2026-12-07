Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658138;
	b=Rt9lpPJeZvTRcc4VRzLSCwiyl87/KV17sMuPr7itH30Jxk30DKAk+tj3FkUlz6jesly2
	 YsP3Yp5T2aKO9sP+ypZvIl4xP8j6Qf+fiIP/rw7Y6zYy4IgtVdb7mmg4kq3aNxpFtBFiy
	 MTursU4rNjq1TO2d3PxqSZlTrI6WsQdBUjFFOeEQwFpHjGecVG2R4Q58w8jlEwJZl9s4F
	 ER0jqZinhRcdFwIcXsj1t9N1UUfc7Ke5O+v9p2wSM1Iv63YV8exInm9VfxEkyd+G8Zq7y
	 5QZ1phIc0w+s3Z9NkdS2K/cJXZqTC7V2j5VpaKagXMiXnTqJg7Z9UDVqbMQN2UzhMHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658138;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mHarqO1hUmMkkioNDypyMN5/6DvPY8uPKbKctnUWNt4=;
	b=KGfo+wn+czcyo8JSNi6CFzA6zOZ6fmJRp4k9K4Lli8LoHqhxR7QhI7aTSdOoSbKODLPz
	 1EQR76kVMhTLa6eh9KiwW0vfIuhSTQHlhnNM9zszAgZcqOqbSlncqTZAqtyDiaAvnbFNO
	 6PoVbo+W38r8ifovr+INMv5pYKB3610rcnHF6rNKxJdMbk53q51keoh/KnoEMD7+pRD9M
	 0x+jghNosiS47mjaHtha6MsW9j7FSQOgdke0pTu6MoMTpI72V8YhDwWkle59kdcELI5bY
	 O32Dlu8lgSZx7rRQHFbBPxMDwK6FwgLmv16mUBOEimKIj6+RD3m26T8bKWucl1aM7cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ktd4EmKZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.73
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013073.outbound.protection.outlook.com [52.103.7.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34F0606A31F;
	Mon,  7 Dec 2026 15:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ktd4EmKZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FpoAyOapRFJZqeUMO/5yp++gP5rPwGNz0GSl2SDGzaBBccnXpXmxKTqlkfyfjoAhygG07IQizRtyXeP103Ojuni/mlLsWa9aAKWMZfiLRdv1gLqAt94xuv7xSIFFVkEifbR58Gt7JHcXlGR2O0Vrn1bC/87CGAh1LstwxnCM+Yqlpbq/RKKv4FcaHLPJ40+UreKOaeiuSjNt7lSNdnFc6AAqG4HUFB+FREYLzUpvz9aMqFGatBJJxxZ+Ca11+TMPkzXxDPjp/kBB8vz5JTa8ohtcdIGqGRZJEFzxv+1cDZG4ltOTZ5I12QbmxZ6gt0gxVj5EGU4trOa6vI9qceRVcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHarqO1hUmMkkioNDypyMN5/6DvPY8uPKbKctnUWNt4=;
 b=K1Q0YRydEIzXi13mSQSUYSH6T2ir5h4Q/DwUYFptv9uHuLRB6r/5rs6N1mnCbEVmm9pETeebRiDYjZlPbsd/7PyQmPrep0PS1nFV8YxAJ4RlMw5MIuflsDyNJxJfC10+QPE8U/lzgOFkDNiN2zPK+7iumEbU/q42u8M0J8EfsBoP/hVBL0rZK4xTAGBkvFu5TFZQqum034Cy3zBfNW1HBvgGJ/iY7IA3x2l6q71+kTOSiniDLDw+qiXWldMLo6jxOwez2Ld7XSp+yWP9SovtzEH+3XFUEIxl3XbMePOa9kAaVG3OKZmbDn/DjE/kdM1FzDgQEaHTmwIuGCfIqOkzhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHarqO1hUmMkkioNDypyMN5/6DvPY8uPKbKctnUWNt4=;
 b=ktd4EmKZAUMlYzE8Hgab2p0wZDLdS6NCqXtgX69JWNSDUcgfUFqg2YhkQ4D4JSCvcKSLWmTqZ1NfrCjd0yL8cuvu0xGxhN5XltG2WZQevJrOKsuBU/uhHGrmBqORsRycTpumbkibLSvSxXledkQLHmSQ20tpwC3+z3EKmt1GVbCQBRzs5jEBueqdHnKNCtrBVq2E+ueMGBXaDU2+UdaOf0OiM74ozfLjC9DVvb9vumsILkfKIY/qUi9xcFrWgKV+AgdB9ubRShDlSq4OT0yaBu+b+rgR6NXggjVvvQZAwBcSWIZccTqGPEfpOd7samsjGC5jPVL+07St/fW5BgZApA==
Received: from SA1PR20MB994539.namprd20.prod.outlook.com
 (2603:10b6:806:4b8::20) by SA3PR20MB5763.namprd20.prod.outlook.com
 (2603:10b6:806:31b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:42:15 +0000
Received: from SA1PR20MB994539.namprd20.prod.outlook.com
 ([fe80::3a8e:481:2eb8:8d70]) by SA1PR20MB994539.namprd20.prod.outlook.com
 ([fe80::3a8e:481:2eb8:8d70%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:42:15 +0000
From: Austin Schlegel <schlegelas@outlook.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] serial: tegra: fix DMA descriptor use-after-free and stale completions
Date: Mon,  7 Dec 2026 10:42:08 -0500
Message-ID:
 <SA1PR20MB994539D03A964B10F0DFBEDC58D1572@SA1PR20MB994539.namprd20.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120517-crepe-shorten-f520@gregkh>
References: <2026120517-crepe-shorten-f520@gregkh>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH3P220CA0030.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:1e8::21) To SA1PR20MB994539.namprd20.prod.outlook.com
 (2603:10b6:806:4b8::20)
X-Microsoft-Original-Message-ID:
 <20261207154208.761789-1-schlegelas@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SA1PR20MB994539:EE_|SA3PR20MB5763:EE_
X-MS-Office365-Filtering-Correlation-Id: 85d99a0e-3a84-4111-6b95-08df5478ab00
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|25010399006|24021099003|19110799012|23021999003|260925184616899003|5072599009|25031999004|15080799012|51005399006|11031999003|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?7K3TSWEgylGf5wDajTJMlYFr0TUHI0xuDoyQEMUIfBnEbLI9yDQpuqKZXiG8?=
 =?us-ascii?Q?afmWF5Wtk4nZp3vLqEx5aJkKKlqlnaI3oxSttTGBVoQ94GcGahkodGmLX4bq?=
 =?us-ascii?Q?06IMX0Ok+GHwLB1YNYDy9Aubk1a1EgswQgn0O9YH6+nlag9FbpNDVdgTvHSb?=
 =?us-ascii?Q?i05cwuFigMuQF+CsU1JqWwmTnXHjmDh0kBxyLVexDMonvUumpJ79Kj2S1Ebs?=
 =?us-ascii?Q?7FFnwSZm0JZtC4MrpLmoSBrkUvII5YtGTctsQqWXmn6/5jpgzs2Jy7oQCaM4?=
 =?us-ascii?Q?VJLYUmoUPSjvmT6h/uDIM8UAH6PoJnV/yGft9NAgslJs4mm1mjY+IlyuvV2h?=
 =?us-ascii?Q?S/PYDntxBm5K1AFdDciHtsGDG3nfzN8txNku1Gpv+5e8lttizOSx09M1Msv5?=
 =?us-ascii?Q?UN8zs5EjapIUczWjp7ORqpsFsZewjeBsEKE7PLXznngPw4M7Ozy0kAd06BOp?=
 =?us-ascii?Q?9Xwu439tuse5X1zCziOwm8GQQ1gpHMvYmUBnJ/79r2pKlgrcy0sSJBmBx2c5?=
 =?us-ascii?Q?CKxnHq9LfrxQMIPodAbx2ycDrhn55XBEPbuUQzxUHxYeGttBLQ5NLPmgEk0m?=
 =?us-ascii?Q?YGi8YD8iXgkNBWZQUSbIsYl11GsQStE4lal2RkIH51ufFfdMhIqonFEa3675?=
 =?us-ascii?Q?NpSuoMT8VECIssBMGpY4Brswp6IeekP66iylitcxZRptJ5jgsSC3Vliv4gnw?=
 =?us-ascii?Q?tX45ojm9Rnt4SZ2srQ29M9X8+z2wyaN37dUZV2YZwr0NFQw8oEGPqI5QNxA1?=
 =?us-ascii?Q?bZnin57gnHY4ltFcYzcl2QR+qwv8Vy0T5/K745ZC/9LfwmLqvfj6G5dEyJjo?=
 =?us-ascii?Q?5zKm25MMVK/YRC1iruNhWBkrjUP2PIymIZ3oCPJQzCaBDQ15WFoDzFOlrpcy?=
 =?us-ascii?Q?zaeOKv0BWf5DPIXGXHgNAw7FFXuWUnWRIxu0mQ2btNBqEnu8AmJqhg6ga4l0?=
 =?us-ascii?Q?y/gynkWcpIkqpH1l5A7F3nxmKwewFjvuI0Ze+HQgmIwctg9D9ycHS0anabkY?=
 =?us-ascii?Q?Dey/?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mecZl2QB5k5Nft3nRLj4vfHgknBxmUHROJlRzfQv2gMwnRD3wccpyY1ShfhE?=
 =?us-ascii?Q?lQQRX2XjDl0MYbea0pJ8nnXfOfajGAmq9XC3/Vphl6nITbdUdVKu+xismDZl?=
 =?us-ascii?Q?hxmnn1Rad/reMytL6u+TQ97wnpc1GOT17ZXHVaxslausNb8YZuiHFUk+4M0z?=
 =?us-ascii?Q?EQ7wQNbCrjo7BmrUrw4z6gz2DRJJ6f0HNf7XzubiXUL9+mnXpDKmzEcWUDPj?=
 =?us-ascii?Q?7Nq4qblsEVGL9AOjIHAV5jyCDV+OnUtmOgqZzozU6Tx3Fwy6+Y3Q02EtkXYS?=
 =?us-ascii?Q?xn6viDinynXmfw9BL13bcXYV1lsrfArHIq6AYsMHb9PcolUWIzj/X8Hhdg3u?=
 =?us-ascii?Q?VLC4ndCWPOeoYZj9cZjI6WXXeBLsv2+NpDb+flW1kZh3Ssy/fdVnaWMDhff9?=
 =?us-ascii?Q?35EzXs1WZSZvQxUdokUQmmUGIJG+c5XdXu2FzSFnNrkIYfvOuGovvOs+xT0J?=
 =?us-ascii?Q?PvS6bDabKewQ2xaMJIqxdhW6nW1281aRJrm6y4DUE6WCnqNtgGsEVC15ziEy?=
 =?us-ascii?Q?dJrvDcaU+I2M8s9dwb0go5VlVS3Gpxelib236GVpE+AXTVus/TtEFkVjrgLD?=
 =?us-ascii?Q?HP5EzQcEMx2u5xzZLfW2Vgfq6bUv4Uu3IMb9qAaeQJT9W+Wh2Ogq2JCEfGv6?=
 =?us-ascii?Q?cE5i8HFERwqz+2cpef9zXvVhHc2TsvRwSXpHxoyXWy/xFp/TPtUlOLlmlw6g?=
 =?us-ascii?Q?3uTc7gD8JgrUrCY82g20dacO/wrm5IcBKBGa7Ieo+ov4ODCCNaWocNg5A7rY?=
 =?us-ascii?Q?R2ntRgXZDZuyIKe3EZSGTcCcpzQkENYkGmV7D7vBlA5kYEQ2Ktpk/MqWaxzm?=
 =?us-ascii?Q?khwCgEzw9Z4tZ3nltYmrYtBcrNr1l+LZLKD4uR3brhB1xt5Xi30ls/KHPlex?=
 =?us-ascii?Q?ToRnmj3sO8chqscGbhqpbkqJkWw08akOVAaCdbltk+9SSqaQ56E/mfIFJ92Q?=
 =?us-ascii?Q?bxxEDC1RX3GBLYNERp/dbvNH9E1W47CNpWSB0UDIevmcZry67JsmsM74qjLM?=
 =?us-ascii?Q?qGnZ5roMn33cGQBwC5xNS4dH/ZvUBZf0moNy5R0sS9dWDSuHHJBbb7vksiMo?=
 =?us-ascii?Q?jCEl1Fs4yv3wUpmeZSGK3ROqj43J0DdfLjOMRubo6DAdRZ8FCSsRnW7aZxvH?=
 =?us-ascii?Q?bKZjf/6QHvsBnWdRS7v5mFisryXor4hQ9sAO/sIzUwOs6maMQ8S16xmEd2IZ?=
 =?us-ascii?Q?Ic30lZzWHLxe/ZMM9+dENN+kaSNKzoJXwtMUPDPLm8KxFSStHRwsJoFIwgZ3?=
 =?us-ascii?Q?mSiQcCQIs4CFHPXauDxIYFPaxBKGDJBVkad2Cry7NCY8UGhFBEpBxT+WWcv3?=
 =?us-ascii?Q?YfC/Ln8/vDFRbZdUamK1vAaZJJlcgekPWX6OX659lNeahudXi6Kl2iDi6OUj?=
 =?us-ascii?Q?WXkA9lGIouxe/muA0zrY4m/BTb4gN+wt+3Pbus3K8WYoCGOs4W4/6xMUEk5h?=
 =?us-ascii?Q?UPOD0OFBF4AnWEWQtkl5Ln961B3PVNoL?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85d99a0e-3a84-4111-6b95-08df5478ab00
X-MS-Exchange-CrossTenant-AuthSource: SA1PR20MB994539.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:42:15.4697
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR20MB5763

On Sat, Dec 05, 2026 at 10:56:28AM +0900, Greg Kroah-Hartman wrote:
> On Sat, Dec 05, 2026 at 10:55:55AM +0900, Greg Kroah-Hartman wrote:
> > On Thu, Dec 03, 2026 at 04:33:50PM -0500, Austin Schlegel wrote:
> > > Gentle ping on this series.
> >
> > what series?  There is no context here.
> >
> > What email client are you using that sent out a context-less message?
>
> Ah, a bot drove this?

No bot, just me. I'm new to contributing and sent the ping with
git send-email. I had been following the series on lore and didn't
realize I needed to quote the original. Sorry about that!

I'll resend the series so you have it.

Austin
