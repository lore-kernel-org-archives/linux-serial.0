Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797923488;
	b=ctl8pxRG1fuaf1ZG6dW/bVMeQ1Q9edCaX/YXQ5oE3+XJC6b/yWIfah0SJqwc7jlG4pEs
	 /ANX4hYIuY62fgdQQQ+OuOYPP6kLUWRa0LeMIdke9TGOX2y6SfKvGV+O5+Ck9uJotSnVk
	 lLF7tnTlGUxAlY3fM+rFQzV1xFfPWPnBtsLb3MuED2edJzPG2iT6ERLH04fRIC+n5XfaA
	 mXaoNYtXrbf/8lwbWnbw0vTIawn8iUkNvSfhBmZ8lRVGlVrb2fEO0A8b1v0n6zyiIiKAQ
	 UbPm7MKS446AO4SAN61c4nRddCcx9kxVWSjc64sowaxZGKyTx2q/FZmAoXfXVaFFkDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923488;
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
	bh=95lBQOx32aYFrvrgFAWAKWMEzZWF7Ly/2bwj1EUNw5k=;
	b=WW2jL6wCgpfuzNTAWF9PgvcEZevRKtkAQfWFZaHiJVUCsQIJlOAzGXTxp18A2lYMfOYU
	 jA1/N489wA1nfV3ivQDzkyVYX6IHcJiKO10TAbdWKQAskvxSNNkORThzIUShWWWpt3cVE
	 bUQKN/8+UxNFsjDeNpPVCBnXKqI8os3WeNSIp+V+P2A4dDDigpEl0fWnV2bhdPljfFUv8
	 li5uies4ooGA4Wqs4HXv20ZTnvZ7pfuHEsvGz0FiM+FQ3aTzMT6jZ+7+BzW3Ey1BYBMxD
	 XwyeQrUS0GV8SU/HVy37I5ABr0XK7kzwnkoIAF1RqQ4cfILVta2aqiy4VXY8OSgoFPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=(null) smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=1FiRJQEv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.76
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020076.outbound.protection.outlook.com [52.101.84.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704AF606A31A;
	Tue, 22 Dec 2026 07:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=1FiRJQEv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mqNvMkcwH1jTroCkhAzcQzII6pEwNFTLx9hCkLQs+55aBc10DSMtWWvqSxWqnXQTbOlmOhywTBhujhHkGqNkOmXRoNCLoQ8+wkCQSccHSGo87o3v2zMcNzIue6QJCEVNeEQdn4XPsfwc36YRwiHxVYlBtRRoPo+MarMDGn5pJnAymu80JO9GE8QrKhbYbWnq3sGc+kk9XyyCbaDL7xp9zDFOqs7mmmpvIlNvLvxF1y0U1ixW9de/ehnge/mSyE3xQKzBwb1LrNK1nX/JhRmiNwvirt10k2pcIgfDh+Hc6EnDtrwvIxPyhvoweFGjuam1/zcPVuTVNXSadyYaSIaJhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=95lBQOx32aYFrvrgFAWAKWMEzZWF7Ly/2bwj1EUNw5k=;
 b=O1QHThxIfaxam4BvRm75AndQoRdPBNaQGtz5yUM3awQ6nTHa56h5U0ZfQ/7ZlV270M4z2ZLcRsAHh//uwPVAxzMTBF96x8wiFoH0w2ihx6sXhrG1jEQdgvuMovL29qDpQTJgRatn9sZ3nH21v6dgzchVIz2FjDJGwYGiIV2N50Sc0CBu1IAaGuPjzrgsCp0PTorFjH+YzkDtOQRH1O9IBjo/y4QzFOjrWOiptbJxD/GH8J06Ob9mptnOQWgbl9TRZgCQGfH65/NSX5/jOKfKq8jNOd6m8YqteWrdo1p+n69RVcpLNbRndaIpno8eQiNvNhQlV2JGts2SQmh4aoaNlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=95lBQOx32aYFrvrgFAWAKWMEzZWF7Ly/2bwj1EUNw5k=;
 b=1FiRJQEvzm7wIWD/F3SbcRZvtcgxubRqLbMEsKf7YDn81zhYeCUKKl7zGyVsjJ8cAw8uWNDR/kq6uZLEr+jzMi3ouYKTLLH3uAE7aOOhVagrvMOklamdQ57fUJMygArCQUYyHK3tKIOf592oQ9N9Gte4Dy04NHt0Vdciay0S5klXqi2T2sYC4e/2CowLw8iJXKbMOC9lTB1bWFNA2bt0sShNbiL4KeWgrxUgfIi/xE95FnL8JwHwB3HG4/lk8zuEdgREKZOx4+KzP80HXiUW9qN/LtUE7SWpDgpr1NuZyAVfilE6JUU+lHAlsnUPnM6rtgshFf0axFEW7sMq+IqmuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by PAXPR06MB8141.eurprd06.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 07:11:21 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:11:21 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Tue, 22 Dec 2026 07:11:13 +0000
Subject: [PATCH v5 2/2] serial: max310x: do not mark queued data as sending
 during a reconfigure
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-max310x-tx-fixes-v5-2-30a909335c9c@vaisala.com>
References: <20261222-max310x-tx-fixes-v5-0-30a909335c9c@vaisala.com>
In-Reply-To: <20261222-max310x-tx-fixes-v5-0-30a909335c9c@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797923479; l=7925;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=DQc4t3G2mo8eD8CRXvvKQyxsfXk0ZBbLwK7E/edZJuY=;
 b=6kviEpVARWT+shQogrOuW+hsmD90K2bGB8HxOpYPq/wuHOXeT/eckv2Tsbvf5gMDy4+DQpi8K
 LIJbT5/lrjmBJTFiiTJviXAf2r0CUaJlZzYFuG0JAjR35k0rWerd1KW
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GVX0EPF000982F6.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::1a4) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|PAXPR06MB8141:EE_
X-MS-PublicTrafficType: Email
client-request-id: d305ba98-141a-40cf-9a22-f7a5094a98b7
request-id: 7ba7890c-4b83-4fce-f7fe-08df5ffac7ea
X-MS-Office365-Filtering-Correlation-Id: 7ba7890c-4b83-4fce-f7fe-08df5ffac7ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|1800799024|366016|23010399003|18002099003|22082099003|38350700014|261026140227099003|10067099003|261102123227099003|261021123027099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	vU9Tyi4QsIP76QSNJt5fBlKd/AVtV47GBcaU+u5FHcGnIY6UG6PbJ5f0T2O24uG5ohtiR5sgoUy+sHN2QMfBDmjWnlpgUOXAz1meyOxB/UesCFjcD9lOG2jtyPnVn8Hdk1GpRJYz/zZ+XgKUU8TwA1yCCt2u+JcGHuOvqsWGBPWT4cSxzLRfzvH40ZQdvSacBmO32j9xYW+aeHsyE8KSPuRN66WVxKsVMhjAeK2DhcENRIzc2NfK3L2SwJVyhPo8Dog/jcB3+Qr4ud62GbtVr5Lsh7PDEZMLxAmg3KE3vpOmkjKMwXghsJVWtDPqoe44pzzEz5vveCe0aAmyaYHcPmkKTob4jP7qX8nyZF8rnXUfI1SiNbBUdO2NHIt29u5Wb68w+zFHhWbhDCDjBcWOdFUXfdKCLjJKYn2fiqpdFIpkl8aim3KScSFCKpSrKskv/d8XW3qAUITk9LDjrFxq6egY4QhcgMGExiosJkxFawy/YeKS4S/vwLAONkhxc1/lnVkLkzYBXCVPmwqCFDETOSXTiJOnFpeKrD/GCNk0v2VVfipySbNxuZmHQTbS9/rstXSaVtQ4OKh6rE1yiSPdP/eduGvXGKKd+c/FMUwceSj4v8sdSgCx3wMgQUmMLZW3NxauxQI3RiJBN2ZUk9+manRbVdSCmHFTBXhMXe8UtBw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(261026140227099003)(10067099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2pOSitKSXdJSm1Bc0V3ZDFaN2wwMXVaMGxvUS9kMmZ1YUQ0Tjcwd3pYbDY4?=
 =?utf-8?B?UkVaOGxCNW4wSXFqbXp0WVVya1JsMmp3WHM0dkY0WmUySXB6LzJzRXMzUXVN?=
 =?utf-8?B?L3R4UnFPWlRMMXVndnQwdFhvd2t6UlJ2Y1ZWL3NFNmhjaVJJWVpwVmdzbWlZ?=
 =?utf-8?B?ZDdWZXdHNGwrVnpuNkN6bVB2SXhoQlRvajM4OXhBbDlhUlFkQ1dTbVcyd1Jw?=
 =?utf-8?B?bmRFdEd6aWUzRVBUQ3dLZDMwbGxZbzlwMEZPZFFyd2U4cDdPdjhvakN2SUJD?=
 =?utf-8?B?bUJjQWhnclF5cW5aUjhLNHNuZSsxQWdacHo4NkN4TkVpdnhxMmZuQ1JuRGcx?=
 =?utf-8?B?ckNHa1ZmejJGd3F6MkFwR0czTVNKRGo5RHprM2c1Uzd6SXp5QUhmSmtHQ3Nz?=
 =?utf-8?B?U2NDOVRwQndiRFJNeXdNaDFkcjgxU3R3QXorZnR4bmh5VVBqcm8xdzRtWHVq?=
 =?utf-8?B?VEhwcFd4dDVjNm1XUWxGdll3VHFrcVJNL3hPMVRYbmxCTDlPWXBaWUhBK3N3?=
 =?utf-8?B?a1lLaDZaV2VQSDBiZ2VSd2VqMmh5aEVaTTkzZVFRN0dYWVU4aTB1eDRjc0tP?=
 =?utf-8?B?VFFmRzlUWGQxcGd5N2hMT3dQOFdGNUdNY1pBTExJOXhqaXcvQkx2ZFcwTmw5?=
 =?utf-8?B?NjJOOEt4QWxaMEJ1SjBSTHpKRURtbGNOVGtRQUplSVFhWklrTXVSZjlSdkNv?=
 =?utf-8?B?UmV3QkMwTnRFNEFyaUYvOExFYlV2Sjg2OHcyV3Fnb2twWFMrT0xjd01acmc3?=
 =?utf-8?B?TUE5RUFUMEVpNldjM3NyTnpjVS9IL0xRNmJaT3pPSS95bG50UkZ4aWdvT011?=
 =?utf-8?B?WUN1N3E4TXJIMnhQckI3QWhlSTRwUTBXSWpZdWtsY2htdVJhMEg4MytRbnhW?=
 =?utf-8?B?a1R6M0pRekVDRWNnaSsvaVNDZ1pGTWhqb3AyOTR3M3lWQ29PeXg0amFtYnov?=
 =?utf-8?B?eGwrSVJYOG5kNFlUNERTbldrUnBMajZKV3c3N1hoNUdkSFdNdnhyZkt1MFpS?=
 =?utf-8?B?U3pwa3JwTkxYOXUwKzUrUjV3TjFzSUpQSVdhb0ZqNGRNQmJEZWI3TXcxbGtw?=
 =?utf-8?B?elcyV0JOZnpON3FrZ2tGam5MbDlqd3hUZzBPZWIrelhEd0dCbk45TFRqanVs?=
 =?utf-8?B?ZlhGbFV5R1ExRUpqN2UrRkkzYnJUVWZFWW1GQjFMUkVWTXVoKzdyblYwT010?=
 =?utf-8?B?RzlhSXdLYkg2K1V5RjMzcDNya2ZhWnNhT0dHa0NVbzhBN0wyMDdMVkZ1czBH?=
 =?utf-8?B?R3JaUzl0ME5VOHMwVVRBM2lzbFdBYkZhOE5pc01NVm5TZi9LclNEVGRzYmQ4?=
 =?utf-8?B?czlwRHUwUXNlNTFsaVFmRm8rZmRNUm4rTUpyZHNZUlpkZjZtMFgzRXc4eVhn?=
 =?utf-8?B?Z08wRnZ2dzAwb0hwU3N1azU1eU12MGROeXduMmlrdldDYjRBaDE4dGJVT1N2?=
 =?utf-8?B?MWF6WTBzVVAwbU0vb2FzUzBpUDVwb2lPZ3MxNzBudktPNEppSTVTeDlNZjRD?=
 =?utf-8?B?OHhDamROT2lmMkRCOW13ODJOaCtDeGlEYWh1U0I1L1VMc0R2VGZVY1M1Z0xX?=
 =?utf-8?B?WW91RFF5MS8rWUp6eGc0TVZ6MVlIS2Jmai9tdzF3dG9Bc1FvWGZNaE9NQkRF?=
 =?utf-8?B?dzNhQ0RtaU5meUhFU0VRUWs5aUczZXJFNmc1cGU5NmNLYi9ZNHNhVE9TWitC?=
 =?utf-8?B?ZWNXcjdhS3JRN1JtcFB5VEdyck01MTE0OFFIUU9CZENBZXNrRmdkWkFwRTFW?=
 =?utf-8?B?NHUzNFRpUng5YkdqTW5tTkN0UEFxNHlobkR0MHdCVHFVcHVtdEpEREFLK2pQ?=
 =?utf-8?B?bkw2Z090enNPY3RQQ0crbmkrSWdxTkVFUFZXMGpHUnRwSElxbWJZVk9BMkVR?=
 =?utf-8?B?eXRkZHUxc0NvdzlYTkp6MG1vY1F1dkNJMGxweHZjYWNWd1FDUksrQW9qNzVx?=
 =?utf-8?B?T2tEN01DanlCajIweURHeU1TenpqRzZMVEFlS1pTRW5uNXo4ZDhEb1lsaDJY?=
 =?utf-8?B?c3Nja1ZrUkVRZW5JOThoUS9oL0lxRityS1Y4b1JtS2lzOWEwNUs1UE5zcXkr?=
 =?utf-8?B?UXI5S0tkRHQ0NjI3MUUvS0xGMGQvY0hsYnk0K0p2MjRkc0JNYjRMRkpNdUZO?=
 =?utf-8?B?Y255VnZJcXp0c3NyNURQbklCUmM3Q2ttbnFzRC9hZmt3ODVrNTVpSFdSUHox?=
 =?utf-8?B?RUp0c0RJa1FuTVZLaGt4KzM2K01xTmV3REFmNDhkeE5JbmJtZkozQXBuYk44?=
 =?utf-8?B?OHhRb1ljSEhXdXkzNzEwTk5peW55RmRMZXlSYzFpZVQ1TnJmV0pkWFdFMzh3?=
 =?utf-8?B?ZGtBYWFpd2tHY09DWnRFTVVXWGUraWQxSXYyZHZ4cmhOcjE5R1pFcEk2Q0hX?=
 =?utf-8?Q?lPudfB/YuIxtaa5A=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ba7890c-4b83-4fce-f7fe-08df5ffac7ea
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:11:21.0866
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 89Ltx0Rs+LZxHTpQZZHj9DS0j9Zl+1EWbYMYDpayFM8vlz1wjsFW3szPM96Gc+ePyPW16nxbgVbNrdWWzmcU9uE+YU9DvMJXGthAwdGSEXA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR06MB8141

When a reconfigure moves a port to software-timed RS-485 RTS,
max310x_adopt_hw_tx() enters MAX310X_TX_SEND even if the chip FIFO is
empty and data only waits in the transmit queue. A TX-empty interrupt
can then push that data without the before-send delay (428 of 3370
reconfigures in a test), and a flush in between leaves the port in the
send state with RTS asserted.

Enter MAX310X_TX_SEND only for data in the chip, and hold queued data
in MAX310X_TX_WAIT_BEFORE_SEND until max310x_restart_tx() starts the
delay. Do not adopt a queue that is stopped. When the restart finds
nothing to send, let an adopted envelope run out.

Drop the wait state when the port goes back to hardware RTS before the
held data has started; otherwise the next change to software RTS
asserts RTS on an idle line for one delay (every round of a test).

A send state under software RTS is now always a transmission in
progress, so do not move it back to the wait before send after a
reconfigure. The chip FIFO level that decided this is read without the
port lock and is zero whenever the transmit work is about to refill
the chip, so a running transmission was paused with RTS asserted for
one more delay (2680 times in ten minutes of TIOCSRS485 under
traffic).

Also, none of them provoked in the tests: wait for a running transmit
work before the takeover looks; read the queue before the chip FIFO
and under the port lock; call max310x_restart_tx() at the end of a
break; and leave a taken-over envelope alone while a TIOCSRS485 is
pending.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261117-max310x-tx-fixes-v2-0-b395126fd23d%40vaisala.com?part=3
Closes: https://sashiko.dev/#/patchset/20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c%40vaisala.com?part=5
Closes: https://sashiko.dev/#/patchset/20261217-max310x-tx-fixes-v4-0-5b2d46970586%40vaisala.com?part=5
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 74 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 58 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index d62ec3c3b4d116e78cf08157f4df646e5670c386..07f5473102270081d7b5c1a9e83b38df8c90fed5 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1195,20 +1195,24 @@ static void max310x_set_mctrl(struct uart_port *port, unsigned int mctrl)
 }
 
 /*
- * A reconfigure can move the port off the hardware RTS path while the chip's
- * auto-RTS still owns a transmission in flight; tx_state does not track
- * those. Take such a transfer over before auto-RTS is disabled: enter
- * MAX310X_TX_SEND, so the caller keeps RTS driven across the handover and
- * the normal drain path arms the after-send hold. Returns true when a
- * transmission owns RTS - adopted here or started concurrently - and false
- * when the line is really idle.
+ * Under hardware RTS the chip owns a transmission that tx_state does not
+ * track. Take it over before auto-RTS is disabled: data in the chip is in
+ * flight and becomes MAX310X_TX_SEND, data that is only queued has not
+ * started and waits in MAX310X_TX_WAIT_BEFORE_SEND. Returns true when a
+ * transmission owns RTS, adopted here or started concurrently.
  */
 static bool max310x_adopt_hw_tx(struct max310x_one *one)
 {
 	struct uart_port *port = &one->port;
+	bool chip_busy, queued;
 
-	if (!max310x_port_read(port, MAX310X_TXFIFOLVL_REG) &&
-	    kfifo_is_empty(&port->state->port.xmit_fifo))
+	/* Queue first: data leaves it only once the chip has it. */
+	scoped_guard(spinlock_irqsave, &port->lock)
+		queued = !kfifo_is_empty(&port->state->port.xmit_fifo) &&
+			 !uart_tx_stopped(port);
+	chip_busy = max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
+
+	if (!chip_busy && !queued)
 		return false;
 
 	scoped_guard(spinlock_irqsave, &port->lock) {
@@ -1216,7 +1220,8 @@ static bool max310x_adopt_hw_tx(struct max310x_one *one)
 			return false;
 		if (READ_ONCE(one->tx_state) != MAX310X_TX_OFF)
 			return true;
-		WRITE_ONCE(one->tx_state, MAX310X_TX_SEND);
+		WRITE_ONCE(one->tx_state, chip_busy ?
+			   MAX310X_TX_SEND : MAX310X_TX_WAIT_BEFORE_SEND);
 		one->cancel_tx_delay_tmr = false;
 	}
 
@@ -1279,6 +1284,9 @@ static void max310x_set_rts_ctl_params(struct max310x_one *one)
 
 	if (port->rs485.flags & SER_RS485_ENABLED) {
 		if (sw_rts) {
+			/* Let a push that began before the path change end. */
+			flush_work(&one->tx_work);
+
 			/*
 			 * Only settle RTS at idle when no transmission owns it.
 			 * A reconfigure while one is in flight - rs_work runs
@@ -1339,10 +1347,10 @@ static void max310x_set_rts_ctl_params(struct max310x_one *one)
 
 /*
  * A reconfigure is applied: restart a transmission that it left queued, on
- * the path that is now configured. A send state without chip data has
- * nothing in flight: restart it as a fresh envelope so the before-send delay
- * is honoured. start_tx() can drop and retake the lock through the uart_port
- * API - callers must take it with uart_port_lock*(), not a spinlock guard.
+ * the path that is now configured. Under software RTS a send state is an
+ * envelope in progress and continues. start_tx() can drop and retake the
+ * lock through the uart_port API - callers must take it with
+ * uart_port_lock*(), not a spinlock guard.
  */
 static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_empty)
 {
@@ -1350,11 +1358,36 @@ static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_empty)
 
 	lockdep_assert_held(&port->lock);
 
+	/*
+	 * Queued data was held for the software path and the chip times RTS
+	 * now: nothing runs the wait state out.
+	 */
+	if (!READ_ONCE(one->sw_rts_during_tx) &&
+	    READ_ONCE(one->tx_state) == MAX310X_TX_WAIT_BEFORE_SEND &&
+	    !hrtimer_active(&one->tx_delay_tmr))
+		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
+
 	if (!port->x_char && (kfifo_is_empty(&port->state->port.xmit_fifo) ||
-			      uart_tx_stopped(port)))
+			      uart_tx_stopped(port))) {
+		/*
+		 * An adopted envelope lost its data to a flush or a stop,
+		 * and nothing else ends it: let it run out.
+		 */
+		if (!READ_ONCE(one->sw_rts_during_tx))
+			return;
+		/* rs_work runs it out once the reconfigure is applied. */
+		if (one->rs485_pending)
+			return;
+		if (READ_ONCE(one->tx_state) == MAX310X_TX_WAIT_BEFORE_SEND)
+			schedule_work(&one->rts_work);
+		else if (READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
+			schedule_work(&one->tx_work);
 		return;
+	}
 
-	if (chip_tx_empty && READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
+	/* The chip times RTS: a send state it has drained is over. */
+	if (chip_tx_empty && !READ_ONCE(one->sw_rts_during_tx) &&
+	    READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
 		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
 	max310x_start_tx(port);
 }
@@ -1362,6 +1395,8 @@ static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_empty)
 static void max310x_break_ctl(struct uart_port *port, int break_state)
 {
 	struct max310x_one *one = to_max310x_port(port);
+	unsigned long flags;
+	bool chip_tx_empty;
 
 	one->tx_break = break_state;
 
@@ -1400,6 +1435,13 @@ static void max310x_break_ctl(struct uart_port *port, int break_state)
 		max310x_set_rts_ctl_params(one);
 		if (!READ_ONCE(one->sw_rts_during_tx))
 			max310x_rts_ctl(port, 0);
+
+		/* A takeover above holds queued data until it is restarted. */
+		chip_tx_empty = !max310x_port_read(port, MAX310X_TXFIFOLVL_REG);
+
+		uart_port_lock_irqsave(port, &flags);
+		max310x_restart_tx(one, chip_tx_empty);
+		uart_port_unlock_irqrestore(port, flags);
 	}
 }
 

-- 
2.47.3

