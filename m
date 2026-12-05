Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489794;
	b=lFJhJ+CLlxE2tzM6ryJVTfgjRiEv3MTG9CrXEKAiVa6Ld9ZZYFzvdDA8J9Ktvg7h+U6G
	 xGsiwJCTQIRviRfKdDenO0NWwL0vlkLtIcCBxUK1wAy+wE/wjk5UXuRsh/0IaLnJqWCeH
	 tYpisIVNwo1HuilhXqkRpOyNOvvINtph6i9l3eocI5C5h5x9K/20aOirXt+UUSoKmK9Hc
	 m+UFwK/Ix+SvjC3BLGs2l6xvcpFlypOS8K+3vLvA4biXFEx3d95iI8Yr0ci03q55WUNjk
	 qRmZE6g0PvFxSZpGSfmadmz7Yxo2yhxZNL5xrHTtDlK22ccEh9yvcmC7X1k+GQV/Mew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
	b=J7jpiuulUF7VuDkW130msz8hzJBctnqSm3v5uS6uTkuyi/T3NJ3w/GeVh4COJzWcA8X5
	 Qaa/TCxiDqzTZEbYcSZmuOqfTbj42hR1z31DumD+pU88+JsU242J8OXfP5nvWhNYHxKZB
	 2n4yduUBX7xVTqIcoal3Dtg+WXdO0KKNWuvvXzPf/hDmktCssTikqdJy4Va/jj5xgrVdd
	 uOKQLbubbnSuVbrNKAHBNRJMNcPkxMEVYocDNS5L6MCFTz+pjnluP+pG9T/XJb02oRIGH
	 rA3wbjNHPkhCZFtQWQf3cd17nnSJ8XsFgdKMknuIKIQ3D87TpYfJRXdujRfWxUnKEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xbFY/Ngj";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00474606A688
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00474606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbFY/Ngj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16146705e9.2
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 08:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489792; x=1797094592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
        b=xbFY/NgjwbwzXqKYoLK/iOKun/oZx/HvR44Dx8uLK+eKb0aMz+2+4kIlBsChJy5KyY
         F7BCQxcCHcphBEt2Q576IlZRt7SFwQ2laCpYWyZSrM1C5TMlGwZ41FxIbWm0eKNZuhcR
         N++b1PYyNoVso1KzWDYAc8qD2r3MLa6zn/St+FAkyxRL9SrXij/0iN2I4KgVsT/m6hk1
         xszhb6VpKhbb0obPnDCG0YR331Nsa6JNpvMrIDdw+XvYaiQclRKZcbSH2dpf3q1p3RLa
         Xbq5k1cSYrprVTBu1fjD64ZT7TlS/Y6wNM/bXTYw4MPESzMKJikXMVLjhSZFgqA/mpVw
         3+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489792; x=1797094592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
        b=NoIjW3kztZ+B7vOyRav8rjUzslNklnV86zB/XPSD1W42JuhwdJ85kBfXHYTF8XJc7+
         AKVlXpuY2p1H5jMxZN9eAHfCuKsLBMh9GHElGkQhzrCOFEZuXDbzbZBR/2u74A2IbSlC
         3WuHEzL9ehhhlcCwFgwpKZw271Lbv10PUQR5UFGR5Bco4ZpfgZqhV73bC3Mu6puU9s4k
         Byvh/OMGgFyxWB0keIAaKYNMcHdnUrVTfpKEMz7Nr7VyJHLePUSgsmUB3CE/ette4LkW
         yoGnIfL5n83Y7Wa7Wn7jvVYYoFjW22MdnzQf4n6xZfP8qK4btt7jTshNDtEPyWdIOEct
         gqWw==
X-Forwarded-Encrypted: i=1; AL+hErFZw3vVLIRu0Y5JPNZtB2vbO41nfqkh+o10yCkPfKt2lTPJisiiNJJBsurpDwstv+OW6dwDDpQSiMEvR6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2Cr+0GmXbsJFxn/xkm2kgOvZO7LvG7Et4P1sGBxu+eJ8XSZgE
	G/7NuHgjoWzdr+YX+O/mysJdpXvaKGHV4eHpw6PkpATNCRokJORS3ml1
X-Gm-Gg: AZFdTZc5rHAaxLSDYXBtnnTD2OsnHPSkmqeIgKTNV0uW7rW99EpKVmYmxmncolQS785
	GUrJwxdwswWHyVhy2BfqiZyE/mV/R9EfCwaxnSlA4cKoAZA/S9QMmckFvzZZ/UYRDkz0yXtOxbF
	lqNPR6+6ou9gvOZ91aLO4tpITDU3xuc/acryw6XumcYRR+AJeF5ZPkf7tse96UGg/9XVXmeE8FP
	Hb018A5BwjvQAdmBDwnaSjCe2kdq89nbUXEAjquCNQ+7wZNd0lhNEn0yYBV062boEeVcli+XEsD
	GOHOq2VsQCDn693uaS+u4LMv6ia64OATmdN+wTLAZD7YsmXIZdzCxeSoQF5NbJ9e2XcxZmUJRp6
	qllgk14qlJL1dI4advcKdz0Tuhp9/z7dVF4ZJQ8QYFfKzJfenboIoRwVgxggOPyYEAhsyVf1rqD
	LYuoHlCrxXcEshzIDxl4LlLTX+8bxPPGITJzh3xXFx9r+TbA2bLn4tGCXgwAWFyln1MhT2ZVNsV
	RpolkHe1op42mfucQ4ZSjDRhca1YwGldLaGFUzQhm5zeueLB1id4IEoptwatbIrgx0exm73TE7N
	IfMDCAUmLLyOMsXHHCjHtknkT559SSZ1gx9zgxVaYo2a1s3AhJpEik+AD4ON8nbiVA==
X-Received: by 2002:a05:600c:1384:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bbeb8cfb40mr118601485e9.16.1796489792365;
        Sat, 05 Dec 2026 08:56:32 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:32 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 05 Dec 2026 16:56:30 +0000
Subject: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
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
Message-Id: <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1922;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=aOHUoD/43MUuOOKarnTzXUytTSjFO5M8PXhBpJwP49I=;
 b=RZmZNKs2Az7MsrS4jExGMg60V5ad4ADa1csCwK9MCVneJtaPJkyRyLPWck7w1UputYOey83/9
 ljyI4c6UXX2DguPsZDMPe3ni3kbt89sgytzc5FxGnpEVBbH/6ul2cBh
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RSCI IP on the RZ/T2N (R9A07G076) SoC is similar to that on the
RZ/T2H (R9A09G077) SoC, but its serial clock is connected to a CPG mux
that selects between the PLL1/PLL4 dividers and an external clock input.
The driver can determine from the clock frequency it obtains whether the
external clock is in use, so no extra DT property is needed to describe
that.

Because of this difference, a separate compatible is required. Add the
OF match entry and earlycon declaration for RZ/T2N, reusing the RZ/T2H
RSCI data.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/tty/serial/rsci.c   | 1 +
 drivers/tty/serial/sh-sci.c | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
index 0391111db8ae..07921da8df17 100644
--- a/drivers/tty/serial/rsci.c
+++ b/drivers/tty/serial/rsci.c
@@ -727,6 +727,7 @@ static int __init rsci_rzt2h_early_console_setup(struct earlycon_device *device,
 	return scix_early_console_setup(device, &of_rsci_rzt2h_data);
 }
 
+OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", rsci_rzt2h_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", rsci_rzg3l_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", rsci_rzg3e_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", rsci_rzt2h_early_console_setup);
diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 73639b974c27..3056955ade59 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3692,6 +3692,10 @@ static const struct of_device_id of_sci_match[] __maybe_unused = {
 		.data = &of_sci_scif_rzv2h,
 	},
 #ifdef CONFIG_SERIAL_RSCI
+	{
+		.compatible = "renesas,r9a07g076-rsci",
+		.data = &of_rsci_rzt2h_data,
+	},
 	{
 		.compatible = "renesas,r9a08g046-rsci",
 		.data = &of_rsci_rzg3l_data,

-- 
2.43.0

