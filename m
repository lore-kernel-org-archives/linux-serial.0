Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497484;
	b=UQlUAcLAUNf+XaGctvKCi1zyLDPfvGaatczy8TFCinpL/WEHks+btZXdcw1iNl27rs6U
	 eK+VYSQ8sXI/1Yp7RnmeCi/u6QQrvFsgmKTkdPe4h8V5Zzi/L2pmBCqu9xCb2HWMEcYCw
	 CGmw8/+U7eO+R+xM0MCyj+GpKB6lQul2fGkFC4UYnp3Y8qXbucWRNcmimsVOpOrWworOl
	 LsOrWqdtDki1yNTuG6yhyX/oWdTbKNIC9n45rjxuiViBPCDZwDlpMOASdV16r8Rg0d7l/
	 l/e/+SG1ABc4HqvzERqNcBGhoCT4BDkvPKcAlbOhVs4qN/t1O0lBcneV8LspaaAB1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497484;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5SFQMGZzYN7D2xeeiilBamcDGxgnaf09cnMXs+0apy0=;
	b=H6pT0bW0r35OFoIdPMhr1DOcM53TI+vVzuEgX6zVHADPe7qu6mcuIdC+rpXrapvNxKtp
	 g/wpkGwXHw/v+B+0FyXVVTWAD5oPI0x2Zx53AGMJWU2VhYtSGKASTlQFp9QsYnKtl3en8
	 Y4eqJpztOeUF8220z/V+4dnz4GkDWcWhEHf/diztbaXJTGO3e0HF+49r0omcHSbw9nWDz
	 8yJrhj56Qpe34kU/GGgKpiUt41y/4aSDRN0EMGKdqGaSArOuItHM/gb0svPJEaKMdKYeY
	 fYnuegziE+9a+oj4MHPeMUDjZr5tt0YmXLCglRkdCCZnTGctgH9MNHU/8ncXqAs92yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqCOETol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8382F606A69A
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 08:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqCOETol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185351F01565
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 08:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497484;
	bh=5SFQMGZzYN7D2xeeiilBamcDGxgnaf09cnMXs+0apy0=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=jqCOETol1Ow5n+mWY/xrE+GOksUtsK1Y3VHYjslpmrEAGR/H3gZ3VrwCckhxQdfuz
	 tsNKyWCAq/4XOCIEUUBmtPbE2ekcS1Q+Nx0Jum3H3JMEeCcbPnSAwAn2RYpK94j5Ob
	 TgutprxaONeNis8KZRLtJw01KQV1xj/GYZdALdcUNwGvxfOabc51aP0RFZVWAIcpm7
	 ELTlozyoMJPSM90aCDNA1xYmEhqBPTcY+G1VbxEJSyXENh7GEuTW04j7t0+fQ2mG1u
	 wh2m1YZV66LJ4l85A5xAMQi5QveMKNZZJjU9m0z/6tEouHvEW0qdsHRtN0pICRxSVj
	 jL1GlW76WwRXA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b2069b8551so4734871fa.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 00:51:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOOEyFRjmQopA+oaC3t8skICJ2wOJXI92MBZ23LlaM1PRBtYQgnvKYHg+JEJwxW1f/NPeO79XkmwUCCSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw9xYNXxelVvRI2pjohRBOXOxfWkX+4EN2jf/3V8kZwu/ww5UF
	kEIh2/x4nH0+FTFdoS7y5t+il3QzuBB+zwM9bgTH/eu4QYrprtXLLAhj2t7bwEwIqBu9qqy9sc+
	KmdnrqqL5VwrNSJLHMbvuLX2s7S10e4A=
X-Received: by 2002:a2e:bd12:0:b0:3ab:4f5e:3edc with SMTP id
 38308e7fff4ca-3bba59e1707mr2892551fa.15.1797497482547; Thu, 17 Dec 2026
 00:51:22 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 16:51:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
X-Gm-Features: Aa3M54oLKLEgHS53DWAUx12JB4bbFrErJcM6eJ_uaCjz-QK9Zn8b4dRfVftoahg
Message-ID: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 4:40=E2=80=AFPM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
> CPR register: it reads 0. The port type is then not fixed, so
> autoconfig() runs and detects a 16550A with a 16 byte FIFO.
>
> Give a fixed CPR value for these UARTs. From the T113-S3 manual and
> from register reads on a T113-S3:
>
> - UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
>   covers all of them, so use 64.

Won't this affect FIFO trigger threshold calculation?

I think this is one case where we do want the "fifo-size" property
in the DT.

> - The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
> - USR, TFL and RFL are there.
> - There are no shadow registers.
>
> The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
> mode at a low baud rate, on all UARTs but UART3.
>
> Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
> The other UARTs have no flow control pins, so the AFCE bit is unused
> there.
>
> The port is now a 16550A with a 64 byte FIFO, auto flow control and
> IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
> also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
> with a GPIO DE line now drops DE at the end of a frame. The generic
> fix for that is in [1].
>
> With the FIFO size known at probe, the driver also sets up DMA for
> these UARTs, as their nodes have the dmas property. The burst is 16.
> The console still doesn't use DMA.
>
> Measured and tested on a T113-S3 board only.
>
> Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnuc=
ci@gmail.com [1]
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index 38130521534fb..5795ff0cfaf9b 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c
> @@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octe=
on_3860_data =3D {
>         .quirks =3D DW_UART_QUIRK_OCTEON,
>  };
>
> +/*
> + * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
> + * 256 bytes: use 64 for all of them.
> + */
> +static const struct dw8250_platform_data dw8250_allwinner_d1_data =3D {
> +       .usr_reg =3D DW_UART_USR,
> +       .cpr_value =3D FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
> +                    DW_UART_CPR_AFCE_MODE |
> +                    DW_UART_CPR_THRE_MODE |
> +                    DW_UART_CPR_SIR_MODE |
> +                    DW_UART_CPR_ADDITIONAL_FEATURES |
> +                    DW_UART_CPR_FIFO_STAT |
> +                    DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
> +       .quirks =3D DW_UART_QUIRK_CPR_VALUE,
> +};
> +
>  static const struct dw8250_platform_data dw8250_armada_38x_data =3D {
>         .usr_reg =3D DW_UART_USR,
>         .quirks =3D DW_UART_QUIRK_ARMADA_38X,
> @@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54=
 =3D {
>
>  static const struct of_device_id dw8250_of_match[] =3D {
>         { .compatible =3D "snps,dw-apb-uart", .data =3D &dw8250_dw_apb },
> +       { .compatible =3D "allwinner,sun20i-d1-uart", .data =3D &dw8250_a=
llwinner_d1_data },
>         { .compatible =3D "ambarella,cv75-uart", .data =3D &dw8250_ambare=
lla_cv75_data },
>         { .compatible =3D "cavium,octeon-3860-uart", .data =3D &dw8250_oc=
teon_3860_data },
>         { .compatible =3D "marvell,armada-38x-uart", .data =3D &dw8250_ar=
mada_38x_data },
> --
> 2.53.0
>
