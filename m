Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316233;
	b=a2zn9KshlukfM/PFuCWn24DsVS+P2vN+0d5zFk6/uwNnlzwkE6a1es4ITh33kB1VtYFk
	 VW73DPneaN7E+/lhnWlE8pH6TXJM/HiLXklQk/K9l16VDC0zI6aECs/Z70s/WAp/Wxfkp
	 /a2D9ZJYfSFKmkIlXIw0KyMcv+GAUBKwCkW7pADYVonPLR8O8osB5tWzRfuejhGjTvl+q
	 8L/jgtuzkWncfYkEQZBd9iJCwtarF9GLbsSVGt/xI5XbhpAO2MP90rrlp4qC8YgIR+3XN
	 ZE8N48Of+dKGmDqK13dz449uKLP8tESxdWbtXg2KFgyoKH6TfmRxKLLHrAl+04RtOjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316233;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MmLoMXFGxyL4yEKZFnbtC3GWiCa049G58r5XdVdCh/g=;
	b=3GVED7RHqgd+OE45qmCyI36S3HYPxe7IqSECRrHa4Fr7AmeoddX8nBrwDlQPQYmHPNog
	 FN9mpVZV6LcQ7vN8ZiBjzMJkBCvxniLIkNlIZODE+n2J/QHOTQORSzZV34RNNHvjRHcON
	 FeK/m8Zv9mt3nbMzNfnV/eFlLY3ChpcFeqH9VbN9axLjUrYcaH7sDwOEMH5vrwPig77RS
	 MThV9/6r2SsvRJLPp47pGO4NX0cr+rLQewfNQiLrifwWGrvY6WH8i+LJP6u+pfGqmg+IN
	 5XkhquTLOM8KsusvMHEAS+WiD2U6T8r2BgljuLxgxEj7TRG71qTLp/Ap5Qq+38EAMuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tesla.com;
	spf=pass smtp.mailfrom=tesla.com;
	dkim=pass header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=ZwbxigVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012070.outbound.protection.outlook.com [40.107.200.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6A4606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 06:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tesla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tesla.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=ZwbxigVN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vec0GI0ZtGuGG25R/DuBGRZev2ovBnc6n81g48rzTtYJxIfXF9pe5uQRkNCHij5NfLfiC3s9MMkAauhM1w9Mgvsh/Dqyaxj5uGjyzS00H/NTsf2KQinPht/pArvvMlDfIgx/kmtuKRStPRk8RLtXTkHDoW0r1wkWU3SwWKocHB0EZyirNk0OFwKbQGugNpTFE7Srz7cCW6L40oBKmYnlA8ND77b0R111CAUw7hjDBk9AFYT3/7ofgo3EfyasuskbdKakpEZgwsWxaSQapzHg6gUuo7O4zwfeTcEOJMPfElvFFKso1bwlIfFkf6Q8mjs+TXsucQQZFC5VC3iBKjdU+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MmLoMXFGxyL4yEKZFnbtC3GWiCa049G58r5XdVdCh/g=;
 b=w5nc8vgfbAroh8GMc+EljCNUqDRJXlSoq81GFiWaGE+RAUwPbjJLAFybCbO0n4x56oGvsXhR3pwxE333+vmqlwL2e7qtD+gM0+MY9L4La5mlp3aagxAZniuVNKi0jnctk5/WaIZ5+sHF9p7X9M2YxKsogzsbLTWyNw5H8g8NlN8mXyX5R8NWRudFxyXkOTIQR8lJG099ZRT7LapDQdDFDXTRCGb0TjiQjLWRIKrRcTIM3xU2lj8xb6sbv6tS2Cxx3Ouh5vnFbWEmjfrRx4jIpfJfNBgt7zRVKWKKVvyK73M8iOOhTbNIKj3mzDNDp6dxOTYttQyo0geNfTK7pvI+OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tesla.com; dmarc=pass action=none header.from=tesla.com;
 dkim=pass header.d=tesla.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tesla.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MmLoMXFGxyL4yEKZFnbtC3GWiCa049G58r5XdVdCh/g=;
 b=ZwbxigVNR4+Zc+uzdGY3mW9PQJokGTbwNJDU5M9/YmelESfKhKliEa6Oa3xvKKzVYkLI4CMJouBunLlFvlX34dr/ioIFMqr2REavDmBMHYHv7s2GJjHGh5NfGG6U4r4mk4tZCksGrB8XLv5lkY02yW+mQNcgFqrWjgGnMB9E9Yo=
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 (2603:10b6:40f:fc02::706) by CH3PR16MB5898.namprd16.prod.outlook.com
 (2603:10b6:610:1b3::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 06:30:29 +0000
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce]) by BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce%8]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 06:30:27 +0000
From: Charlie Jenkins <charjenkins@tesla.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>
Subject: Re: [PATCH] tty: serial: samsung: Use clk_is_match() in set_termios()
Thread-Topic: [PATCH] tty: serial: samsung: Use clk_is_match() in
 set_termios()
Thread-Index: AQHdjEn4j8WBbdycLE63QMfjYIeOH7ddfnCA//+ea4A=
Date: Tue, 15 Dec 2026 06:30:27 +0000
Message-ID: <D62DBA7A-15E5-4B42-93AB-B353DA00D3DE@tesla.com>
References: <20261214-samsung_tty_enable-v1-1-f361f7a27ad7@tesla.com>
 <sashiko-outbox-269971@kernel.org>
In-Reply-To: <sashiko-outbox-269971@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tesla.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PPF175DB1016:EE_|CH3PR16MB5898:EE_
x-ms-office365-filtering-correlation-id: 0219d663-a4d5-453b-40d3-08df5a74e8b2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261021133027099003|261021135927099003|261022115727099003|261021130227099003|261022105027099003|261022075727099003|261026135527099003|261026130827099003|261026121527099003|261022113327099003|261026140227099003|4143699003|11063799006|261021121427099003|4133799003;
x-microsoft-antispam-message-info:
 /xsL+iYIuYUADltcGPTA0MwHWWnXeYKzXsZU/K4sSXg85IsFqSr2t1vS+K/PD77YknYi0ZY2NtCj9FibIkA1ZV16cC10wc9U+zSs6ndsDYEH0NVw88I5+Py/nJJla5pTdrPtMkwmMKJCxyQtoU7aRK9ReLBlsUtPdOcOrsCp/p8nzVkT3uCjRtEC/7IaU3QZBoIRghxSyh8RAfhv3sDAcLcOLFr4suGQSHovUypV0pQGo6QXrTFNqf5Q/v5TG3f9gTrTA4q8YRDpUF9VZ5sC00sNZNah8FyJfc1u5KUgNdYx7E9EJkiat1SCOvUGFlpf2fPusQ3jle7q7A+2VhBn5gGMkVtywsDmS8d1TyTt42+mEv0DruU7P3sENQQRlsMUU7dhUNCKMp6jTOZs1kT/3coQEnnHF2KaK6pdVgvuFZPK/aCzVbGqq30/P8LmViP+1fM5TY2/4wAAzVWzc5AR3J6/SEKurB4j+aV9Mdvl2/jCRMhwk4TLvHCkB8rBYMSVtRFeOludjL05ThPDsF0dGXs/yev9FWeNXRFgW3gsYuFu85dMR17yFEY2izq0e6ZMURvz4cCVZfVqpA+X0qJijf4wIVix4E1lpRvOzDU9OrzluMVa3hhfNkmQIZdY9JiYG1Fr/e4UCgrykp7ECZtQDvVx9IflnZQ85BSkA9H6km8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PPF175DB1016.namprd16.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021133027099003)(261021135927099003)(261022115727099003)(261021130227099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026130827099003)(261026121527099003)(261022113327099003)(261026140227099003)(4143699003)(11063799006)(261021121427099003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UGpMTFZNSEl0clFKOTdPVXliU0dWRk1JU1I5Wk1tRmNuWHh5M1VIaHRxaXFM?=
 =?utf-8?B?bUx5RTRoU2NEaE05TndDUno0ajlKMVJOc2JJb3JtaEVHVlFPSXVXQjBCaUR1?=
 =?utf-8?B?OXd2cEcyVldhOUVNOC95ZWVlWkRsWTlsVjRZbXpadXpxcHZmclc5WXVYTVNm?=
 =?utf-8?B?QWlmVkxBVXVrR1BBdEw2QVRUYUFscjZQUmVzQnV3ckNFaThsMU5GMW5sa2Nn?=
 =?utf-8?B?WDNnKyswbWF0Umg2WHBXeU9ZR2hGZDZSSnovVnQxYytFbEZvcmV2a0dEK3Zn?=
 =?utf-8?B?ZFNWeldFWTNqQUQ5L0tnMk1BOXpad1NlTUllVXFJRy9tREg2UDljZzZhZGJL?=
 =?utf-8?B?WnRhWTZjaVd1emhjL1ZlL1BMREZQKzFGVUhwSkxqdDZtWGVlWXFYZm5qUTR2?=
 =?utf-8?B?TEhGaGc0SG9VajJTd2ZabWMxOUxnNjRlNjhKQkJGZXFyTy9CaXVOZnZjSU5F?=
 =?utf-8?B?R2xKekVLbk5IU3k2YWtxZGRCSjNFWk9jWVp0STI2Q0V5ZldZb2RrMTV2TW01?=
 =?utf-8?B?WDhnY0RsOWxOUWRGVjFSWHI0cElvUEI3K3pGTXhIMENkY2cxU3dnK2dUZW9S?=
 =?utf-8?B?WmFMUFFUd1doQzlzM0NjcnVrbEVmUXM4ZXkzOUZJeEtpSDF4YkNuK29XR1hX?=
 =?utf-8?B?Y3k2V3B5ai85WnJPS0cvQUFzbytHVFNuelNTTm84UG8wRTRhdnRNK1RNaVpj?=
 =?utf-8?B?cXRocmdBU011Q3Y5cnRUc04rNXltQVJCTmwwN2laZXdWT0h5Ry9yQlIrYk51?=
 =?utf-8?B?azdaWXlTMjJRdWovUU41OTNEZ0pXdWpjRllqUStUdnNhU3JJVzV3eHlsUUhp?=
 =?utf-8?B?NE1tR2Y5RGpPbkw3RU9samxGQ0RtSkQrQ1hOT2J2UXN0clBqUnBqTzE0dmta?=
 =?utf-8?B?d1hmck5XdVlxcnRFRHMvRCtwdjVyZk1TbjZYU3diQlFwcVhtalc0elhGUG0z?=
 =?utf-8?B?VGpTeEo1UFBTWGx4cUFUL1MxaC9DYzlYRkxycFVjdmxUYS9QUmIzUlpvbkF2?=
 =?utf-8?B?Y0h6cm90THlnM1NseWwvRElKbDR3bDlwVXlSbU1HV2s2NDZQbytNVEg5Z1Nj?=
 =?utf-8?B?RnZMaSs2ZjFLeTRQN2FKSm16VDlHb0NFVzRIWmRROXEwQ3Y5ck5kbUcwRzlw?=
 =?utf-8?B?VC9ST0xvK3NaSHQ1bEZRTjB6VGlMM1NZK0ZxWUZaSmtlWFVzTWd3SjUrK1ov?=
 =?utf-8?B?UldBVzQrTXJ3MEl2UTVlSTE1T1Z0SEZzdHdPbEZJaEw5djlhUWl2SmhzMDZU?=
 =?utf-8?B?V0E3M1huN28yY0hxWEhPYTI1SW40aThJRmI0Q0lxRG1KTEo2SHRuNk52cXI4?=
 =?utf-8?B?bmlka3FDemFQRU8zTEMzL1gxQ0QzQ3NHUjFJcHQrZVRodUdXbUJXdVNZK0c4?=
 =?utf-8?B?VG9mZi9wRG0wZHdMV251YUtndVVDVy9VOW9IWW1iZkVrU1BleWxlbWVLR2Mx?=
 =?utf-8?B?enQwR25HSDlYbFQwdDhZK2JvRHMwWmRUdlljOGZidXVMY2pTa1dkMm9jRGZQ?=
 =?utf-8?B?REczWVA4YmwrNERjUXBDNGxSc0ZieXMvNTJVOGs4QlhmNDNKaDBVM1cvK01o?=
 =?utf-8?B?cExMWis1RzFJTlBxcHp2YVhZdGZmN2pYb013SERpamNraUpaR1lzdmY0cjdt?=
 =?utf-8?B?UGdheHE4a0hSUXhlQnREbVhZU2Z4cE9Gc3FibVVjZ0VNMFc4ZmpDbzk5TG5Q?=
 =?utf-8?B?MGNHT3k3TjNiemM2YWVPSXVwYWdDVVBvOHZnMm1ORTExQ1kxejhuUzA2OTAw?=
 =?utf-8?B?dUNNSHFFN3J2R3I5U3ZQSE1sUGliK3ZHdDZwOVRpS0lzeFRaOURKclYyLzlh?=
 =?utf-8?B?YmVjMnJOU2t0Y2ZVUWtGZUFCT0ZyQ252dVNzZmJldytnNFlrN1VDRmprNFp1?=
 =?utf-8?B?R1ovaVV3RnNWbnFxZHc4aW1sQUNDVHZ6dmR6Y3g2TkFNZjZ5eXIxbXRFV21Z?=
 =?utf-8?B?MVpsV0lvS3kxZkFhS0xpRkxmb05rQVNWUFFXMFVtbEdFUlVQbzZNK0tSY0Ry?=
 =?utf-8?B?UGIyTGxjdGtFOXhuMUd4M3I5NGJ0YVVjeW8rWFduYlMvQUU5b09ueUs5K3pz?=
 =?utf-8?B?WVBia2taeEg0ajdXSk5XQVY2c0ZEYysyKzNZbEZYUnd3ajNqeDAzVWtkd085?=
 =?utf-8?B?UmxZcG02ek8vamcwckV3SWFheGlMQ0MyUmxhOFdock1KM3o4MGZVelQvdWFh?=
 =?utf-8?B?MWxZZzh5YmhDZHIrT0VuSVVkc3JQdkVrSkRrY2Frc2J3U2hXR1V6SmdjN05D?=
 =?utf-8?B?QnVzLzNsVUJmMHlZS3VEQ3FjaXNFTXZ6cEpTWVQ5K2hvS2krRUw5Tkl2Wnpu?=
 =?utf-8?B?S3EzQzJlRnlLY2grck50MWpzMFZpUTZPNFRGL1AzaWVNaUYybzhmUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <44C9ED362C8BEA4B858CD4754D48E361@namprd16.prod.outlook.com>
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
X-OriginatorOrg: tesla.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PPF175DB1016.namprd16.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0219d663-a4d5-453b-40d3-08df5a74e8b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 06:30:27.6420
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9026c5f4-86d0-4b9f-bd39-b7d4d0fb4674
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xU3yoq/Rj0NtM29JTDvxfqgp8vUVtlcD774zAZUiTKe/2VE0vL2FmPyihDccGuGBo4gdjFP9WBL+WWbHLtgczQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR16MB5898

DQoNCu+7v09uIDEyLzE0LzI2LCA4OjE5IFBNLCAic2FzaGlrby1ib3RAa2VybmVsLm9yZyA8bWFp
bHRvOnNhc2hpa28tYm90QGtlcm5lbC5vcmc+IiA8c2FzaGlrby1ib3RAa2VybmVsLm9yZyA8bWFp
bHRvOnNhc2hpa28tYm90QGtlcm5lbC5vcmc+PiB3cm90ZToNCg0KPiBUaGFuayB5b3UgZm9yIHlv
dXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbA0KPiBp
c3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0hpZ2hdIHR0eTogc2VyaWFsOiBzYW1zdW5nOiBza2lw
cGluZyBzZXRzb3VyY2UoKSBsZWF2ZXMgVUNPTiBjbG9jaw0KPiAgIG11eCBzdGFsZQ0KPiAtIFtN
ZWRpdW1dIHR0eTogc2VyaWFsOiBzYW1zdW5nOiBzdGFsZSBiYXVkY2xrX3JhdGUgbWlzbWF0Y2hl
cyBVQlJESVYNCj4gICBhbmQgRElWU0xPVA0KPiAtLQ0KPg0KPiBjb21taXQgOWYxYzZlM2RlYTkz
OTQ0ZDYzZTg5OWZiODExM2FiODhhZjkyMDZlZA0KPiBBdXRob3I6IENoYXJsaWUgSmVua2lucyA8
Y2hhcmplbmtpbnNAdGVzbGEuY29tPg0KPg0KPiB0dHk6IHNlcmlhbDogc2Ftc3VuZzogVXNlIGNs
a19pc19tYXRjaCgpIGluIHNldF90ZXJtaW9zKCkNCj4NCj4gVGhpcyBjb21taXQgcmVwbGFjZXMg
dGhlIHBvaW50ZXIgY29tcGFyaXNvbiBiZXR3ZWVuIG91cnBvcnQtPmJhdWRjbGsgYW5kDQo+IGNs
ayB3aXRoIGNsa19pc19tYXRjaCgpIGluIHMzYzI0eHhfc2VyaWFsX3NldF90ZXJtaW9zKCkgc28g
dGhhdCBjbG9jaw0KPiByZS1lbmFibGluZyBhbmQgc291cmNlIHJlcHJvZ3JhbW1pbmcgYXJlIHNr
aXBwZWQgd2hlbiB0aGUgc2FtZSB1bmRlcmx5aW5nDQo+IGNsb2NrIGlzIHNlbGVjdGVkLg0KPg0K
PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3R0eS9zZXJpYWwvc2Ftc3VuZ190dHkuYyBiL2RyaXZl
cnMvdHR5L3NlcmlhbC9zYW1zdW5nX3R0eS5jDQo+ID4gaW5kZXggNzgyZDAxNzVjZmU1ZS4uOGFi
MzAwNzRiMGU2NiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3R0eS9zZXJpYWwvc2Ftc3VuZ190
dHkuYw0KPiA+ICsrKyBiL2RyaXZlcnMvdHR5L3NlcmlhbC9zYW1zdW5nX3R0eS5jDQo+ID4gQEAg
LTE0OTQsNyArMTQ5NCw3IEBAIHN0YXRpYyB2b2lkIHMzYzI0eHhfc2VyaWFsX3NldF90ZXJtaW9z
KHN0cnVjdCB1YXJ0X3BvcnQgKnBvcnQsDQo+ID4NCj4gPiAgICAgLyogY2hlY2sgdG8gc2VlIGlm
IHdlIG5lZWQgIHRvIGNoYW5nZSBjbG9jayBzb3VyY2UgKi8NCj4gPg0KPiA+IC0gICBpZiAob3Vy
cG9ydC0+YmF1ZGNsayAhPSBjbGspIHsNCj4gPiArICAgaWYgKCFjbGtfaXNfbWF0Y2gob3VycG9y
dC0+YmF1ZGNsaywgY2xrKSkgew0KPiA+ICAgICAgICAgICAgIGNsa19wcmVwYXJlX2VuYWJsZShj
bGspOw0KPiA+DQo+ID4gICAgICAgICAgICAgczNjMjR4eF9zZXJpYWxfc2V0c291cmNlKHBvcnQs
IGNsa19zZWwpOw0KPg0KPiBbU2V2ZXJpdHk6IEhpZ2hdDQo+IENhbiBza2lwcGluZyBzM2MyNHh4
X3NlcmlhbF9zZXRzb3VyY2UoKSBsZWF2ZSB0aGUgaGFyZHdhcmUgUzNDMjQxMF9VQ09ODQo+IGNs
b2NrLXNlbGVjdCBiaXRzIG91dCBvZiBzeW5jIHdpdGggb3VycG9ydC0+YmF1ZGNsaz8NCj4NCj4g
T24gUzNDNjQwMCBhbmQgUzVQVjIxMCwgczNjX3BtX3NhdmVfdWFydHMoKSBhbmQgczNjX3BtX3Jl
c3RvcmVfdWFydHMoKSBhcmUNCj4gbm8tb3BzLCBzbyBTM0MyNDEwX1VDT04gcmVzZXRzIHRvIDAg
YWNyb3NzIHN1c3BlbmQuICBPbiByZXN1bWUsDQo+IHMzYzI0eHhfc2VyaWFsX3Jlc3VtZSgpIC0+
IHMzYzI0eHhfc2VyaWFsX3Jlc2V0cG9ydCgpIGxlYXZlcyB0aGUgbXV4IGF0IDANCj4gYW5kIHJl
bGllcyBvbiB1YXJ0X3Jlc3VtZV9wb3J0KCkgLT4gczNjMjR4eF9zZXJpYWxfc2V0X3Rlcm1pb3Mo
KSB0byBmaXggaXQuDQo+DQo+IFdoZW4gYSBwb3J0IHVzZXMgYSBub24temVybyBtdXggaW5wdXQs
IGNsa19pc19tYXRjaCgpIG5vdyBza2lwcw0KPiBzM2MyNHh4X3NlcmlhbF9zZXRzb3VyY2UoKS4g
IFRoZSBVQVJUIHN0YXlzIGNsb2NrZWQgZnJvbSBzb3VyY2UgMCB3aGlsZQ0KPiBVQlJESVYgYW5k
IERJVlNMT1QgYXJlIHByb2dyYW1tZWQgZm9yIG91cnBvcnQtPmJhdWRjbGssIGJyZWFraW5nIHNl
cmlhbA0KPiBjb21tdW5pY2F0aW9uLg0KPg0KPiBTaW5jZSBzM2MyNHh4X3NlcmlhbF9zZXRzb3Vy
Y2UoKSBhbHJlYWR5IHJldHVybnMgZWFybHkgd2hlbg0KPiBpbmZvLT5udW1fY2xrcyA9PSAxIG9y
IFVDT04gYWxyZWFkeSBtYXRjaGVzIGNsa19zZWwsIGNhbGxpbmcgaXQgaW4gdGhlDQo+IG1hdGNo
aW5nIGVsc2UgYnJhbmNoIGFzIHdlbGwgd291bGQga2VlcCB0aGUgbXV4IGluIHN5bmMgd2l0aG91
dCByZWR1bmRhbnQNCj4gd3JpdGVzLg0KDQpJIHdpbGwgYWRkIHMzYzI0eHhfc2VyaWFsX3NldHNv
dXJjZSgpLg0KDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBEb2VzIHNraXBwaW5nIHRoZSAhY2xr
X2lzX21hdGNoKCkgYnJhbmNoIGFsc28gbGVhdmUgb3VycG9ydC0+YmF1ZGNsa19yYXRlDQo+IHN0
YWxlIHdoZW4gdGhlIGJhdWQgY2xvY2sgZnJlcXVlbmN5IGNoYW5nZXM/DQo+DQo+IHMzYzI0eHhf
c2VyaWFsX2dldGNsaygpIHVzZXMgdGhlIGxpdmUgY2xrX2dldF9yYXRlKGNsaykgdG8gY29tcHV0
ZSBxdW90DQo+IGZvciBTM0MyNDEwX1VCUkRJViwgd2hpbGUgdGhlIGhhc19kaXZzbG90IHBhdGgg
bGF0ZXIgaW4NCj4gczNjMjR4eF9zZXJpYWxfc2V0X3Rlcm1pb3MoKSBjb21wdXRlcyBTM0MyNDQz
X0RJVlNMT1QgZnJvbQ0KPiBvdXJwb3J0LT5iYXVkY2xrX3JhdGUgLyBiYXVkLg0KPg0KPiBJZiB0
aGUgYmF1ZCBjbG9jayBvciBhIHNoYXJlZCBwYXJlbnQgY2hhbmdlcyByYXRlIGFmdGVyIHByb2Jl
LA0KPiBjbGtfaXNfbWF0Y2goKSBza2lwcyB1cGRhdGluZyBvdXJwb3J0LT5iYXVkY2xrX3JhdGUs
IGxlYXZpbmcgVUJSRElWIGFuZA0KPiBESVZTTE9UIGNvbXB1dGVkIGZyb20gbWlzbWF0Y2hlZCBy
YXRlcyBhbmQgcmlza2luZyBmcmFtaW5nIGVycm9ycy4NCj4gUmVmcmVzaGluZyBvdXJwb3J0LT5i
YXVkY2xrX3JhdGUgdW5jb25kaXRpb25hbGx5IHdvdWxkIGtlZXAgdGhlbSBpbiBzeW5jLg0KDQpJ
IHdpbGwgc2V0IGZvciBvdXJwb3J0LT5iYXVkY2xrX3JhdGUNCg0KLSBDaGFybGllDQoNCj4NCj4g
LS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjE0LXNhbXN1bmdfdHR5X2VuYWJsZS12MS0xLWYzNjFmN2EyN2FkN0B0ZXNsYS5jb20/
cGFydD0xDQo+DQoNCg0K
