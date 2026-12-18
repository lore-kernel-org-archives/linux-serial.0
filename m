Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594362;
	b=yTVQr+L4XxgrgNDU07sRUVTod8F3kysSGoRxh385D2IZlhb+gyKhx2ASBVnYdbRVs0Ee
	 Cew9axHha+hiCTq5VhBZ2ej9aVe9Ewjg+nf5Y5OfceLxJHPqayToxcuXFKaVpAI84jGSG
	 Rfpl5YbPMdEVUgJimgzDqPFpxbkxaKQgHO39vjAU4SziG0rVcv2VPMVv+WecYkEc5gzmM
	 KlSk6HjVCw6ndKRgxBE5LDSqYHRcD6YVE1ewLZX7zBea7Zuq18DPfEvpznzdo+z0IzHzZ
	 jSZvijEK7clVUvtsWIn5dJBP/cV81t6AI0EmBp2oaz0jiXqOqWlVIdKYuyZUzQzGRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dl5sxzvoIGiyQxe87O5NGEoodbxLp7prxCfwOhNYG6o=;
	b=evQpKjXILGeINdzjO9GC18A/m7zX/iApA7ogYCUaYU6T3dLxpNcLvl6HxKMAb+B4WZ6E
	 NKmuGq00nZlwmeTkg3YLN1m/m6x4PJkz4gt71fsGRQCq7ySkFLQvMPq2LcBQqOxGdnjv3
	 ddS1L35jDGp8SX6U+voDpnMmaNvEt2HBbLrpDeULtrpF3RpQHsV3822yt9MROgZ97nIfX
	 mwMcIfDbwq0C3R4EyktW/K5X/F5UDMqHWo+jOgh06lRnVNIRpLw6p2obBtzd4DQOwayaB
	 vrF6r2b7XM3LlUcrsDIY/gdXMMeDtu4ehNPiwFuBJYtLdXWolBEWSBzSlYLSTTiMfhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7Zh1PRl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FD9606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 11:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7Zh1PRl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6C21F000DA;
	Fri, 18 Dec 2026 11:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594362;
	bh=Dl5sxzvoIGiyQxe87O5NGEoodbxLp7prxCfwOhNYG6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B7Zh1PRlb3YtGhW2hIyVjVvoKU5VEn9vfEUgBITuPhsy7izw+FLUY/1QVUSE/nEE+
	 XclBwBJk63qqa9i7RxJvoHBLkMA1AUxXA2gDf4RVTvv/hSq9EKYFBB1OaLfU35BaiP
	 oVZ6JSYEYSD1NBUD1EYgELHpFfvE2iRehbLiDVplk0HxNYwK1RlvtFr+FyCMjHhCXx
	 UTG5fv5o8vDBTuAjbXBySwX7Tzyth/OmIo5cXdC8nqV0goC+dJfh1vwFGim0ZqpPGs
	 asNNhWD4e/Em3XmC3yGTEsYnJQhrw4u/efiCxB5MQ7VjrU06oh08kbXuAbfuICvGhg
	 PcI2BWsUBOzbg==
Message-ID: <sashiko-outbox-277501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] serial: sh-sci: Prevent TEI from restarting TX
 during suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-1-4c53c57f2a4d@renesas.com>
References: <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com>
 <20261218-divo-ssgrlpcsrc-2996-rsci-fixes-delta-p1-v1-1-4c53c57f2a4d@renesas.com>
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
Date: Fri, 18 Dec 2026 11:46:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] serial: sh-sci: sci_tx_end_interrupt() clears TE without
  clearing TIE
- [Low] serial: sh-sci: unlocked concurrent read of port->suspended in
  TEI handler
--

commit ddc590910841d20569c0b2f1a94bb4caf331e7d7
Author: Diogo Ivo <diogo.ivo.sx@renesas.com>

serial: sh-sci: Prevent TEI from restarting TX during suspend

This commit checks port->suspended in sci_tx_end_interrupt() so that a
transmit-end interrupt does not re-enable TX while the port is suspending.

> diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
> index 2ffe89702de20..c13062a3702ed 100644
> --- a/drivers/tty/serial/sh-sci.c
> +++ b/drivers/tty/serial/sh-sci.c
> @@ -2035,8 +2035,9 @@ static irqreturn_t sci_tx_end_interrupt(int irq, vo=
id *ptr)
> =20
>  	uart_port_lock_irqsave(port, &flags);
>  	ctrl =3D s->ops->read_reg(port, regs->control);
> -	if (port->x_char || (!kfifo_is_empty(&tport->xmit_fifo) &&
> -			     !uart_tx_stopped(port))) {
> +	if (!port->suspended &&
> +	    (port->x_char ||
> +	    (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(port)))) {
>  		ctrl &=3D ~(s->params->param_bits->teie);
>  		ctrl |=3D s->params->param_bits->tie;
>  		s->ops->write_reg(port, regs->control, ctrl);

[Severity: Medium]
Can the new port->suspended check cause sci_tx_end_interrupt() to clear TE
while leaving TIE set?

If new data is queued after TEIE was armed, rsci_start_tx() and
sci_start_tx() set TIE without clearing TEIE, so TE, TEIE, and TIE can all
be set at once.  uart_suspend_port() sets uport->suspended =3D 1 before
taking uport->lock to call ops->stop_tx():

CPU0                                  CPU1
uart_suspend_port()
  uport->suspended =3D 1
                                      sci_tx_end_interrupt()
                                        port->suspended is 1
                                        clear TE | TEIE (TIE still set)
                                      sci_tx_interrupt()
                                        transmit_chars() <-- loads TDR
  ops->stop_tx()

Because te_clear only masks out TE and TEIE, sci_tx_interrupt() can run
before ops->stop_tx() and dequeue bytes into TDR while TE is 0.  Those
bytes cannot shift out, so the suspend drain loop times out and
ops->shutdown() drops them.

Clearing s->params->param_bits->tie alongside te_clear on the teardown path
would avoid this.

[Severity: Low]
Is this plain read of port->suspended in sci_tx_end_interrupt() a data race
with uart_suspend_port() and uart_resume_port()?

sci_tx_end_interrupt() runs in hardirq context under port->lock, while
uart_suspend_port() sets uport->suspended under port->mutex before taking
uport->lock (and uart_resume_port() clears it under port->mutex alone).
Without READ_ONCE()/WRITE_ONCE() or a shared lock, this can trigger KCSAN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-divo-ssgrl=
pcsrc-2996-rsci-fixes-delta-p1-v1-0-4c53c57f2a4d@renesas.com?part=3D1
