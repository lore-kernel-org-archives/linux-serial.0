Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796542809;
	b=F5NJ4Cl7U1JixatqSHFOM/sXvlCbq5pPmzGvCpVuaIH79ijWgxzPdMr8RX22oOCsGCN+
	 /FRY2Ny/6g+DWgqewK4zJe17THImOASXpK/2DMiXHJdc5vO/eOsszlMNxWLNf51Pcm1JD
	 A3GaJibNtV79jC+WYFxxwP8myqqts8jK4mQtmYTvcqBUuFtB9pV2zYqpr9YfhUjquW8h8
	 FGDF6FTSh1D3cdihy4mHDU5SDQDN57IUD88TYVgEh2cffpI2TyRMR+NBLpF28DXhswWhp
	 o50sR/qMibBUU3Yb8dHkUtgU9pdgIk47qP8Rh3HQ0QgVQunvhU4+BRVbV5Imrn3Jx0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542809;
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
	bh=AkoZglglKfwH6fgSOxSn/KZov7oc2pcn70QB4N112tI=;
	b=hsa/6kxPz8UL3VLeW6Ew0sbyRL5ayi5AkwLeLX7XlnihOsjGGu6pQYuTyYG1+pw5nh0j
	 kE2FOJxe5B/giBFMvsQJmU+Z3+IzCXWTSlLky616ZbGa5De0RhM1SrBqNKjkAjTGxLW6Q
	 FI7TgKE6oG1IlP9MhBEBwFrnm3S7xkJxqIRDlpsbS9QW2lOt+MVq9BqxXBnDMXiX9YXoH
	 QXARnDhgcpFRV6osMtEAj+8uyUt4OJnUGSSgeW9aNy3w50m+iTvTLSaa5jpCSWwhV3yh/
	 CEFVtajmbTi9rtKCQPbt6IwRKNRw1yROKgSZY4ema9lxcYZsBNTmfVH513Enmve/pug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=tgFS3sJG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.96
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022096.outbound.protection.outlook.com [52.101.66.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBDB606A31F;
	Sun,  6 Dec 2026 07:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=tgFS3sJG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TDuwMyAo/szsVynbBWVZgnjpcrUdmmKk8EUoLgE8ErjgKZQ6e764Z3ISAwDaQp+lamNRjYsSptRXa8BygYuzWhFCHsLgW0dltyZSF9ylbZ0m5NnxVa+twGW4a0EcH3G/XaBp1cky9SnLoaJI4z1Din5JJPlI/6z5JSfVQwLMHW5oNJbfqf2KO6vtrKt8tndvSHVrSb83O+OesuEzVRv7nVOOUUNcC3r5plnirxbQRtY6xH9HXLxeMCkenkiEHsb3jrnbHbclYkl/WYNQZPQUKy0Ay8ltslEkJClU+2eCXXZs22ILDfy+UZmAEruIFGVmaSMRk/zRqnPNQc1s5WKRrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AkoZglglKfwH6fgSOxSn/KZov7oc2pcn70QB4N112tI=;
 b=YVey90AiemTpHyBFF2npngetLp8dvJoHcJ1vmnV/agGGcA0kbF0qnWGHfBffkD7eIBJmqA9NrX0DeNPBGeRRYbj638L515rYTXTKcUmplG2dOvZGLNOCWSPMJ++YuToxXXdMmCKTtfQuxIM4cAXY8D1GsFddMzyzwLzeztzp/lUWsb9643RSl3fkrFf0v/269zxYYiag9QFcvMr2aL5Luoi0F7++7+1FkL0jKz9ZjZ23MxvOEbPjnb1pvUm5IKRPNEOdboCdIV4SsH56MnEm5Cw5BawAriwjzWFHMRx1nEVWdXAet2RX5mXuirImu7Jnvaqiu/osCpCbqzVrHkpeqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AkoZglglKfwH6fgSOxSn/KZov7oc2pcn70QB4N112tI=;
 b=tgFS3sJGeJH4BkGhPxMvETB1GSBp+82IZ6dUPhNC6bOGNcaAGHWVFWbiHA8XZYtYWXG64fbURKQVBoIf91i0ehJOmLAIMNJMU2aoArFj+BGxPIM1omaUlJ7miLVaDp1guhN6bxL81T5BRGC+XXUQ9nNxMDcSn2dPw4WJgoSUrn7Es4JRKxGMS3KyqamVvetOB7AxPkyvZJNokpaTYOnGzrxZzlG031EpqX1YdXX1441amuVWcXzZ2m3sZwXeQhgmbJmso1OvIGeUHUzQpdFKz1NYGJh2KVHO4P1bg/mVgl4cBU1MAqqcXVIaSzTXApWx/ki5mp75x3pQc9itQtCyMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by PR3PR06MB6681.eurprd06.prod.outlook.com with HTTP
 via P2P; Sun, 6 Dec 2026 07:40:00 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%5]) with mapi id 15.21.0662.004; Sun, 6 Dec 2026
 07:40:00 +0000
Message-ID: <d26bb148-d1ee-478d-bd30-e8e5c1cd51f2@vaisala.com>
Date: Sun, 6 Dec 2026 09:39:59 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] serial: max310x: simplify clock management with
 devm_clk_get_optional_enabled()
To: Hugo Villeneuve <hugo@hugovil.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
References: <20261202162824.34779-1-hugo@hugovil.com>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <20261202162824.34779-1-hugo@hugovil.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GVYP280CA0001.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:fa::20) To AMBPR06MB107719.eurprd06.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|PR3PR06MB6681:EE_
X-MS-PublicTrafficType: Email
client-request-id: efec3c2d-7d17-49d2-aebb-da61ea5f0813
request-id: ceacaa5e-d17a-4d85-91b7-08df536c222d
X-MS-Office365-Filtering-Correlation-Id: ceacaa5e-d17a-4d85-91b7-08df536c222d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wePIvbstPD4LgUcU5DophdXMTzx+ASqSiMA9DT+T0SWSvXiIxwOUhf7q/Ur9A1dYem7c94iejgI5hKH/BvYo+IZlF0s1uqyp+haQwrx+8Y+fgp6KFHEhtTdvgBXSkIEFz1gMx4yvc/rQbpulDWD6sUxgPXYNpP9r+tEh1Q1gt9iMPturUvCMxer6VREVgzExjLrHcHyW7pLTxApwjV2rOMftCvYAX/N88Vsan+4Kk7dsst3NJaxHhXuR8Kj7EJjQvmicKqezvGIjt84YBtHdpBjeoSGFk4rdChECRS3yY7syVpX5aigTu4+M7uOGNDhg5wfY+0A7t6pIEdm+FvNwWK1m/lpIk+UxlYVsj+Dy0484UwmsrF013Bmjl9ZchEMKs6WfABt/xYExT352iv0Qz1OOTjztHrfvuq7lRf8HghSDrquRhbrqeQ5bQUSXUKbAvyFpzH4sKL3E5BcUrX2wNP5UvacHewyl7TmapvQvqg7yZOggO2vxRTPlYwTKEcfZLFMgTYKdLiGL2HFHQ+Ul1HQ0Qb8an+H+9UOQWVA7PbXPv6Z7Cqcl3r6i+kMT6C5nioXhWo6Kk6hNX7sflS72QXR2bb2ZcdXxs79163vx3sEpovrD0hAjQfjyp0nJzLQASx+u0CZj5buD+YI9MyHa3BTYkbxrYqLmD5BaqIfXjoQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NDVuaWc3NytzRmdGYUM2SWpxZnJxRDVoeGxKWUlHaVMzRzY2YlQ3c21XNHJT?=
 =?utf-8?B?U0RvOWpaQnJUa3FhL2MzS2JvdHlUVlNyeWhCbUNCcGZEQVMreVdJZFBzc09v?=
 =?utf-8?B?SThsTTd2ckNma2NmMjNLWGtiSVdLUW1yZ3o5SUloWlllVmpRUFQ5Uzd6NnF0?=
 =?utf-8?B?V2hLTGtvMmhOMEpxWHdua1dGY0ZLcExOb3hjWXdYcGFobUdpc1dETnVZNG9Z?=
 =?utf-8?B?Sk1PT0QwN21vcnlURmgxaTBta0Z0NVFQemNMVU5tc3lucXlFOFBQVC9IQU16?=
 =?utf-8?B?dDJ4YnRBR3ZYOEhTOWYyV2JzcllBMUsvK3doQnJhdndWTDRhWXJIaVdpSlkz?=
 =?utf-8?B?UnRxN1kwWWdxYTJWdW1rVS9UV2h1NDlJc1dkM3BOOGxaWTZldmx1aVh5VTJ4?=
 =?utf-8?B?MWtxWFJNY0puKzh5aUgwbzFOTkJtUFZSc0VrS0VQMTRsc2l4dThiRWlVVDFx?=
 =?utf-8?B?NkNPN2o5eXpLMGh3T0hSaEdhU29ZV2VkWkNjbEVla2UzNjVUSkxYd0Zsb2FQ?=
 =?utf-8?B?dGxvZnk3WEh6a0wxNW05L1BDZFpDclpPc3lnczREeHd6bE0xaWFyZWt2c25Q?=
 =?utf-8?B?MHRNQTRGdTlNMkZSZFcxTlpUNjBOUzhON0FFNXpWRmZDODA1RnYrRkdZam9V?=
 =?utf-8?B?SEFuQ3ZIZC9hYUUvdlh5SmZ6SWxBNUczNU82MTRjcmp6cjErUU1ZcC9PM1Vj?=
 =?utf-8?B?U3pPRjBhNGRsa1hDV2RTRW8wYkNpT3NJY0RyZ2tudFBJTldUdUJJK3UxZGpH?=
 =?utf-8?B?MGlFMGNuUG53R2VjVS84OGV1UnFjREh3bTJYUkJsQUcybmlJVnRoc0ZpUGhU?=
 =?utf-8?B?NzN1UEVPSWVRQVNKM3NIdHJnMWRLQ0xZU0h5Z1dtU2JTRkZkUjhaS3dKQllG?=
 =?utf-8?B?MzYxMmg0TkVtQjMyb29vVHRjVDJkd1lPUW02YWNvQlRETE54L1V5U2t1QWJi?=
 =?utf-8?B?d0JCREM4a3J5elB4TkFmY2pwV0FvcHNHZlN5NUpob0F1dXRhbnhYbVMvanV5?=
 =?utf-8?B?RENsVzZqOUVUYmFIWnJVbFI0RE40KzFxR0hCQnZGZzMzVUNkTFBQaVZ2dWhH?=
 =?utf-8?B?WnRiL2VaUjFrT1l5a3FJWmRkMVZlcE9uNHkxck8vdXFta1ZhalU2SkRSKzZk?=
 =?utf-8?B?Mlh0aElwNG42RG1DM01kVnVVYkJJT0VDQThzaVZUekg4OWc3QVVqcDcvdG9a?=
 =?utf-8?B?ZU1wK2xiejkwenlQTUNOcXdmdzQwRmhyZ2dXVndFcElHVUl6eTNXOEs5RGV1?=
 =?utf-8?B?dElPM1pIbVozU21WaWc3UnJhSnFDMlNXY2EzczdaTldOTFArbnRNKzdkMDBO?=
 =?utf-8?B?dkwrR1JTaFM5eHNhY0p6dlZxaGhNM1hkeTRrWklWTjRucFl0SmgxOTNBczRW?=
 =?utf-8?B?b2ZrN3o5dVB4UnNGMU5kT3M1Tk00Uis5QkdRNTZYWm4vdUh4RTRQSy9KZUpw?=
 =?utf-8?B?NmtYMGZrUWlYMmVZS090cXRQUjBBNzU2VHRuRml4b1hjYWhHaUZWazVJMzJm?=
 =?utf-8?B?NjhqeHQ4VmI1bjFMQWxrQWgxa0E3U3V5K1ZFeFNoSUtyc1p5RmNPc1dpT21D?=
 =?utf-8?B?QVJaS2xqdXVlRzg3WmdSSjh3RmJ3Q2d5akZleElhTDJjVWpiSEgrRCtaaUlt?=
 =?utf-8?B?aERCSDRJcUp4ajVBSXY2eWJGcU41NytPaWZMbHVnWGRpWGhERS9JZ2RrZVQ2?=
 =?utf-8?B?YUdsUWhYcDRibkpjV3ZDazM2S3NmWTdleGVsVytqYVJBR29sMzlYMkV5Tms3?=
 =?utf-8?B?M2NxL21CelBBTjRXWkIwbG9MUFRId3JVMGUvUGVUUXRLVDJUUE44aE53WVhW?=
 =?utf-8?B?Skg5eXQxVU84REM3WEhYSlgzSFQyYjFFZXRHa204NjRtbzhCbUtjZDVvMXRP?=
 =?utf-8?B?RDF5U3dOS2VOaTRvZ1FONTQwN2pXbGxRaFRHK21jRnUvV2EzNUNMeHRWVWpW?=
 =?utf-8?B?c2l5TzZuT3Z3dHFxaUJTVm1PMnpYcldFajJBWW1oODUydUF6dHZkYVhwZUta?=
 =?utf-8?B?YkZhaWNXUW10MzQrWnJqaFdDNDc2Z2I2QmpFWGljdTJlcEVFZ1lQNDYxVytr?=
 =?utf-8?B?MDZEcDRNcXZIQ2srSXJRL0Z6SFhsOEpVK1hCQVgwTkZoRnhzWm9NVktxbm5X?=
 =?utf-8?B?UnRXQlFqMlNaTW91L3B2WkFGQjU2T3pYbTZRQTVsRk9nWmh2M01kd0tacVU1?=
 =?utf-8?B?Skc1dEdkanFrb3VRVUtJQzZuVlg1RDFJUXlyVnFBMmNXUmp6amQwOVVtWHFp?=
 =?utf-8?B?SElaUThqb0h6VmpwVTVrRHFYME5WS3k0QWNwSVlhMkhnaEY4bkloeUVRaHZR?=
 =?utf-8?B?bjExdFA5QVZlQ0NQTWF4TTE5K2MvcTcyRldYZEpKbGFoeENhZ2RKdEsraTlq?=
 =?utf-8?Q?wT3b/bBCptJKrIDw=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ceacaa5e-d17a-4d85-91b7-08df536c222d
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 07:40:00.5753
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bkk7m3lxj4vRIpdcmbgCtpLktPdLE1jN2WEpCJ0kOxzZcXEbBlm0pdXOnO2MGyYFyrCNFsFu2WHSnaCfp+kfHJDigRY97wz2m/5UhCer8UE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR06MB6681

On 12/2/26 18:28, Hugo Villeneuve wrote:
> -out_clk:
> -	clk_disable_unprepare(s->clk);
> -
>  	return ret;
>  }

Hi Hugo,

This overlaps with patches of mine that are on the list, so two notes.

The use-after-free in max310x_remove() that the Sashiko reply to this
patch points at is what patch 1/3 of this series fixes:

  [PATCH 0/3] serial: max310x: teardown ordering and CTS locking fixes
  <20261120-max310x-teardown-fixes-v1-0-eb52c8b612df@vaisala.com>

Patches 1/3 and 2/3 of it change the same lines as this patch: the end
of max310x_remove() and the error exits of max310x_probe(), where 2/3
sends the exits that come before any port is registered to out_clk.
Patch 1/7 of

  [PATCH 0/7] serial: core: Power the line transceiver with the port
  <20261111-serial-transceiver-supply-v1-0-40bad0f912f2@vaisala.com>

adds two more jumps to out_clk. It applies on top of this patch, but
does not build then, as the label is gone.

With the clock managed by devm those jumps become plain returns, so
the rebase is small in either order. If this patch is applied first I
rebase both series on it.

The change itself looks right to me: the clock is now released by
devres after remove() has returned, and after the gpiochip and the
interrupt, which were requested later in probe.

Reviewed-by: Tapio Reijonen <tapio.reijonen@vaisala.com>

If you have time to look at the teardown series, a review would be
very welcome.

Best regards,
Tapio
