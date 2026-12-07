Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796645814;
	b=X+zwDyxRwlVcvmRgNUVZbn1R3tl9DvSjFw+3+i8JZc5hyt8nN+0K+ug7yJf4iBdlOWw0
	 Jn/zcb9Kvv/yiS3VFGrl5gR0b7qj/TVRm7wABK7E9zQVNmF22xwIMB6ChLNW/Pqm/bHsm
	 Ob6ZWf8FBPw2cxiF9SeTrmfxe8NUTxKhBLRllVKkFvvHv1XCUZclvSVJm6mdPz3cp9x7n
	 bvSOvJ3b+oFHfiaSvse4kPro8JjR3x2vIfkqfd1xnK1pp8Jf+ya5bhmofnOnETkDgfWtm
	 CZKfD2eiXpTQUm2iQ0yLOt5bQmE3+DniC+Ek3RgqE7cweOBVDq623zMGGDIavRVpXTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645814;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gOyHRm0tNAS0hsT5U/s2bNX9vBTDm6R8JbAm8tqWK/g=;
	b=5de1KQDzStfq2E8ZzaXKTe0rc++AOn/zt5f+n0wmfPiv96rlrQzFSfT+g35DN2OK19Ta
	 LMSd61qSLkJXu1Dd0qRFCaY1dmp9aLOIgy9FQTN7iHEoZaDr92i1jtIBZnNbpnzAPUCG5
	 N9Ogbq4C4dLzEhH1jbASDmJ/Vqoi7NSnErpBPTIsZm1tBXrpyv7U2j1SOE7Z/7q3x6ibV
	 +gyTWbQINRleF+E87JsKYZPj0BQxbgRwn9yR4iL8CezRUs2Na52b5yw3NvwuWYm3bctWc
	 ui/hiRUECl17YrUY70WHiXUZFuy04z4BPKLNiOFT+KwDiXAPo5wWgzHe49cypr6pQRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=o2bXClEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.52
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010052.outbound.protection.outlook.com [52.101.228.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127EC606A31D;
	Mon,  7 Dec 2026 12:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=o2bXClEg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iPBEW+Ip6acQqzjDaqyIp2DziwB7ZTtw3tTxxE2SHilYnH+CWsr3CmdsARBLC+wobAhX2DChG2h7oypkP0nSAu6CQgH1oKE3ENh3GKJjS6zu4gV942WzFKCWyf4FoFjJXkhR3is4OAB13eowMdVSU5luVldjz/HBi+VCCfTHYE0Z7HxR1v2/irm+F4Lom3+ZBowQMa8KwVI6Jkp6Q1Fr7BzEkeLzXZPVAGhs4Fk4oEQ14jjU8alI7ySPvHDgGRFRHHOIaQrK6YpGc01978Q6YB1Fwjf9dhfGC6BuQX/ytmiJws/IGH7ZR91BKpUie2AwLYsGHcU+naXJKpoZLgw5MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gOyHRm0tNAS0hsT5U/s2bNX9vBTDm6R8JbAm8tqWK/g=;
 b=Y3rorOQG0WZ48c+gU30vf5b0x+mIGmNbt60NcTphz9u7F/13cc0UWTd3OwbGoC2WwtqDoFynRqj/H6r+JfNzhe3k03x73TIogSvXZrZ/3y7s6R0YiGhxHN00jPZ8UyIgCxim4EIMNNj0H0x7r27ukVK8QSbrHbHDAEFt8YZZGZD2mpfrEH+IDmGkgWSGFh63z7+fwVOVHpwrdQgmP7L6onfF7ef2rKFKc9NcK6uIr4Mm7G7TruHskodQ3BtpEiPb0HHpTb3wZAfUHix95mszajKYHHZ71rNtZ1zEj/YyyQTpk5us21CfMfmYx9mK5lGgGPF80Iy0F/sOtqEKrLkx4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gOyHRm0tNAS0hsT5U/s2bNX9vBTDm6R8JbAm8tqWK/g=;
 b=o2bXClEgMZSAaKhMSvtqGyLTXMkoJR8xp09pmGIvGgRkYOaoMWzkTZ8AketztyOUXV5PkTQBX1Af1JHdcfTvwIaw//rTkmOFTka3aklBuQNcxgW3QDf+QO2KNK1KZVoG8ryVA5x0OPPmrnHSoDa+tF5gfj1F/3VxhNdckKr9t08=
Received: from TYCP286CA0231.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:3c7::9)
 by TYWPR01MB11250.jpnprd01.prod.outlook.com (2603:1096:400:3f5::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:16:48 +0000
Received: from TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c7:cafe::51) by TYCP286CA0231.outlook.office365.com
 (2603:1096:400:3c7::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 12:16:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005020.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 12:16:48 +0000
Received: from diogo-gram.adwin.renesas.com (REE-0070930.adwin.renesas.com [10.226.92.219])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id E77BB3000246;
	Mon,  7 Dec 2026 21:16:41 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
To: diogo.ivo.sx@renesas.com,
	gregkh@linuxfoundation.org
Cc: au.dang.jx@renesas.com,
	biju.das.jz@bp.renesas.com,
	geert+renesas@glider.be,
	jirislaby@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-serial@vger.kernel.org,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	stable@vger.kernel.org,
	thierry.bultel.yh@bp.renesas.com,
	wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v3 0/4] Fix transmit handling on SCI/RSCI ports
Date: Mon,  7 Dec 2026 12:16:39 +0000
Message-ID: <20261207121639.20449-1-diogo.ivo.sx@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com>
References: <20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005020:EE_|TYWPR01MB11250:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ade50aaa-d7f2-4f21-7677-08df545bf7a3
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|3023799007|13003099007|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ywx0WfqQ86gcVSMoBmQ8d0DZoSoXZEDfF6Db5Rd0I745FILUA5ezXgAd9fO7we4mdfD+NGdqlpXx5A1gCc/W0ludhy+CWk/2Y+q4iSokJMkQGWcC9zUI6nfx+jxqUinaLTtZhkfOLYqA2OFVYUCDyxLMv8W4P9ez9glnMbrqJXGSvTEZmBqle9i3GN92+UNyVqOGRfeOMQ4brgAt8Z2zNeKTHodahWMK618oAVsfza5dj7HhrirV0k9zBLcZ1Vj07pzoc51y4EL8MMoYzv14AlUd4IYpEJWolAD7/VmH/7ML+Q6bmjwDPV7TNZkGmGGcKrwn+7NZX+25crHwSqiY2Ag2pgx3bcXTaQ0z7MNp55NjHDCpS06OJJDO50U96q2H3kiIZt+gdVGc9W/eJEuamX+iiMUsESFAC8v3nyRUOAzar241Wcm7FpZNvXhxsaWAPFL3HJvz2ocMZUK88V8+oo06in7iqpaVzHcR3luYWYLRbRIU5Pik5hC1Q+Pqy/P4soJvFmzeaW8IQ2K9hLz5zLhd9EwCWabtdlWZ6L/08GG4TT0sNyvR6sCyFNsQjN8zbmDpqvrqtuWRHch+Xc+3BLGsuTO+aqAuqOBdv/szG6lB295C7gAn2lIEG+oI02Bi1FUihisI7gnVrH8+EwgkIA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(3023799007)(13003099007)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0D9roE4VyZcgPNphYFYgrn6aiyfWMACAgRWkVnwZsDN11KFfzzbzQV581Pr7/RInyQrhc0q9Y5gtdxErHmccTz6JXM8sjx5lNvJN92Q9fy92rroufU84Cc60kilzA6FI2TncwUB8Xm/WVloNl8zCqg/JnqywtO6A9Q4zhvXJpPPZIRSgsE2GkaPkjnZCMc34q0aGxWxfQBDTvH6Z2/SNzUtYNaVP3Pl5VsjP8/dxN2Nu+8COWF7J0cuCstxRMwx37PP0XA1KuxQyLMaTnk/kw6Ubrc5h3NREq/tY1zBI3wCMCipFFnDbBFXYYn2k0zuzUTMsm65zbTrOoLKlFO+5Jgh2pAmlPWD2bPwJau3zwj1qXzt765L/X4cWDSjpYXHyt3X44mE6hK7PW93g9F0O9B57J9ZCRomndueOBNxjgZmN7oj0d+CWp32LAzsBTR5S
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:16:48.2837
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ade50aaa-d7f2-4f21-7677-08df545bf7a3
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11250

Hi Greg,

> Hi All,

> This series fixes several transmit problems on the SCI (PORT_SCI) and
> RSCI ports of the sh-sci driver, seen on Renesas RZ SoCs:
> 
>  - Patch 1 removes the code that disables TE at the end of a
>    transmission on SCI, which the hardware manual does not describe.
>  - Patch 2 stops the TEI handler from turning the transmitter off
>    while the xmit kfifo still holds data, which could stall or lose
>    output. It also covers the TE handling that patch 1 no longer does
>    in sci_transmit_chars().
>  - Patch 3 skips the software clear of the TDxE flag on SCI, since
>    hardware clears it on a TDR write and the extra clear caused a
>    spurious TXI and a duplicated last character.
>  - Patch 4 forces a TE toggle when restoring SCSCR in the console
>    write path on SCI, so the TXI that restarts an interrupted drain is
>    generated. Without it the RZ/G2UL console can hang during boot.
> 
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

I saw that you applied this series to tty-next. However, there is an updated
version of it which can be found here [1]. You may have missed it because the
updated series does not strictly contain the patches in this v3, but rather
adds 3 more with more fixes found in the meantime. This is relevant because
in the updated series [2] we address Sashiko's comments on Patch 2 of this series,
both here and in v4 [3], which were found to be relevant and eliminate bugs
that this version of Patch 2 still has. The updated version of the patch is
here [4].

So my question here is what is your preferred approach to solve this? Are
you keen on replacing Patch 2 in tty-next with the updated version found
in [1]?

Thanks,
Diogo

[1]: https://lore.kernel.org/linux-serial/20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com/
[2]: https://lore.kernel.org/linux-serial/sashiko-outbox-185186@kernel.org/
[3]: https://lore.kernel.org/linux-serial/sashiko-outbox-213538@kernel.org/#t
[4]: https://lore.kernel.org/linux-serial/20261117-g2ul_sci-v5-2-30b58ea18923@renesas.com/
