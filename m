Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590166;
	b=fXjyHGlUQgYcGRkdFVTZ4YbIyYEX3yBsRl8AxSFfX9I4OPmq3otmKIAGyEReso6RSIwX
	 rZ2jJiKyi8bzCHdgyQoI8Sldn/VRyHRQXB20/ztLfcEda4dbRCo0FZKZBeZ8UJG4BD7g5
	 PRhQQ8n2b4l9WmQo86fnjokwyrCYWHHSD4dXzG9a5QcRn0ntHVWeZrE64Xwo6wl+TbTRk
	 LTJ5J9MQliTwVEels5vjdckKYYVldvczKI37eKRiQnGlI02dnYI+zwQJCLa4m+yiuJGTO
	 DUlQxMXsppHtQsfTGTps2IOyq8CtgZ7/8bRbuxzZVlL8GyFPuVq6db9gLgBUGuw6pqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590166;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=jqnnZe4q16EbKMuiO5yfs+Gy30F5EtaVt2G3PIRhK9s=;
	b=PlJb9mBRlmmpMm7kN5HcIUdyiwdwOPqOgd5UlRpOJPjAZf1ATziS0YMyAaNoIlca0wb3
	 uqSYWzMUwtFi4NMN3fgh1DDWa0citB657fzXVLaGsuBbFa+frMnp0w8PvqaHQ1+XqE1ox
	 5Rn6+6z3+PHbfWvoo9wdOrjCDrfFBNedGy6VoEY/eBlnH/mL8T5iSBtwJ0e/fyLdGC7K7
	 YhoT034OZSRneiqtVz3Vs5jwm7FrXT3PkvzVsN++Wz340lD8RANnceL4DDHD/W5LLASqR
	 8wnnYtiVaDkL1VlxyBPWZsHIuhXk/0+k2E2/hkGsqaZs1sbigVXNxfhgu61bDpo9vsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=OUqevKvZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SbmN1ZeJ;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2EB606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 10:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=OUqevKvZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SbmN1ZeJ
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 9B63413008F3
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 05:36:05 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 05:36:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797590155;
	 x=1797593755; bh=jqnnZe4q16EbKMuiO5yfs+Gy30F5EtaVt2G3PIRhK9s=; b=
	OUqevKvZAdnEvSb8q+9mUdrheJU79fYYTXfXWdFu1Ag5VF1cqBRjxiddpEzh/SYY
	bb9EpGXLx3BIbtrrhZZHsRMKQHkUm/iPYHz83WHmSzdOeroLZutV7K9OmIqNGEPn
	guY+i0VaoZJbnu3DzYFMRBm1Z/XJGx2pD0Mgn/LH5WF3RQxT79hXeSUBwsidy3Lq
	0wSwgVvB23LqxsDbymgKxRuekd8HTFnHxweXSF02rYQJG6txCpbX3bv2NNC4H88a
	XYM9UFivZd2JFrpxyqhB0ZBPhVew1zNVKdjKwVfXIK5CUI4cqqao4gtCVlyVqSxo
	CHlK22gg24S/X1J8UdmY5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797590155; x=
	1797593755; bh=jqnnZe4q16EbKMuiO5yfs+Gy30F5EtaVt2G3PIRhK9s=; b=S
	bmN1ZeJkKn7w30s2tEKKCYGtvHaDy7BihCHXl9mE5jttedWZ5+4+ch4I6ewWItaT
	skguc2XuLdkDKQKxqrznj2+DzT0hAth6UwiKZRRDHtK56uI3tttn8dQazQ1NG3Qm
	jqAkBmkgI4r+i5tYppFIjSDHdsmfmFR0cqFbLPpVGpqjT+YrAUPfo4oy7AAAmpBh
	DJCZ/KSoiuez4tFoC25Mpc7prA11cDgGHytziG+mEUTXTTt1TwVCQ8vq7dXmP4yN
	k/y0FWTqgjHuaZDfCAliFyGD2SY/b6BRszgLgCcVuMWQPGFNGS0zC/2T00GfKgEE
	DpxBXIt1J01Plh6tTC6EQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797590155; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:VBsOGmzd4Ev0zX7lY9qGAm355izd9y23YqL4PgjAdjBt5p0
	FOUdPlA6ManIOvoi2FkgEjoBsZa/7F745Q2q7yeKvbHgW4dc0kNqPgkp0dzIhuGf
	F6DesQHqhnoobjnvYEcoF5jNAKI4T0BLOoWJ2hFV9IHrqglRTQt/DOsRHQdAMRGn
	0IBzheP9uw2FhX3dAEliearhWY2EvW8tWrbtu8proIEi5FngDcy4XU2k9rKyqVuq
	WHQUKY7+UQePIN+bjvh2iVt69M4UYcMG5K8Hsl26reQ6k8+E5QcBMeeaxeBDDBkR
	ZYaq4ggyoK2USfZ+jLfsOJec+ewL1Ng/3G3sm0w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uae9ez4bDpPTSQVW183vK4xCzMLMHdNhX1HZ4/tjKjI=:pHobsPNrD669XrlJPI/pHNkcBBXNXNOBt7wO8OAecAo=;
X-ME-Sender: <xms:hgwlayWaqLoOgBuji87q7IDWZM4_Q-g1fedJiA7uPOflG6ntDBFXWw>
    <xme:hgwla5az8f-atPyN2q9M_Dnh2XGcZgelJCwVw4xmmxyQ6gY2eVV4EWa6aVk6X8u54
    lOe4pMZicSnHjahhJlS3o0Rr3Nrpx_Joo95GTyyomTo-Ra4EscVAEVa>
X-ME-Proxy-Cause: dmFkZTGPeIZp0qeU2PP50BL6aARre7ybdqQXALeP3SHqIwUcyVXiCIIaOLEwoqcQZqL7GB
    t1DZJUbA6dO5R7O3CnuEMLSqHjpPLyDMuQSh7xHGvGitb0+A6uqRksJk2VifkzMvry5Viz
    IO7romENQd6Q9oMpC6B36Va1OxHI7T6bHFRrxPHhm06/z7KDyJ/iBkH3UldmRB86OF9J2H
    T6kZ7FfGbaKiQxJsuFxmOEz6uC38S9gB8wFbulGFHEgXjZfqDchUnIpmZqKyAJYOErpqFc
    ghX03R2NPzG+wxELksfYWKzpL356w6tU6KiuK/JKJfGzWvwWtfgN8xZ57jVuF3XsCGQdPJ
    Zeuw8E+mhjxn3BgDuUj4Sac3eIE2SGOW65NBPZOm1M9FYfyENOcvm2lJCH8xMVeUHmdwKf
    l0zKo17oIadpiFEIcsu0jcohW5lh2TJyEOP0X2OFwWL7dOAk07Zlsxy47pWKweSImX2EwL
    tUny6wNQBBy7/cjoi4TDb8PHdhxaBh0qKDDln3bITifB5mSdizemwT6fuJsa6sqeXvAnEx
    jvleupjhQvOXmKvyYo+gfstp8mwcABOGOdRtGMLoIG1PuNv9jxkw4oMWuUgjIsopc6R8HT
    MOz9mOfHFEXlmlpJJYb9qhOs0o/nrWNL5IfrJRTwowYIg02FfwnoIfcIjiLA
X-ME-Proxy: <xmx:iQwla42IUJgmaknFOy8LR09nlUsupO6TqH6tbZtw-Nn5P3gfy1dL-w>
    <xmx:iQwla_abdgqHoNFkSX78M6_oAUDzplWq7RRKKEo13u0BFEJSE1RhDA>
    <xmx:iQwlaygOXdkX-ei5zBjxeYNjkh7hHLxTJn7zAW4SzeJg3-NO0Vp1ZQ>
    <xmx:iQwla--1ey2i5r0fV9aoFYqXz0-6tW2jfie1Gk-72isism5qd9yx5A>
    <xmx:igwlayNHl0mH0jxCO1gCVnt1MS9QH1fuK7QMxQy0-6SD8wQBfFfX76Nv>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A217BF8009C; Fri, 18 Dec 2026 05:35:50 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AlQ_V4jzwJcB
Date: Fri, 18 Dec 2026 11:35:30 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Message-Id: <a4679d10-e0e8-49a4-8041-3439d46cfcde@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-7-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-7-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 7/8] arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Mon, Dec 7, 2026, at 19:32, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add the initial SoC DTSI for the Renesas RZ/T2N ("R9A07G076") SoC, below
> is the list of blocks added:
>   - EXTAL clk
>   - SCIEXT clk
>   - 2x CA55
>   - RSCI
>   - CPG
>   - GIC
>   - ARMv8 Timer
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Thanks for your patch!

> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
> @@ -0,0 +1,117 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Device Tree Source for the RZ/T2N SoC
> + *
> + * Copyright (C) 2026 Renesas Electronics Corp.
> + */
> +
> +#include <dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h>
> +#include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +/ {
> +	compatible = "renesas,r9a07g076";
> +	#address-cells = <2>;
> +	#size-cells = <2>;
> +	interrupt-parent = <&gic>;
> +
> +	cpus {
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		cpu0: cpu@0 {
> +			compatible = "arm,cortex-a55";
> +			reg = <0>;
> +			device_type = "cpu";
> +			next-level-cache = <&L3_CA55>;
> +			enable-method = "psci";
> +			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C0>;
> +		};
> +
> +		cpu1: cpu@100 {
> +			compatible = "arm,cortex-a55";
> +			reg = <0x100>;
> +			device_type = "cpu";
> +			next-level-cache = <&L3_CA55>;
> +			enable-method = "psci";
> +			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C1>;
> +		};
> +
> +		L3_CA55: cache-controller-0 {
> +			compatible = "cache";
> +			cache-unified;
> +			cache-size = <0x40000>;
> +			cache-level = <3>;
> +		};
> +	};
> +
> +	extal: extal {

extal-clk

> +		compatible = "fixed-clock";
> +		#clock-cells = <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency = <0>;
> +	};
> +
> +	sciextclk: sciextclk {

sciext-clk

> +		compatible = "fixed-clock";
> +		#clock-cells = <0>;
> +		/* This value must be overridden by the board */
> +		clock-frequency = <0>;
> +	};

The rest LGTM (ignoring comments to the DT bindings).

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
