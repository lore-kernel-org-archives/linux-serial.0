Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452589;
	b=TWOuHwcA+2ZW9bg8CuzRbbbXiuxJbrfW/1eoDydAaumsoCv0cQJNHzKduvzkbjQ72xMJ
	 LTXaGyYOQY/pqQnQZeXy8BoUioWSvxaYmD7N0O2UNExhpi5FaR8ia81f7nJAk1l0igbfl
	 mIbdRYtIg3d+iRlaEg6eD9VRo5FpFqgChHHVSLJCWid5k4h54sfsItVQE3A/FwfmbBP3Q
	 uIZtoMtCCw0zOphJfOu7CjI+443Jh6pWIx7Lx2cshDvcVqrxcS2rywe5yVSbMxCkEINiU
	 ULPCaTEwaofSVrYRcGf6Xt1Di9ErBLpmXmw0/+ASBt0J8ZyySXvHTpfJVc3AhEyzJTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RXkHTqrNz0qStcPktn3V1kDYL9kkJO6AIHL94iOypI0=;
	b=UC4rBEQfsQzmu69zhCjIEMjGZkNyRAenaGkNiiRwMpU03XGOhhFRqJNsRUJsc0fepVAr
	 r++3oGiG6ceVQ0am7xFRXQhm0KY8R0s8wICzcEkBUTI/QqK5TbLjEOpAuciri4AHvtdIw
	 fUnuAjEbZnHFrwlpuMVe2oWPjH5m4mfyc686B8br0TRWMaD/JEXgfkHhHXdVqpAgyttQq
	 Ar2JEOKgAE2gGplOwtZeMu+fR6HNLzlPlURkvqtcGkGwfw3De5XkUSOiJIp9cN4Xb+ZC7
	 kQl6s25oDy+fLxSkHH+dem+oXBxz39VMzFvLxe8EgQ2bW8IIdsXZP1Uf0IL8gJ0EcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIMu5zfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE93606A69F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 20:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIMu5zfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35CDF1F00936;
	Wed, 16 Dec 2026 20:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452589;
	bh=RXkHTqrNz0qStcPktn3V1kDYL9kkJO6AIHL94iOypI0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iIMu5zfaW5OcZVPUf/1HeUSQ09XywXlZNnuPQbC6dQZQWFNl/S4jRlcVkjHMKm2E9
	 yd+g0fBGA2IoTglFG7Op73BPZjXuieQeEt+gQWTFq63PeyMMbTcp+RcovE9gY05IUY
	 nBMXpufUlV/CYT+SPWfle3K0w5zrkf9086S5tbGSmptbdiGZqdXB5is+gPSMeT82Cr
	 Hd4BbtghPHnyP5BhQnJWMpV/kepnuLwrmcTLtPk/pLLpnNvgk8teU/DcdZgJcOVj6W
	 c68xY3ec0/8eCakhN1mk59t8zmlHdKyB9EtsVCrypZZZjHPU2jby7Zau8HPmDOUbZu
	 bQTOucryUXX0Q==
Message-ID: <sashiko-outbox-273815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: 8250: Keep driver capabilities in
 autoconfig()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>, linux-serial@vger.kernel.org
In-Reply-To: <20261216200927.3603489-1-angelo.compagnucci@gmail.com>
References: <20261216200927.3603489-1-angelo.compagnucci@gmail.com>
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
Date: Wed, 16 Dec 2026 20:23:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: autoconfig() leaks PORT_16550A_FSL64
  UART_CAP_NOTEMT on re-probe
--

commit 6320b147343e9d90a2a7ef9ac411a7ba7414a3a2
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

serial: 8250: Keep driver capabilities in autoconfig()

This patch preserves driver-set capability bits in up->capabilities across
autoconfig() using a new UART_CAP_DRIVER_MASK, and updates
serial8250_do_startup() and serial8250_set_defaults() to populate port type
capabilities when only driver bits are set.

> diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/825=
0.h
> index 6225027ed7b43..899f901de6d36 100644
> --- a/drivers/tty/serial/8250/8250.h
> +++ b/drivers/tty/serial/8250/8250.h
> @@ -93,6 +93,10 @@ enum uart_port_type {
>  					 */
>  #define UART_CAP_NOTEMT	BIT(18)	/* UART without interrupt on TEMT availa=
ble */
> =20
> +/* Set by drivers, never probed: autoconfig() keeps them */
> +#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
> +				 UART_CAP_MINI | UART_CAP_NOTEMT)
> +
>  #define UART_BUG_QUOT	BIT(0)	/* UART has buggy quot LSB */
>  #define UART_BUG_TXEN	BIT(1)	/* UART has buggy TX IIR status */
>  #define UART_BUG_NOMSR	BIT(2)	/* UART has buggy MSR status bits (Au1x00)=
 */

[Severity: Low]
Can including UART_CAP_NOTEMT in UART_CAP_DRIVER_MASK leak it onto another
UART type on re-probe?

autoconfig_16550a() probes PORT_16550A_FSL64, whose uart_config[] entry
sets UART_CAP_NOTEMT.  If that port is later retargeted via TIOCSSERIAL
and re-probed via TIOCSERCONFIG, uart_change_port() leaves
up->capabilities intact and autoconfig() preserves UART_CAP_NOTEMT.

The new UART type then permanently inherits UART_CAP_NOTEMT, forcing
__stop_tx() to use the timer-delayed RS485 TX stop workaround instead of
TEMT interrupts.  The comment here and the commit message also contradict
PORT_16550A_FSL64 by stating that UART_CAP_NOTEMT is never probed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216200927.3603=
489-1-angelo.compagnucci@gmail.com?part=3D1
