Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=44.210.169.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796189074;
	b=Qv4WQgkVnkuzVd+9JpPPaQ0Ird6k6hIP0EDgyNMbKjq4YDysWegP1PYNgxTr9U3LRhdr
	 4PFZIJ2afGzYodv3RopJ9yu4Gx3+srwiqhILOjN/ZlJuHJCrZf1fkHHjtVTa2yDll4RWz
	 xzLH/KAm7hVAYp06uMJM0AFL/cJyb5rExfXhukl00dFF8W+g0emCngRh3INcEkyh4yfSF
	 sO5yMO68kou8IDhmsLqnlkt+R1AZ24Xz/M9Z6Mmd2qnlh6HReAL8VtkocklC1RmpnPrtt
	 +gQs+DC9A6/NTjvXt32EqA5WDGH616Ufv2p+4ZTCceqBv4358neAw5eUbtpu1y3Tbww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189074;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=JFvbBlGvt/HLwXYFBhbofgAuY2ZgVQKGaVGmPPz5CRY=;
	b=PFu5Ni6V+dMZ5/GJrRdQ2DJ47xNEFnF8c4fVT2fTx3abIa/2cCCoV+aqOPeGydXT4mtC
	 aQHYhMY0cMQBMwXShK7UAz+ohAiyZzacpIz4iyWfoZFeF4TveXG40FpsdtBxB3I1qjIr/
	 xMyiAPCxWiRPtHUy5CZFbIECgJ2Rahl8MOewMAQhDVOhJQ2YFwQ42q/nR6ghibz8cuHWN
	 bU/89S+Tedl+86pOWz+a7MHoX7wPaOUCfPQqsxrLrDrqxOLoh7I8f6F4QFDW70POU1Cfj
	 6zsWlUpOYiWNT42friwZMz7M0Oex7haHHWxcAAA5TKxh53PXP0ZeFzlEghd1JyA5Yew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jICXyTQR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=44.210.169.44
Received: from iad-out-015.esa.us-east-1.outbound.mail-perimeter.amazon.com (iad-out-015.esa.us-east-1.outbound.mail-perimeter.amazon.com [44.210.169.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AE8606A31A;
	Wed,  2 Dec 2026 05:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jICXyTQR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796189073; x=1827725073;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JFvbBlGvt/HLwXYFBhbofgAuY2ZgVQKGaVGmPPz5CRY=;
  b=jICXyTQRdCMykVo6469H3BrCcwa3cS+mBih/M9Y6L47wV15GxjgiDhqZ
   5CqimuCryJn4zo5m559/ZvhY4Pk7bpwFQPmEtHMWYidK/DPYmdJeD/0Vr
   d6U6BRTkcsBhrMTsEYECxgxnOgF9fT+9xwxTzFOAU7xIiVQf6q1pIrHCQ
   SZ830pydltbCYBpaoPGwt016P9imE6k+embvPrC6u9p9HofF8fiIrM/F5
   1rLhpZBc60UUqWq5Yoqf8wd1Xqs+3QFFREGkDtkgETosMT3p60T6f0WIc
   XLPBT/b8jkWqXVqiqtbkiF+5wpJoT3FiOUio6i2MJVXi2RAZXdrh6Zu9k
   A==;
X-CSE-ConnectionGUID: h/E7YTwMT+eTM9kmwvLl0A==
X-CSE-MsgGUID: 9Qu7XNcRQzK5a+cwG5dGbQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="32835182"
Received: from ip-10-4-13-79.ec2.internal (HELO smtpout.naws.us-east-1.prod.farcaster.email.amazon.dev) ([10.4.13.79])
  by internal-iad-out-015.esa.us-east-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:24:29 +0000
Received: from EX19MTAUEB001.ant.amazon.com [72.21.198.67:1426]
 by smtpin.naws.us-east-1.prod.farcaster.email.amazon.dev [10.0.44.135:2525] with esmtp (Farcaster)
 id 29d9a634-4858-4238-82c6-aae7ad3d7fba; Wed, 2 Dec 2026 05:24:29 +0000 (UTC)
X-Farcaster-Flow-ID: 29d9a634-4858-4238-82c6-aae7ad3d7fba
Received: from EX19EXOUEC001.ant.amazon.com (10.252.135.173) by
 EX19MTAUEB001.ant.amazon.com (10.252.135.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 2 Dec 2026 05:24:29 +0000
Received: from EX19EXOUEC002.ant.amazon.com (10.252.135.179) by
 EX19EXOUEC001.ant.amazon.com (10.252.135.173) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 2 Dec 2026 05:24:29 +0000
Received: from DM5PR08CU004.outbound.protection.outlook.com (10.252.135.199)
 by EX19EXOUEC002.ant.amazon.com (10.252.135.179) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Wed, 2 Dec 2026 05:24:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PbZijlDOduVxlHwj8v1IgER+0gkXkXh8XQgtgf1qBmxEVbGuN+1zhEE+OXVaAi3sTDIaHtEYTQKHB3KddYAESE8uPWpO16Ox9KN/E/MqlhCrbLxPSD8vYSOtG1pu0Eqmwy3zPciPZNKG6ndRoh45fOBbkqxfVSKS0BCKTEyTx0oHwjR0YJ/uF7My82ixNdfnOAIDdXr8wy82Yzt3hm3J4786X1ox2Ndgfq603ynXiUfLt62XW4l7QL6dZTMCboQEKOiTSRhP+dPHqYDlBCwkuH5Dk0zf3fEQEY67oA5hsX541coDX9UDfJPfbgDBlqsaIOc1lklLOWe6OB248sAofA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JFvbBlGvt/HLwXYFBhbofgAuY2ZgVQKGaVGmPPz5CRY=;
 b=yxirhVSU6TzS4FijWN6XjHpWB7nAiPgeJ0W6j5AJEN0cpwLE5uaUrRL04vG/h+s1D8bN3992TWak1BcSjglclHqdxz3bBdEWZ54GJKctxWuW/72+gcT09sIam/qAPl4HcGJlxTFYoVLg8Oo11btB+BqUtGLPjRjYqoNsGHM5bghDF7gLnAJ6WykAixYat9voR1CEUiqD7O4ZitIkVRVqgeXdpbBqHiLJyo72uJUf5Ot6uAxe6SnxT2I6PeZGurABFxZ8eivHIq6l+kFQkw0Gf8nUGp7i5TrmRFC0voJBpLywBe/9s+N78qLOuQdh9s3BbBiAYoqzQF2h9+Q48R4CJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from BY3PR18MB4722.namprd18.prod.outlook.com (2603:10b6:a03:3c9::19)
 by DS3PR18MB553148.namprd18.prod.outlook.com (2603:10b6:8:43e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:24:26 +0000
Received: from BY3PR18MB4722.namprd18.prod.outlook.com
 ([fe80::e307:5f61:2694:b219]) by BY3PR18MB4722.namprd18.prod.outlook.com
 ([fe80::e307:5f61:2694:b219%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:24:26 +0000
From: "Farber, Eliav" <farbere@amazon.com>
To: John Ogness <john.ogness@linutronix.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
CC: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>, "printk@lists.linux.dev"
	<printk@lists.linux.dev>, "linux-serial@vger.kernel.org"
	<linux-serial@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] serial: core: Don't spin for nbcon ownership with the
 port lock held
Thread-Topic: [PATCH] serial: core: Don't spin for nbcon ownership with the
 port lock held
Thread-Index: AQHdgh1lHJBF0dvwyES05XN+Ybna7A==
Date: Wed, 2 Dec 2026 05:24:26 +0000
Message-ID: <BY3PR18MB472263F7CCC5816927BC856AC64C2@BY3PR18MB4722.namprd18.prod.outlook.com>
References: <20261130155133.37435-1-farbere@amazon.com>
 <87zeuq1b6j.fsf@jogness.linutronix.de>
 <20261201145819.10941-1-farbere@amazon.com>
 <87ld696k2d.fsf@jogness.linutronix.de>
In-Reply-To: <87ld696k2d.fsf@jogness.linutronix.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY3PR18MB4722:EE_|DS3PR18MB553148:EE_
x-ms-office365-filtering-correlation-id: f6dbe7da-3f2c-4341-e647-08df50348871
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|3023799007|22082099003|18002099003|56012099006|10067099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: baxG4WT3C9Qph4AKA5QBqct3LKETslJTy6X+ZKG7ZGhKenePG5tkMjQ+MOc5yWdGvTyBPyZM4X7rd8MfDeXaiOFgssyb9nwrYH1C4OeykmgST8XDLKOgObUfLLM1/QB7hIsVGuzlRf5eXs09r9H7B0E52XqrL/3o526i5PMFGyF/LQAfrpp7m9w94pAwDwsXuuLuD0soSghcvAfCwvx8iVibIMofd2r1WmkyHPbMjZO+FWof7XwnjsIac7UJvJyC9vjDYTSQprct+LOGVq2sr4XI8WQk1GkwEEupiNy4vxGP+Unb1+ejkRAltNoTEyFS/5pMRRRl+BUf2JCz9tHR29A7mBwj6rvSQ4M9uvndd9uuH0XjcDj99yvanUWzo/3wME+kVsCC6m2RRjjxpPTsm0DTU7zETSOmCvFPu2Pg31yEERfuwS0Gsxe8J+ONSadXz7i+I5Rx0/C+VW61MBTlKksG8t+NSqOZWuVsYfjF3lKAMTUTIDlip9FRAYJ8F0q0RHXBO+hBEd4lujnlEepjtBiHcLd/6oFXHI3CrUrfXnBYoqUN1AbkcdXIFW2TPn0Ut2HhfbHNhDdXEg3YWBh1lnZATFxufZMsxfqR/OSdzZcBa2B8upFMYbePpw1rBW8LEGJbPoJInBCeC1ikt5m3nzNjD0fnHQfqcEZvqlOJMzGUiGalkRv8ptcuZwMvqQ1pXNPXbsPMxlw4+T2Hp0wc6K1EVfwF6W1C6/8e8BVnzwc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY3PR18MB4722.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?DzrHR8olUmkdhw/j9F7jsbWVD20eh+iPFo9ojStBBpyIC+LG9Kve+iBVesoU?=
 =?us-ascii?Q?UfBjCZywvh9rssw/4ZFoaHDTBPQFHcoZq6SHoKfu55a+jEz3gd0eFNNJDRzn?=
 =?us-ascii?Q?5LnQ9ctIbTfZWJ+N0ohbCIHqH5o2zaMMmBmoCUL2FPAPUxaLwL4RGO3hLbRw?=
 =?us-ascii?Q?tWxPYMqUvduQ1Hg/ZJIVpSqDffO1B3TsAHIWMRwUWG9VY/yrjZbxJDG2XjXS?=
 =?us-ascii?Q?0n6trXqR5MgBXMqoYUW9eVLgf3D1Ga7nszm+QhDHnWZi+gu2urTS3UzednC5?=
 =?us-ascii?Q?4V/gyciE6+M853Op8Qqvd8pZXg6PvnHI59DoWWCLM3T5E7TiS80v80xrhoFV?=
 =?us-ascii?Q?g66+HGBi7o+N+G4vuQu7LETRNCTQnYV76FeCYthAv7wXx8ZzQDBTCDDfhFN7?=
 =?us-ascii?Q?JXKSjctM+dAnwa/sO0EkBvzTjN97fCkknqA96SAWsxWgLVKCPMzpIKqQJWdy?=
 =?us-ascii?Q?ASFY2pYFdsmdLBemNZ46oifbOpEC/VbGN5oTvNDT77FnJPYaXjvuPn5Of6WD?=
 =?us-ascii?Q?W3bQp2rz+3VFuUPmgxVEyGGY0C6Ubd3zF2d0JWwU/NSIbcihbWuEQs8Y5jG1?=
 =?us-ascii?Q?IPV5xnOu4lVihLNbdcyo00KU8thO325Dny8SeF2t++8K9YgL5SI/tmi/BGHh?=
 =?us-ascii?Q?qcWDr6+jC41DvArufSmWaUJ+5BjRRRnXUfIhsvCsvjw41U+XuldXgAFU/YTl?=
 =?us-ascii?Q?MZOlXqUSHtJ+NANyv8hMaB83zBdytZ8d0BgH9Cb+wEvpJvyP8U/9rNPdMX+P?=
 =?us-ascii?Q?dcCNHt7sZ2qGgihlsFb7knmHTuTTa0QPxWJvw1U4JjUu8OaGv4q7odgn+pdC?=
 =?us-ascii?Q?inWFj2QYr0RRfaSu8wrfRjE3JV5571t1khrJtrWzC29MADOJe3iQ43OGszeK?=
 =?us-ascii?Q?TzwB29VWLgZk2tFo/fVqYMO/vF6+KuuiJ7ljq0/bn78acoCq00peg0kWJe5y?=
 =?us-ascii?Q?S8ySQtOFPpQP2aHfIYiWWBTVckdgKFxLVmdlHD6a11tjzUG2r9SejyrfdR6U?=
 =?us-ascii?Q?t5s4DxJ4JTy3CSG+fXNFLW6BtKyL3jJnj46RTYqlxt15W+tlrojwi6FyldQv?=
 =?us-ascii?Q?Kcw+gwrBpWGXm77j59nvsQkKROGNJWkettoCa1naqYTEEUSN1xVzxgIHLKPo?=
 =?us-ascii?Q?g+uC3m4F40l7787Y/72oEVIegm6eT8wEj7RryBPFB12ouMvwc2ykkC9V7eka?=
 =?us-ascii?Q?xfqtAk9Y4ZmNCK5miPvZrP+Z9d6GB6Q648kexaF3uisQJ5whQ9le2vcYV0MX?=
 =?us-ascii?Q?k9iNkp7ujyB5rmB9ofK3LXFFLAneasRqG7coqZ5B/8aGcmcuR4jJRaaRhlIW?=
 =?us-ascii?Q?LyFnhVlS8Ks/7IVU5Tq7A3K4Ms9iUhPe7LniWrC8DmqnpSncsrdd6N7fvg/4?=
 =?us-ascii?Q?i9lYk08z5sPF1y9S70lm3Ca2bmAA30xhzY9tO/JDBJc4SZR2oKxYio4xLVrL?=
 =?us-ascii?Q?Fi7yS7/APhpFZ0mIQ0ACRlXkTDDn0rxp2A4kk9/RyGrY6XKcjsffHjLUY2A0?=
 =?us-ascii?Q?pLmzP6AMgtO/Hz6iqnKDHLhwncIWRfIhuLKYmcEzRKVN2CCAhO3S6pUr8DqA?=
 =?us-ascii?Q?ADxreSBqHpAlvszPJb263Vl2iIlMfyNG9YxJt1Wi31eZkjkucortH271s88H?=
 =?us-ascii?Q?h93vGlSf0N/hjZ85V8AB6AM5ZsYXhB7QjNtec3KrA3PQmo2y9ceg1C7uHful?=
 =?us-ascii?Q?ji2HsHwCQ+pMfafNUCKR/YT4nj5bdzEEKZD5v/GaCXMeiPZF?=
Content-Type: text/plain; charset="us-ascii"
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
X-Exchange-RoutingPolicyChecked: BLafPArria0WcguyqK1pq7NOwTt7lSKE+52Dk0Fr7s4uOXcT+PpbjkNq+0xJE010gHJJE2fk2gYk0y4+B5qQvI95EiHAG/s6cL4M1BCkSIgPG0+UZgAnZt/oi8tWt4a902AumlQAkKdIvblBgYnSSmEcvCSOb2/tuzO1XM+ZQk8Oh5xpBmjD6bVigXDmzTw5DlQ7FE+ENlm+20+VIwyBCuW8/fLBkbASPFsO5yytIOp3Z+72mAPIdOz91P/dYDwoqGtLLLcGHoMvJ0Qv+x5gaoiaBVmEAb5xb5Jxu6lvz9Mog+U+Ebrh8lWli1FI4buSM1vikas/AS9UABcbxshY3Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY3PR18MB4722.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6dbe7da-3f2c-4341-e647-08df50348871
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 05:24:26.7370
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LYO85hJJdtv6irNTfjsB1FalH51aaR46b5GyvJIPmaP48Zd4H6YM0gh0Mw3vKot6fmpIraEK4+7YN7OAPjgA+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR18MB553148
X-OriginatorOrg: amazon.com

On 2026-12-01, John Ogness <john.ogness@linutronix.de> wrote:
> Thanks for working out the details. My suggestion was a really bad
> one. We do not want to convert spinlocks into busy-wait trylocks, even
> for the nbcon case.
>
> Your original version looks good. Sorry for the noise.

No noise. Thanks for the review.

Would you like me to send a v2 that fixes the commit log per your
comments, with your Reviewed-by added? The diff is identical to v1.

  uart_port_lock() and its variants take the port lock and then spin until
  they own the nbcon console context, which synchronizes port->lock users
  against the write_atomic() callback. During a panic on another CPU the
  only acquire still allowed is a reacquire by the context that lost
  ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
  during panic"). The wrapper's acquire is not one, so it is always
  refused and the spin never ends.

  A panic on another CPU only has to land between taking the port lock and
  acquiring ownership. The CPU is then left holding the port lock, and in
  the _irq and _irqsave cases with interrupts disabled, so it stops
  answering the stop IPI from panic(). Triggering a panic from a shell on
  the serial console reproduces this: a CPU enters the wrapper while the
  tty is transmitting and never leaves it. On an 8250 console the panic
  output slows to tens of milliseconds per character and never reaches the
  reboot.

  ...

Eliav
