Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150871;
	b=bNTj1woSQKEyy4V3oCMF6tqorCQ016RQE8KpWRtjy+e2Rtcmdf6tzfOmeXcrXwULgO3w
	 zMba7JCDWGx6724O6IKMMRB7ktQRfIJDX1BsobOEQj20175di50GPXPHTl0ek7xG2O9sd
	 0mLiD65wS16I1TkX5m51RbS8kGN3w58BG2Brbuiwtd+o71k9zzIn9NRcOWOstqjJRC27d
	 o3elp54Ou35JSM0AEvhQYgQ/tmUVn4SCn8U45HJmhmB/KpPbZz28luSFOz+fDQC6XgFZj
	 +lP4SnttQkR4n5lldkrXctkz0IhXLwonBpYEX8HBtx4wsD9ycSr/j8SbenHECvr9QEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BNKGVDBGtZ1loTcmDDDU9Fx9mCukmZHETiBuQKUu9Vw=;
	b=MwUFLqgZ/E3kqgWVdAJTSGXTcDUWtcuIwrfSErEUse1bxvrK5bvQXMu2T/6p2f2QPhCx
	 q69MC9KRfYQdCbQEtPTupS+nXpdnuEJnMJSOOKT2QsedHiFR2MKIHYXoMeOkR9SX4skjH
	 M6fOK2CxnriZLz+4TLnKy9HwMVqleN7p4GEK7VedEMAkg4LFYrWShAQtRgL3RYVQmbkOO
	 CfVMO7M8CBLg+9a0jiHYGvtQNdqPbMG2drdVz8vPkBuTcn7e0v6H7DxFLpCUf9aD5m+Tn
	 ubO5y+jnt8p6Bs/PfIsAZ6koOeUH73dwwz3D666WAvEzxrmOPCEC5Zom+r/YsT8skcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJGfkd2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781DB6078510
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 08:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJGfkd2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418AB1F01562;
	Sun, 13 Dec 2026 08:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150871;
	bh=BNKGVDBGtZ1loTcmDDDU9Fx9mCukmZHETiBuQKUu9Vw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YJGfkd2jfdulyXnIqlSBLIk4qze2UyPNz8F2FPGHrWGjM02MsiJgSnoT7hqLYmf1/
	 qS/JRQCt4NYaEIv/TQbJz9YdStwRuWtyR3kBNQP6eHAfj7W6WgW0yF+jBHRko6C3Cv
	 2u+UwpzFTRZrjPrf6+6VAww5saeqNj/zOMKK8N/Q6BGKO40yqwebHqwoyfrm7PK6JI
	 QG4yCrFUDwn2buCSx0Y7+8Q3mqholhNcQmR7vIXFwHvySr1ZPrc7YW0KYNdc+125Hi
	 1EWaynhdkPnZRk114ThssCGdDbMsb2lzl5m4JYWKASczLx07Wqa/SU6qmg6J1/+szb
	 QCDSxpcN/Dqow==
Message-ID: <sashiko-outbox-266432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: xilinx_uartps: register clk notifier after
 port setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-serial@vger.kernel.org
In-Reply-To: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
References: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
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
Date: Sun, 13 Dec 2026 08:34:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: xilinx_uartps: missed clk rate changes before
  clk_notifier_register()
--

commit b14f5decd5e3d713d46f3960174baacc087bc46a
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

serial: xilinx_uartps: register clk notifier after port setup

This commit moves clk_notifier_register() in cdns_uart_probe() to after
uart_add_one_port() so cdns_uart_clk_notifier_cb() cannot run before
cdns_uart->port is initialized.

> diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xili=
nx_uartps.c
> index e8c4b1fa7658b..420d784edb585 100644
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
> +				  &cdns_uart_data->clk_rate_change_nb))
> +		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
> +#endif

[Severity: Medium]
Can registering the clock notifier after uart_add_one_port() leave
port->uartclk and the hardware baud divisors stale if the clock rate
changes during probe?

cdns_uart_probe() reads port->uartclk with clk_get_rate() before
uart_add_one_port() registers the console and tty port.  If another CPU
changes the rate of uartclk or a shared parent clock before
clk_notifier_register() runs, cdns_uart_clk_notifier_cb() misses it:

CPU0                                    CPU1
cdns_uart_probe()
  port->uartclk =3D clk_get_rate(...)
                                        clk_set_rate(uartclk, new_rate)
                                          /* notifier not registered */
  uart_add_one_port()
    ...
      cdns_uart_set_baud_rate()         <-- uses stale port->uartclk
  clk_notifier_register(...)

Because probe never re-reads clk_get_rate() or reprograms the baud
divisors after clk_notifier_register(), port->uartclk and the hardware
baud registers stay out of sync until another rate change occurs,
garbling console or serial output.

Refreshing port->uartclk under port->lock and reprogramming the baud
divisors if the rate changed after clk_notifier_register() would close
this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b118-v2-v2=
-1-d9883f7f5d4b@stu.pku.edu.cn?part=3D1
