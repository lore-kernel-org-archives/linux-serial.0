Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243230;
	b=iezhp851Fr6RGEQbJck3SftR8oFhgNAbs7OszSr1fBtawKmVKZACJ+xyntsIUOLoLTou
	 bLrOx5WTijHca7nuPLQzDlVHYxdrQCzMAYN6/YvNnl0B1OU6PonqHIyIG3cvvFhQhI4Dw
	 i3VSLlM7uDMpRybRTjCFTV5AJzBLOyuy3j2cYMalDil7sg+BurlIj81MN51fswv4Cf79E
	 A25+qDddOhEi8ggTfG0M/ZrqaQIRrTDn8CchQmvP8J4HQfrZF1C9oRSXKpY5sGXxfEqIO
	 6S+5MiL8g+oHKlbiOciCi4pyggI9wL50Pd8KfdoPk2dLks6/cdvfkJmW3kXvsILNcnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EinD1K0MbpgxgnHl9hFmh3i4/6AP501X9UG91FiHxtk=;
	b=QFBbxJ/7KDkXi6WvsSo8TasR+OD62a/vnIJENN/iAa4/9KkPE736AvGq49EeJzoGxEB9
	 W1jBFETJRSDaCMxA38xGP2GiysPEckcdlifowrzX4FOy8VlWruAOz4a3duUW39TJDgjsh
	 h5iUoDnW8wETz+GiPB/Fr6j0T9Jarq7rpOf95Vpm/fJJniiR4XX5U2lSZKmWolMkZEAQQ
	 YO9U2cLjnv+gNf8dZOVQy2kPlJpz//RCTnkVozfdhsHvFfcO9lXH0UaMC66T1E2NMm9rC
	 q6IdaPfPTiX0sgglMpcKuxfbi9IENxLYVnQfAx/vUy+0OmaTz+yHLpKFIYap7CY6x5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hgEz/XQ2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C30606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 10:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgEz/XQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572421F00936;
	Mon, 14 Dec 2026 10:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243229;
	bh=EinD1K0MbpgxgnHl9hFmh3i4/6AP501X9UG91FiHxtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgEz/XQ2R6HoYYK44+TBij7lsTilAV0n+Oe/G2Bu9MYSFFeaSZWyvB7LwnEfDjbC+
	 o0m96P2n9GlfQDq1FywLInkSVkYrZIbz7j8Iw55W/sL589gxHJ2h5VdIWXBWIkbhEW
	 0MJgJRbyfd5I8r+nkqR7PrQ5zdbuRcUWqHHP7FsfvyXo+03AYVqTGJZ1Yl28xtJBfc
	 GTmNcJqCctv7m8JKmh3zLhuA72kBHD4tFDcCtVc5VIoJS3ochWxFJiOCTnCm3pjA0M
	 Yo0yYYLSO+iL7jnjKI8bnEnvnl1SrRTpjF0Ff8hAG/HD6cQV4ddEwJ8Mcem7tQp9FQ
	 1Q2BEKXQsfl8w==
Message-ID: <sashiko-outbox-268277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250_dw: Skip DMA setup when no DMA resources
 are described
Reply-To: sashiko-reviews@lists.linux.dev
To: "Freimut Diener" <f.diener@pengutronix.de>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de>
References: <20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de>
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
Date: Mon, 14 Dec 2026 10:13:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250_dw: dw8250_probe() checks only dmas without
  verifying dma-names
--

commit 6dd33ebeadd14786e9a7bf6937e4b86367d71daa
Author: Freimut Diener <f.diener@pengutronix.de>

serial: 8250_dw: Skip DMA setup when no DMA resources are described

This commit gates DMA setup in dw8250_probe() on the presence of the dmas
property for device tree nodes, preserving the existing behavior on non-DT
platforms.

> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index eca02e8bd6d13..3c9c885944f68 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c
> @@ -768,8 +768,8 @@ static int dw8250_probe(struct platform_device *pdev)
>  	if (!data->skip_autocfg)
>  		dw8250_setup_port(p);
> =20
> -	/* If we have a valid fifosize, try hooking up DMA */
> -	if (p->fifosize) {
> +	/* Skip DMA setup for DT devices without DMA resources */
> +	if (p->fifosize && (!dev->of_node || device_property_present(dev, "dmas=
"))) {
>  		data->data.dma.rxconf.src_maxburst =3D p->fifosize / 4;
>  		data->data.dma.txconf.dst_maxburst =3D p->fifosize / 4;
>  		up->dma =3D &data->data.dma;

[Severity: Low]
Should this check also verify dma-names (for both "tx" and "rx") in addition
to dmas?

Several in-tree Rockchip base .dtsi files (such as
arch/arm64/boot/dts/rockchip/rk356x-base.dtsi) define dmas on UART nodes
without dma-names, leaving board .dts files to opt into DMA by adding
dma-names =3D "tx", "rx".

On nodes that omit dma-names, dw8250_probe() will still set up->dma.  At
port startup, serial8250_request_dma() -> of_dma_request_slave_channel()
will then still fail with -ENODEV and emit the missing dma-names error and
the "failed to request DMA" warning.

Checking that dma-names has both "tx" and "rx" alongside dmas, for example
with device_property_match_string() (similar to omap8250_probe()), would
skip DMA setup on those nodes as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-8250_dw-sk=
ip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de?part=3D1
