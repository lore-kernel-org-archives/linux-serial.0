Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218311;
	b=B7K9DpNvQhV/JczlDfY3cSSI3IXofO/8Wygdysps7sHRCOxs+WIuCT6y06D69Xiv6NKj
	 1ooWghQau3W5eLPZJhv1qMvbX2UiXz+hyiPQoWO832czDpl2DXjv6H+vHZCyxZAx7pH7A
	 GpXJ3Ux3REZvBcElLmwBgiIDO8PzUDPzviDotBYr7e4yVjX5tnjeQBvncTt9CXBpRbVAl
	 RG1aae/qwJ9XoKbVecvN0gDALVgZR2J1mLLn93eH3x/h/x1385DeFbUXZv7nevNjC9UD3
	 8B82GCcTkIW6Uyek9LAjGW/j06ukcVB+rSvlWi4EfQmyDXBmeFJka2muzuZjoJlxWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5wVMwMhH8+1+raXvEizOMcu9j1Ceqa2zf1Ipp7rGHdQ=;
	b=H4V0XF+MWwC5orTWNLx35kocPgZxKkHrieHKidxJPaPq+C4LCHZjNKQhTRxGzNgqRvPS
	 PQM9TLdOIqCUR5BZCzPngtKL3roT0VQ/5U6CgyB9uGAnYtluP4emMz6fGsMUP5H1xvAgc
	 wf6flzfTWlDGTgdikk8pqvDxuYh82741pjR3tT7wky59Ua2MQaeceKDPg+CDqBvJPl0lR
	 hPCX1jRozXKGyYx2IerLuRaH78h49odv/QyrtjMeQUL+/P0n4Q7icdwL5IGSkhy9FaW6G
	 BpkwvvsMGVcM7ZLYNpDyKhMihd6PhTyiEn5R4r+DXSo9Oi+pKNK1NWkSMt+9jYBIIwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGfT2KCo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F53606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 03:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGfT2KCo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F341F00936;
	Mon, 14 Dec 2026 03:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218310;
	bh=5wVMwMhH8+1+raXvEizOMcu9j1Ceqa2zf1Ipp7rGHdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SGfT2KCoKTHiSM4EDupRCWokJoAmjET7Eh8m1iZpGnnd2kqkNaOFDuYbTxXzueFiv
	 ZVu6Z4iLHoNULzZTKhy0vRBsS7WwhMb7BTcEcioThX8ZJHEW0FybUsSkUvZn4sQidg
	 kKpaFFm7D49oqSRsTPU2yNTwleCSuh+lGGeiX4ay5kQhcDYODYQaOmJC77Npkrk0F+
	 UDieRMvEFaGE8oFtXQZL6Fd7JFPhQ2JVEGEzhti+5unFILPmJoEOLC4XLKXxYkoDfl
	 ecMhzViw9JrCZreOvKS6M+K36QJLDRq94esxyV1B0KAJtlzjSMqAO7/HybN+pbpIaD
	 K1u6ba5dGjy5Q==
Message-ID: <sashiko-outbox-267728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250_bcm7271: release DMA IRQ before freeing
 buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <tencent_70081D455165EC179E8BB8BE9F2A48353007@qq.com>
References: <tencent_70081D455165EC179E8BB8BE9F2A48353007@qq.com>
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
Date: Mon, 14 Dec 2026 03:18:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_bcm7271: devm_free_irq() after unregister in
  brcmuart_remove()
--

commit 90a049fd00a5510d234d49bab42e730a3fe706ea
Author: Lingfei Cheng <chenglingfei@foxmail.com>

serial: 8250_bcm7271: release DMA IRQ before freeing buffers

This commit saves the DMA IRQ number during probe and frees it with
devm_free_irq() in brcmuart_remove() before cancelling the hrtimer and
freeing the DMA buffers.

> diff --git a/drivers/tty/serial/8250/8250_bcm7271.c b/drivers/tty/serial/=
8250/8250_bcm7271.c
> index 65df87a65a469..d49c78effb530 100644
> --- a/drivers/tty/serial/8250/8250_bcm7271.c
> +++ b/drivers/tty/serial/8250/8250_bcm7271.c

[ ... ]

> @@ -1118,6 +1120,8 @@ static void brcmuart_remove(struct platform_device =
*pdev)
> =20
>  	debugfs_remove_recursive(priv->debugfs_dir);
>  	serial8250_unregister_port(priv->uport);
> +	if (priv->dma_enabled)
> +		devm_free_irq(&pdev->dev, priv->dma_irq, &priv->uport->port);
>  	hrtimer_cancel(&priv->hrt);
>  	brcmuart_free_bufs(&pdev->dev, priv);
>  	if (priv->dma_enabled)

[Severity: Medium]
Should devm_free_irq() be called before serial8250_unregister_port()?

brcmuart_isr() is registered with IRQF_SHARED using &priv->uport->port as
dev_id.  With devm_free_irq() after serial8250_unregister_port(), a shared
or pending DMA interrupt can still run while serial8250_unregister_port()
tears down and reinitializes priv->uport:

CPU0                              CPU1
brcmuart_remove()
  serial8250_unregister_port()
    ...
    serial8250_init_port()
      spin_lock_init(&port->lock)
                                  brcmuart_isr()
                                    uart_port_lock_irqsave(up, ...)
                                      <-- races on reinitialized lock
  devm_free_irq()

Once serial8250_unregister_port() releases serial_mutex, a concurrent
serial8250_register_8250_port() can also reclaim the PORT_UNKNOWN slot and
overwrite port.private_data before devm_free_irq() runs, leading to a NULL
pointer dereference or wrong private_data access in brcmuart_isr().

In addition, if brcmuart_isr() runs between brcmuart_shutdown() and
devm_free_irq(), brcmuart_rx_isr() can call start_rx_dma() on its
out-of-sequence path, leaving RX DMA active when brcmuart_free_bufs() frees
the coherent buffers.

Quiescing DMA and freeing the DMA IRQ before serial8250_unregister_port()
would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_70081D45516=
5EC179E8BB8BE9F2A48353007@qq.com?part=3D1
