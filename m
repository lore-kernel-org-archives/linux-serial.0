Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001871;
	b=u3a5SiRDRznh8K4hB+VKKWEttderyqclENi0mfR58zCo5+Exrq6MpBXzznacwI8pDVxu
	 2j9gClkyth8D8TZPT6+GbCNKQyC4OomT5RxAkdFY0jiPN6xWoEofaIUsZedENPW2N52Vb
	 6tHcgqHmqzvy9i1YZRczMdF9TdWradfmPXPzmsJdu2bpSxs4HJPXmMVlE5FZu6RluVU5L
	 BCLufVA90buAB2h/iAX+rxwWeZ8vKqSEV9Muj3e31LEeBHWgbCFayFh1UR2ainwGZI/Al
	 nUSEPiHYqJHQwNtZuWGWkT5+kzlvFgIYex5DU88fCKJMfucav3SnOATOn/N4KG34Nvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QBVfS7q/44y8aPbLaSipIHQKhNeJlQiI0Yl3phjRiUU=;
	b=ajiV4yBBmPZyrohJTn5+etV6y9C0fOTAmRv6w75Nee6xW7w98NN3QqzbSVLL+27op5d4
	 WWp3WE0n0DQPBNTsSv8miPon46Dbr7/PqrRBlZ1UNZ17pWlTr7lNXfCBm1uNVC7oxlKND
	 uy1g9PZELY7Sp66i0CT7e9gnm+F0e2fOHcydK0S3ddf/vn3CK7WDHCownxPHTKvDW9h+U
	 2NGkIDXR0iT5f8TKqNgAoEYUZiFZUDVeJZXkTa2e4b71QWrNOh6c77ND8dcnuAQvoBOQZ
	 hfsec+5sdkxcYAeZnREj1a3v5pjqToA+5sNrGNprLlphNAwnW+nE4F2i9bk3WOSk9pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3Ngu3I3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA0A606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 15:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3Ngu3I3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27C91F01563;
	Fri, 11 Dec 2026 15:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001871;
	bh=QBVfS7q/44y8aPbLaSipIHQKhNeJlQiI0Yl3phjRiUU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=c3Ngu3I3VhEqjBf14wLEhPEcxIcxtdjId00SDVNU6nFTiC5AumA5XyockyUfEIf5B
	 XJ0q7AtlQ7wP5LSbutroABXCKlWU7I5L0QySU7hIMzQFBeE+kKroz8BFseV5/M5Omi
	 ILGuMXxl7mx5S7AeFs5wG2luLv6Cv6jKxe4xEuiz+ENhKZS8dLBbXhoh39Hx0+RKCx
	 oynNLoT1eYj9weBcIhWVZ2v2fo2w+OCKYSCEo4SWZZUKvDq9z423V/IKSQm2KWaDNb
	 Ebr9EKgIq6K+JfjLNGH1D4IkGoKlob2bYqoaN4xzMMdreI3ThAVyN8WHrqz9oWr02h
	 RnMHaYb5l5pKA==
Message-ID: <sashiko-outbox-263788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: xilinx_uartps: register clk notifier after port
 setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-serial@vger.kernel.org
In-Reply-To: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 15:11:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: xilinx_uartps: missed clk rate change leaves
  port->uartclk stale
--

commit a5d930e4d4518fcd7d2faed5ae81ef1ffbc4b302
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

serial: xilinx_uartps: register clk notifier after port setup

This commit moves clk_notifier_register() in cdns_uart_probe() to after
uart_add_one_port() succeeds and removes the now-unused err_out_clk_notifier
cleanup path.

> diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xili=
nx_uartps.c
> index e8c4b1fa7658b..02fcce551f724 100644
> --- a/drivers/tty/serial/xilinx_uartps.c
> +++ b/drivers/tty/serial/xilinx_uartps.c

[ ... ]

> @@ -1824,6 +1817,14 @@ static int cdns_uart_probe(struct platform_device =
*pdev)
>  		goto err_out_pm_disable;
>  	}
> =20
> +#ifdef CONFIG_COMMON_CLK
> +	cdns_uart_data->clk_rate_change_nb.notifier_call =3D
> +			cdns_uart_clk_notifier_cb;
> +	if (clk_notifier_register(cdns_uart_data->uartclk,
> +				&cdns_uart_data->clk_rate_change_nb))
> +		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
> +#endif

[Severity: Medium]
Can moving clk_notifier_register() after uart_add_one_port() leave
port->uartclk stale?

cdns_uart_probe() reads port->uartclk with clk_get_rate() before
uart_add_one_port().  If uartclk or a parent clock changes rate in that
window, cdns_uart_clk_notifier_cb() is not registered yet and misses the
update:

CPU0                              CPU1
cdns_uart_probe()
  port->uartclk =3D clk_get_rate()
                                  clk_set_rate(uartclk, new_rate)
                                    /* notifier not registered yet */
  uart_add_one_port()
    ... -> cdns_uart_set_baud_rate()  <-- uses stale port->uartclk
  clk_notifier_register()

Because clk_get_rate() is never called again, port->uartclk and the
programmed baud rate divisors stay mismatched until another clock rate
change occurs, garbling UART or console output.

Refreshing port->uartclk with clk_get_rate() and reprogramming the baud
divisors under port->lock if the rate changed after clk_notifier_register()
would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211145343.1637=
616-1-yuanfuxie@stu.pku.edu.cn?part=3D1
