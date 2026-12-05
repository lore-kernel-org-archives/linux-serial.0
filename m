Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489792;
	b=pW9JUCI43Ki099QEIF93ouLVQrW6x0tsclUXXaRCSYoII7vrgOzwcId8n3bXJIaMuJH2
	 EMyZf5s47yZvqXzIFkvDbewDJlzqvGqXRALsMB2whezjS+QjwHhWLFNnnLzCuzo7LO+eb
	 9c4wFJ7NjFqiifw0xrImxHzp7cKBgp5h3bQ82lQkqY3W2+x4mI3rLoGeDDUNhpraTay4/
	 KBX3jrfCbUWTgk5SeuL76FVkQuHm60J4rdHZNTRT3mgfgiKiAFiydZgbYw3DnXuSVb6x/
	 ZLRW+PVrhEr/FZ/ERM8BFPRUI1l5FkGARmbP7ScbyEfAdM6DVnOhWK8Q5xlK33ORZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
	b=xs1u9Bb07t4t8wrfM9lzl7Kz98Vm8+nyUFgNU3aCue9Y6VkFcfECiuAf93PKQoAOVqxC
	 uDKC+lff+PJ+qB22qz/fj5ILVCraxdgje+9ZMqZNnFiZQOTAAo21w81SqnIwBjLnPqINK
	 481zIS6FUP0OV8ZBJt45j55EnHeKhiQX/iUpMNugFqq/WjYg7X+gh4Qz845V3YEFNajrk
	 G4udIeihbRD8nYmbJ29Xt2CmZUDmY+ebONWBB9Yb8t71duzWFCQ5BFvH7QI2a/5bYGA8e
	 1PKAqhUPn5YAXn6m8Dh/fompc1eJE/Vc9COkRp4PQKKDQiGOBKjLMXnsd/eVbIrNsAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2F1606A322
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 16:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP15iKSN
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so19536315e9.2
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=lP15iKSNjV9OiqyvMFGMNSqxOncvHMivmRrdgs9gu/wxXUmvFRzhyHGbaqhTyMyEWC
         jkOZT0SEWpdgKo9c+oSQcsK8egMQFqAKOWiyNHIWmjMN+87CrBDq5IuQ36qqhbWxiVgX
         RAucut5WxHMElk18kv+280doepC5nNOd+4YPf+zgnWHe1x6kWWrJa8yeJofbb0+felWa
         WvFdTLhNry0B7LZCdxSp0GoiwLJT1sd2Inw2oQpPz8+KlOCcF1jt7MfgUr/wJbqAja1X
         5MmeH74xxAJ/dYgzcnTXV/vPiz0zFko/UGGm4HrqAYj2BI5sLbrP8wawpGc2YoGuzO5i
         3Wzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489791; x=1797094591;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3jrVUD5A6yGc5Sf51KYiydSdfCU91X+clh2Ug4+dfFE=;
        b=Y7AxZMmWlVDluxRzvG492vv/nvcoRNnvxoNtAN6m+1ummtJSWTvBMtG/jt6mHNV5Hq
         Npf+dKzZh4s9csKnILHEhJYgcbdU4FxdUoF+HqIC1uYV8tw1M27VEWgMxH8tkzJe4bB2
         z6m49Y+hleLDsO8HOWX+4X037jFaZSYSSzJyGMFqdOkl/00CgJPfo6yQ1PC0eReDeofS
         o0IvcdNwadMQ1kevxlQ6kSe3EpN7uHmaUUpsFmMydXn1pzMH95dsRJ7f++R5eTU2l9Gh
         DQMhwXOvqnGc8cqcZBSt4B8aGDRCc8X8U2Pc47xDajzqInQwSV8no3o9Lba9d2OF0aYx
         G3yA==
X-Forwarded-Encrypted: i=1; AL+hErFufKVSI78kLgyaqTqbWBlNHS7iN6WwIgPKhRQCrPAKG0klT71uEiQ/945LM7izpHPMkdpNnguLI2pPvFQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nxOMXEIOvi99pSes6cyXGm8/2RdQFosNGEFjgNctZ5KEq1VZm
	sxceYw7u3vM3zTD74ziqsWVVJRQTVRmx9mmmSil6ZEZ9igcAKxEow2Sg
X-Gm-Gg: AZFdTZcCk+t4THaMa7RKp9Zayv74H3b62u4vpkumiR2a6VTcQIUJHKFbN19brDgTIKj
	TOMgnCciCyXDwaj+3P51d8i+x5WgmlP5qnkDAUcqmNwkdrrWmWgUxiluy3WXCfXBTkPRMEKeT9w
	0243KaHoSW96Thd3DIIW7dUwEEFfoSo80x0z3A9L7axe9sEqUElsGpzl7Iks4nQNqYXmS8wY+4F
	j9vKIIUNhQE+ApIdofB3nmK7U8lErFveIzRVsJ81XX5Psk8q0L4pta5y270pssmcJ5El84/k0ka
	5VgUQLRLyf54wk4P/j03bLy8EgqRTtugxrZu7bXvyY467++VKRbqYgigHy4mkfz3AkgfgkbjSiX
	aPqlG7t1uzIRCcPhcsV5nyjgSBZnGhuwR1YxGiOhUlJK0egXwchEdhQFEgqL2H8Osk4M58KONx2
	AvdE3ENTsnQ6GSryIrwWO0mriQkKjhoiP+xtv7eR/1nAnnUCykMXW0Oq6UBQjOnOLOQoNfXfTVG
	n+3cHZPLKfrbwblqfDf9juRfv361hbYnW3OhttVpWlLGZ7pFORqpV+07utdMYyPt4yp5UnM9d+Q
	J4sCpzya0ySjMiPfsFwUG4/cfqKVG4ChD4ODpY3wJXsQhXJal2jWpegMndXQ2pH1cQ==
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr102876975e9.35.1796489790645;
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:30 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/2] Add RSCI support for RZ/T2N
Date: Sat, 05 Dec 2026 16:56:28 +0000
Message-Id: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADxCFGsC/32NQQqDMBBFryKzbiRJNZiueo8iMuqoA22UjEiLe
 PfGHqDL9+G9v4NQZBK4ZTtE2lh4DgnMJYNuwjCS4j4xWG2dsbpUqw3N6eCzaTn0HEZRztvWDRb
 LotKQzCXSwO9f9VEnnljWOX5+J5s51/+9zSittK/c1XhEj8W9XfJIgQQl7+YX1MdxfAHx/arIu
 wAAAA==
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1317;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=o2Lo1OsmpIBT4JZAmo8fDktSdJ+OHF4WSY6+AMFP4T4=;
 b=ur0JFgUrfaplKglecR2YOjxav7s3UgJiMP+BPnOPnUbYzSbexlnCy7G+/vWAxYTqFS3Kaa+40
 ku9ooJ/vZyUDttLP6wwO1yQTM4liUaCKKkkLsCVBRPuFCQ+HR8Z5ADj
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is that its serial clock
(SCK) is connected to a CPG mux that selects between the PLL1/PLL4
dividers and an external clock input.

Because of this clock topology, a separate compatible is added for RZ/T2N
rather than reusing the RZ/T2H one. The driver can tell from the clock
frequency whether the external clock is in use, so no additional DT
property is needed.

Patch 1 documents the RZ/T2N compatible and shares the RZ/T2H
clocks/interrupts constraints.
Patch 2 adds the OF match entry and earlycon declaration to the driver,
reusing the RZ/T2H RSCI data.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (2):
      dt-bindings: serial: renesas,rsci: Document RZ/T2N support
      serial: sh-sci: Add support for RZ/T2N RSCI

 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 drivers/tty/serial/rsci.c                                  | 1 +
 drivers/tty/serial/sh-sci.c                                | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)
---
base-commit: aefb2932fc3869865e001ba6fe14e2781f5b23d6
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

