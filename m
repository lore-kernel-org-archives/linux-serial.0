Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500055;
	b=nJ1X/FjhpM7gezCoyNfMSZTYQ7RKPNrYQ5ioHdDb+bsygYUKLlu7ZGjo0bz10mZ46cen
	 eE0d4Ktb3zPTtDOgmq7Ea+pQBkKD24pZK50tmbyuq8ebik+VFyh7fjIMKKcah/1MFZMWT
	 DcWGKsKm4XHdAYNHWqJWlICpAMZR9MLFd18JWGAbFtgIF8gE4ivCvfvggJzsXX9W0Zl5x
	 /hGcYeTMEOICY7jpMg+BrXIaVab0WTdbKqW5+oIqqMpSpi6XXBfGCEidL4Lmkbnyu3h+j
	 IAhELeWHeWc4ipQK83ElDa1bZuM1sT5qezNEVUhhnjT3NGZA9yatS/BnCXVP9ksLH7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500055;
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
	bh=5k5Jz+LpDUEJIt7c1zipxWgKWO3/VeCnfXlqwqzUHwI=;
	b=4jZOMpYZ/btAxTEvpfEucSPBFGZi9p+HRc2wOa7nDJC/k46ArXgOioUvJwZaEJ/7n2wr
	 d8KBRvHBo5fOS8uecR9g5+vOXgXy3WbdJJ4Xyx+uQnyje+7blgqVvD6d+JgIT25+RkQnq
	 obVqACgOhSdU1xna8wlrKcCPPcrQQakXbgS2ccG6O3aIVabDjvxa7SFn38NjcZyzazae7
	 yn4arxpFVgdNbkWWvCLZTkeoC52X21h+tpSnrKW4kT6sEGkp72oqJoYR/9wuCp9LKw4RT
	 E33Da2487yghPFvSkqf2BvQiuCXwhJCg2zgVibUrW8U3+zC78PgWf/hRdmKkWXgBXCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=JOrPcopG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.93
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023093.outbound.protection.outlook.com [40.107.159.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F79A606A329;
	Thu, 17 Dec 2026 09:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F79A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=JOrPcopG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wWctb8QvSZnQG1buiutOqWRg162HfOua282i5vKUp+0GvXf/f1vhVE16WUEkveJRlaNUv+tyjNYlTUnv3l8PIIwU3J6f/epXkC+zQhqQeytSFTE/u/EcTA9IZPWAaRkaPmwWfmNOkWGqMR/IElq6cqOHpjCkOQYp3KDAhD5SG9hqWSqOHWn34spNTW3VbkcLrom3puLBGk6VHV+b+NxTa4qRhyNEPWGg1wQqnRJI6kMJQup6E7+1LRbMs959EL/xGc+LmEPN6lIw8kJMIk81jUmBd04MNRlwpeukasxEZJpsPsvDHIJYATTz5kvCZdU9P9qZet03E2dgjDy45wCaJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5k5Jz+LpDUEJIt7c1zipxWgKWO3/VeCnfXlqwqzUHwI=;
 b=vWDauvmlJrlW/OzsuRlEPVunh+s8laTRXzDkIHiyJUIpf7ZX+0Oq1VfiNU7PngjQhAhwklRr5C9R+Xnn32Wc0tb+NUphabQrdfNJl9tjGoBc9za5N1LjX+ZeSPp9SiYKrT78yf/TGbqXWMO8kj4RmXQYje5v84ruZJXC0TLJ6o3gGy2EuiPQ4QudslpoLZYp8t4mP8OulK0ZIB648JF23WEgLRKtfT9ZceR7Tit2JMeZU8R1FjZs84QogYx3617yv5YaisK1qoo4Hnbkr6Os6z0VCaFhrcgHhbY4kAYFb5AUX5rTZjVw9g8ev5T8RvQ5Q6GgT3q6BJC7RpTQV9ETdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5k5Jz+LpDUEJIt7c1zipxWgKWO3/VeCnfXlqwqzUHwI=;
 b=JOrPcopGiTScyc8gV+4Ux/IvI087XRR3kn94DGmT2DWjkeQJCQ3Z+ZnGvt3P5gek73ldKSUweGaWxPX+W12nfcSnS+Xb9HWanVWwqTGruhXTSkvhg4Qwfhn+dSTYFv7zRkOmyVflOIq7jrntcNruRIBJaa9PzlW8Ovb2rE2n9f+51gMdsU5NHtbDr5z79ohDEv7fjLf1u+vAegtiGTSvDxP2NSFigGu57oVUyFhaPaobUG9UGVHTDZ2O2wFkUtADZolUDDHvVYsrhnEVka+HkiRlaMI0XM9iSh64xYx29sk0dvrUU560L9/WK/yN1HoKtA3lXrL0445w6DJSCAOw/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AM0PR06MB751761.eurprd06.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 09:34:09 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:34:09 +0000
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
Date: Thu, 17 Dec 2026 09:33:58 +0000
Subject: [PATCH v4 5/5] serial: max310x: do not mark queued data as sending
 during a reconfigure
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-max310x-tx-fixes-v4-5-5b2d46970586@vaisala.com>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
In-Reply-To: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hugo Villeneuve <hugo@hugovil.com>, 
 Tapio Reijonen <tapio.reijonen@vaisala.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797500044; l=7062;
 i=tapio.reijonen@vaisala.com; s=20250903; h=from:subject:message-id;
 bh=K4bcI+al8R8Cnw8q5fIBLwAiA6EyVB0wTUYC55A1NPg=;
 b=qVx+IQCBPZD8mR3eofux966sWXAaQ3aI3pIdOru9vkw1KDBzhktqJOTiGIPj9oE4kV7HYNuUO
 snVGGQmSSZqDTI4LFsKJHkwr9Fj6Aevbmm0zzdYYwgosj09UWAJsLK+
X-Developer-Key: i=tapio.reijonen@vaisala.com; a=ed25519;
 pk=jWBz3VD84WbWgfEgIqB5iFFiyVIHZr52zVBPOm7qiGo=
X-ClientProxiedBy: GVX0EPF0009E2E3.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::418) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AM0PR06MB751761:EE_
X-MS-PublicTrafficType: Email
client-request-id: b7eab216-7908-4899-848a-13bcb2b627b0
request-id: 639731e6-9532-4473-4f62-08df5c20e5ed
X-MS-Office365-Filtering-Correlation-Id: 639731e6-9532-4473-4f62-08df5c20e5ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|52116014|366016|11063799006|5023799004|56012099006|3023799007|22082099003|261009223027099003|18002099003|261022075727099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	wZhYteSBRSMibdQKafyxOM1a3+yU5DPeu6z+T8NvfPPnP/e3UO1SVGG3+dnCmjdajIBxQ7Jk7aDN00opNvRksGUgr8RqNJ8WuwidR34Ck/VuQbKom3hiK1xOM0PCCjF3HypHZyhuRMV3LY+lukh5n6XJjyp8ljVOedhKYBVlAZ9082FE0savYYweBLkKmTicwFOtzyD7djQUvcOFcYxlW6padTAqBlp6v4HXQEi0VVSB2sHUvnu5icLrt3YR4WP6MDQnx6CyFQd3QbjAgkERNVtL88HpQbbvH9IOBAK7gMMzWOE3rBeg2E8RWkJ6OOXVw/z+FDE1TE6Nsy1m0IYXIDAVRYbEJ198vZBQtKYw+QUqiWntNLv8WKJggDA+Hz+vdp2jUK18OLqSRXW2cDhGUb+aZi/4S1Bzi6DfThbN+xeF7z+mk549z8dG/sEOWtp27iTXYWX/GjogFCuspCn+HFfqpQacRzUNomf+zYuS5Oc3873ycQkZnaggG2VWXA7GvgtzWR2aVTzFJuTg7+HIQFvfSyopeJbyjGdns29rNXPnQH/379QQjOP7J/3yTPDvIsQph8PyXsBneMJzmUOGmUMA5CgBVPY+1kbBWKQvGOlBK2kGq8V/mtfh74I4VNeIHNwps3aYasZwyHB3D+TlywpEGBgSrAxeLtwNfqyUwus=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(52116014)(366016)(11063799006)(5023799004)(56012099006)(3023799007)(22082099003)(261009223027099003)(18002099003)(261022075727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0RWZ3ZnaCtUT1V2R1B4cEprZTRKN3lHQ0gvcHkwU0d1TXJ3NWRTT3NqTnVj?=
 =?utf-8?B?d2tRR0NTQm15bHFreDdVSlhkcFM5U0dvS2lOUzF5cDY2YnVkYnRDQzdWeXJQ?=
 =?utf-8?B?c042QU5mcUxYQWhQYjEwdUpIZ0pNQ3oyWEY2bytXOVlCN3RUbEtjZ3F0MEdQ?=
 =?utf-8?B?Y2hiY09oOWtid2Z1OU5xYlI5a3ErbjkrWm5PN25uZ1NCM04xYSs3ZUF3T2VT?=
 =?utf-8?B?elA0bm5ReGRsZEl0RmxyRk9KbnlZQVREWEdPL2dEZVBoU24vYzArbm1vY3ll?=
 =?utf-8?B?Q2s1VUxWY25DQjhvVmNMNEJFSFFmU010UHZCMVoydmoxS3J6eWJCVGx1TFda?=
 =?utf-8?B?NGMzM1NKVUs3M1l4cVd5TG5hUVBybTRmVVFvSFBGak1HaVRWZWlBelpncDhv?=
 =?utf-8?B?SWZSNU1MWks2dDVaVWtoSE1aOUw5eldUZVNBYVByQUdsVmJVME9FVlBKWnRE?=
 =?utf-8?B?RnozbUdlc1U5S0xibzVRWU1jMTFzVzU1SHR2WGNVYWdMM25ZejlLZWo3TFBx?=
 =?utf-8?B?cG41TlFkdGwzdWtCYnRSZGlqRUU4anBlZW15LzUrb1NwZVlkaVQ4TFkrMi9t?=
 =?utf-8?B?UWpWK3Bab2NtT0VYaDk3WGZVNk8ydnNCWlNsT3g4TFpFRk5SQ1pQek9ZMmJu?=
 =?utf-8?B?MHZsbUpWQWJNaWxoSXluOHV5NW01cjZSTC9XVjkxODJxb1NXVWlscmdkaGFM?=
 =?utf-8?B?cmlLTkg3NEJuUlMzWGxPM0VYTklzR0JGWXNzckRtMEtsM2FWQnJQdnNZVEU5?=
 =?utf-8?B?VHNsbnFicWpjUEt3Qk5XR3NhYTBEN3NXQjhiYzNiaDdKY0dpQkxaNlQ5WEdC?=
 =?utf-8?B?QkZ2SzBDZkVHSXIrUnUvWmplLzRPUXhNQyszendlVmpSbWIzYnJBeGJ0UExa?=
 =?utf-8?B?aU5LOFQ4am9GYVZQNVBTODZ3WTUrSE0zd2k4YlJQNnNOQXhjaWlGTyswU2FG?=
 =?utf-8?B?dVExc3hVV1hRV0FQRGpqWXV1d3FrMWg1Zk9uaEI1KzhkSTBNM2pwUnkxQzdH?=
 =?utf-8?B?VE9nbzVMM3duOFZDOFVZWmlxOE5MOEtFZlEvdFQycVJUSDB0NEhsWHFmWjVR?=
 =?utf-8?B?ZGtUbkUzKzV1dHJUK1pBVUJpdkp3dys2TGRlUllNKzF4SjN2MUZHM2YxL0dD?=
 =?utf-8?B?RUJqKys4S29mTUVQR0hSVHF6ZjU0elNCYVlXU3pBMlhMV1NzVDNrbDUrSXJv?=
 =?utf-8?B?anlGcTFIK2Y2Z0JQQWQzVm1aaExOMzZndHNNYk44R0Z1N1JoWElCN3pENzNq?=
 =?utf-8?B?bTB1RzZJSHp3YjZFRTdZY0lQeDkyM3YyRzFmc1ZFOXQ2My93M0MxVTNUYmVF?=
 =?utf-8?B?R2YzbXE0UUp1MVJQU2FLaWZ5WUVheTlwRHU4dGRqd2RjNitrYnRja0thQy8y?=
 =?utf-8?B?eHpBc2NEQXNQelpxQ3J5YkNlYW1xbndNZ3VCSWhBOVBuRFR5a0dhMFh1ZGpE?=
 =?utf-8?B?MW5rbmNQWW9JRHhya2dBTGZONi9lRW41Z1ZXSHVuVk9hblRkelZZeU5UVlVY?=
 =?utf-8?B?MjV3RDMrNktYOFF1VzdRQXlmOU5iSXIxdHhsODJsQ0VIS3B0ckxTQ1hRTG02?=
 =?utf-8?B?U2FFbXBQOXNRY3hSYUszNXh2NmhGZkczTnM4dXB5a0RxUjZ0V05yL2dTamQ4?=
 =?utf-8?B?Qi9nSXk0di8zcFhuM0J3TW9iRnFNNTI2cHk3ZmZlbGJXa0w5K0F0cm5ycEwy?=
 =?utf-8?B?WVViQXNEV0V2TmVDNCs4cis5UWpGWi9hamUwSmlZT0xFcGxvd3o3MEl5RmNU?=
 =?utf-8?B?VzE3SUVmZVN6MGZONU1pREdNdDVoK3phV2ZPcUFHL0NaTnlHVUhmak5PZXBz?=
 =?utf-8?B?WXkyK2xZT3JIeGs3cytjUjNVd1NhZm03eHUwcTFjRkZtMUxmc2t1REc3V0lo?=
 =?utf-8?B?cDR1WnhoMWQ3aElLU0hWZ1Zib0NjNGt0NnJsK0JRMmtRSDdycXFRbERIamhu?=
 =?utf-8?B?Q1EyVS9wRiswS1dEdGw0OGdncGJkc3hwWTFkYVA3STBwR0k1dTV4Unc4WXFJ?=
 =?utf-8?B?czNpUGt1NHkyalJuSnhzR1JtSzBGUTV0dW5rYlFZN1QrRlZUMEpUWERQbzZw?=
 =?utf-8?B?alNnOGI1TmpTUHhEWWtCdGZScU1Yck5YTFI5cE1nc004VExXNVoxYktPVWlS?=
 =?utf-8?B?YzUvT2pjY3JxanZ0OW04NndGZUJPZFU4ZlBnZkh2RkMzMjN2aE9idkFlM2hT?=
 =?utf-8?B?S3J5NUMwZ0pva1dyQmxDMStSSkdPYjkzMlo4YWJ1b0dpYlRReDkva1lQNzVz?=
 =?utf-8?B?dFUrMU1Iazl1TUdzOS8wUUNMQWNrQlpLb1pNRW56SzZTTW9SaWp5MStjYkVC?=
 =?utf-8?B?WVBWZXNMMlR4WmdJRlpBNlZYaVExQVhjWG1DYkc3d05iVzgzQWJHbGlEaG9s?=
 =?utf-8?Q?U9Xuk71lRAqNhh18=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 639731e6-9532-4473-4f62-08df5c20e5ed
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:34:07.6728
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6t7WMNW1SR+CWyUoznHhN3vSgT8ul4+Mibg+WZHf2kS7QeI5ktmyzr9ZZV1QTOqlrB1gwwjOgfMFXxj9eVaXOPDhnBzDEFQD546/TnsCkeU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR06MB751761

When a reconfigure moves a port to software-timed RS-485 RTS,
max310x_adopt_hw_tx() enters MAX310X_TX_SEND even if the chip FIFO is
empty and data only waits in the transmit queue. Until
max310x_restart_tx() starts the envelope, a TX-empty interrupt can
push that data without the before-send delay. If the queue is flushed
in between, the restart returns early and leaves the port in the send
state with RTS asserted.

Seen with a block written just before a TIOCSRS485 that moves the
port to software RTS and a second block written right behind it: the
second block was pushed without the delay in 428 of 3370 such
reconfigures, and in none of 4057 with the change.

Enter MAX310X_TX_SEND only for data in the chip, and hold queued data
in MAX310X_TX_WAIT_BEFORE_SEND until the restart starts the delay. Do
not adopt a queue that is stopped. When the restart finds nothing to
send, let an adopted envelope run out.

Drop the wait state when the port goes back to hardware RTS before
the held data has started; otherwise the next change to software RTS
asserts RTS on an idle line for one delay. Seen in each of 1465
rounds of TIOCSRS485, write, termios change and TIOCSRS485 without a
pause, and in none of 11700 with the change.

Four more changes in the same path, none of them provoked in the
tests: wait for a running transmit work before the takeover looks, so
that the data it is writing is in the chip by then, also when output
is stopped at that moment; read the queue before the chip FIFO and
under the port lock; write the wait state directly when a takeover is
restarted, as the RTS work reads the state without the lock; and call
max310x_restart_tx() at the end of a break as after the other
reconfigures.

Fixes: 33632215e1bb ("serial: max310x: drive RTS in software when hardware delays are too short")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261117-max310x-tx-fixes-v2-0-b395126fd23d%40vaisala.com?part=3
Closes: https://sashiko.dev/#/patchset/20261216-max310x-tx-fixes-v3-0-a4fd07b5a38c%40vaisala.com?part=5
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
---
 drivers/tty/serial/max310x.c | 60 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 52 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index d62ec3c3b4d116e78cf08157f4df646e5670c386..9e8ffbad82566d881ca472a6467257bcadccde5c 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1197,18 +1197,27 @@ static void max310x_set_mctrl(struct uart_port *port, unsigned int mctrl)
 /*
  * A reconfigure can move the port off the hardware RTS path while the chip's
  * auto-RTS still owns a transmission in flight; tx_state does not track
- * those. Take such a transfer over before auto-RTS is disabled: enter
- * MAX310X_TX_SEND, so the caller keeps RTS driven across the handover and
- * the normal drain path arms the after-send hold. Returns true when a
+ * those. Take such a transfer over before auto-RTS is disabled, so the
+ * caller keeps RTS driven across the handover. Data in the chip is in
+ * flight: enter MAX310X_TX_SEND and the normal drain path arms the
+ * after-send hold. Data that is only queued has not started: hold it in
+ * MAX310X_TX_WAIT_BEFORE_SEND, where the transmit work does not push it,
+ * until max310x_restart_tx() starts the delay. Returns true when a
  * transmission owns RTS - adopted here or started concurrently - and false
  * when the line is really idle.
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
@@ -1216,7 +1225,8 @@ static bool max310x_adopt_hw_tx(struct max310x_one *one)
 			return false;
 		if (READ_ONCE(one->tx_state) != MAX310X_TX_OFF)
 			return true;
-		WRITE_ONCE(one->tx_state, MAX310X_TX_SEND);
+		WRITE_ONCE(one->tx_state, chip_busy ?
+			   MAX310X_TX_SEND : MAX310X_TX_WAIT_BEFORE_SEND);
 		one->cancel_tx_delay_tmr = false;
 	}
 
@@ -1279,6 +1289,9 @@ static void max310x_set_rts_ctl_params(struct max310x_one *one)
 
 	if (port->rs485.flags & SER_RS485_ENABLED) {
 		if (sw_rts) {
+			/* Let a push that began before the path change end. */
+			flush_work(&one->tx_work);
+
 			/*
 			 * Only settle RTS at idle when no transmission owns it.
 			 * A reconfigure while one is in flight - rs_work runs
@@ -1350,18 +1363,42 @@ static void max310x_restart_tx(struct max310x_one *one, bool chip_tx_empty)
 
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
+		if (READ_ONCE(one->tx_state) == MAX310X_TX_WAIT_BEFORE_SEND)
+			schedule_work(&one->rts_work);
+		else if (READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
+			schedule_work(&one->tx_work);
 		return;
+	}
 
+	/* On the software path skip idle: rts_work reads the state unlocked. */
 	if (chip_tx_empty && READ_ONCE(one->tx_state) == MAX310X_TX_SEND)
-		WRITE_ONCE(one->tx_state, MAX310X_TX_OFF);
+		WRITE_ONCE(one->tx_state, READ_ONCE(one->sw_rts_during_tx) ?
+			   MAX310X_TX_WAIT_BEFORE_SEND : MAX310X_TX_OFF);
 	max310x_start_tx(port);
 }
 
 static void max310x_break_ctl(struct uart_port *port, int break_state)
 {
 	struct max310x_one *one = to_max310x_port(port);
+	unsigned long flags;
+	bool chip_tx_empty;
 
 	one->tx_break = break_state;
 
@@ -1400,6 +1437,13 @@ static void max310x_break_ctl(struct uart_port *port, int break_state)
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

