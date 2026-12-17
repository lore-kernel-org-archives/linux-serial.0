Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497545;
	b=caqU8vgl7af6XH6cJzE0LVFxbWlZD8impNaKBcLmp/WPBM+wvRmxr0859JZOQsn2DcEK
	 o2WngZoSv9/IRZAxShoRMB5gKLiMc/rLjl6bbYg289kI0lDxOIFd0f5spXDNYiaiv5fAr
	 t+MAXD+vRan05k3qLB97zwWTuIJBEvBaS7nxsHIkw/h4dBA9Wkk9QjmdJCx8xQ1FwmHDs
	 QztmFMIZlMk3cqqS7hpuE0vbdI+zuEkdU+lc0/a4C9QM23nEOX/6XOsOx51DqjAcTnrPD
	 P/g/+u3jdZDhuqnALXRjT6UJ+V6pSMLWfgrqoR/3Wcfyb6InGYFzJcwGf5Haw3Dd5Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OBpbvp79IwIarc+vlwMcXnJVlH52XY0KmoPieTiG18M=;
	b=DxT9fP3r9QVQdXd5zRw6uX5fg5K8kCoznXwE2dlZoNnTLaMSzyO8joxFff/fsUu3Rw1c
	 WS3H13TlFTxcPJCcdGeqBNfoSgAuMFj0ZGlefn0Qv54vLqjmuhqNicePz0PaEddRKOq38
	 7xFn6Xs6xBIpGnySDas7kD9w/2+DP1KCBXSI1oa5Xp5v5/YNRzBz62Fr5P+PKq65Ifr0c
	 u9+Hmrc3X708Xq5Cx1pz9HgIxV+K3LvUrz01lsLYKPqrf5nvBex+FYN4tgWt2UxVd63Qr
	 HRFAZyeraVjmjUuPoXeKRtroLzZlrvgHOl0ZZT2zorG9izbUJjcI1EpuWFigYdt4nmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCdy3g71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188C6606A689;
	Thu, 17 Dec 2026 08:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCdy3g71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D501F00936;
	Thu, 17 Dec 2026 08:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497544;
	bh=OBpbvp79IwIarc+vlwMcXnJVlH52XY0KmoPieTiG18M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RCdy3g71B7lPfHKUcB8cDASI260vpJAhNrLA1FCSuz830gMcrQBAiyxHePhqS0O8K
	 CM1WeFbrmqnoNlgOTyM5q7RbM+Akd+Zn7wLcQpu9YtcYbWU09nsvCMb3h52o1e5sdO
	 GjOQAxjfzRNWOFpJQZ/qvqWkOMC7u3XBjiFW7XSshjs9XKkWAHpIuWPYNeyBBlqUZY
	 r5ovYS98WOP1fVAJNcgF5v3Vvao2KoSwVsnsiMn6Nl6mACguMb1R/DcR+XXZSJg1G0
	 Q7wT97CAGqiZCL0oNSfhlRuHrw/3mHWvAQlobRiu1Gcov2FT9QKllasqxxBAQVjM2P
	 28te9ZrPmrQPA==
Message-ID: <sashiko-outbox-274827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=utf-8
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
Date: Thu, 17 Dec 2026 08:52:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: serial: allwinner,sun20i-d1-uart cannot represent
  64/256B FIFOs
--

commit 8a8faea6c7531f29e0d53cd82bd5b20ce1a4c198
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1

This commit adds the allwinner,sun20i-d1-uart compatible string to the
DesignWare APB UART binding so the driver can use fixed values when the CPR
register is unimplemented.

> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index f380cb0237a96..417f55bc0ecab 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -59,6 +59,7 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,sun20i-d1-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
>                - brcm,bcm11351-dw-apb-uart

[Severity: Low]
Can a single allwinner,sun20i-d1-uart compatible represent both the 64-byte
FIFO on UART0 and the 256-byte FIFOs on UART1 through UART5?

Because DW_UART_CPR reads 0 on D1/D1s/T113/R528, dw8250_setup_port() derives
p->fifosize from the compatible's fixed cpr_value.  snps-dw-apb-uart.yaml
also sets unevaluatedProperties: false and only references serial.yaml#,
which lacks fifo-size, so DTS nodes cannot specify per-instance FIFO depths.

This clamps UART1 through UART5 to 64-byte FIFOs (and 16-byte DMA maxburst
instead of 64-byte) and bakes an incomplete hardware description into DTBs.

Allowing fifo-size in snps-dw-apb-uart.yaml (and honoring it in
dw8250_setup_port()) or using separate compatibles would cover both sizes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217084023.1714=
215-1-angelo.compagnucci@gmail.com?part=3D1
