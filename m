Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554348;
	b=Nv+REqxxxSLkg9ZVQRZ4xdedMYIECM81I9DUl7zZS9DNnvUReA4fnt8KVAWg1g3dxg6a
	 QnAz9o+5oeRg/SQFqKgrvLUISbsuYmY4zHQcTUhRF4Yknn5xbnsa051IcWw3FizbPYshb
	 icz8usOwW0qrlMS0YQ2TWXCRSQa229yHKlrt3PU2PqEbE3WWwcB/D9XHioLidWfbWj8Fv
	 xIc9Z5uXf1cd4Q0ZGQhmoaIyVQXm2EOZ7Y+AWCs9+Tz2ZTRwE7s/O5YtgAXhN4bYA9WFf
	 9eqWq8YgCucyWaQ0ZQcRDX7YTnp7qan3UEHyRaK45pAW5130d1rRvHFIizdPRe+L5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7az9RcKD8q7AGeoegoq6deJQCXuYAtfDcXodKsto6nw=;
	b=AroHwaXyiw10jAo7qbJc0ptrZQEPuV1Q+tSJZt8c2b/YErYe7S7KVDI6pKFry1PJ+IoR
	 58cDQuW7KEzT3FFLSv04FMK29V+djUcnJhVMJIP95MncO9cNRhZh1B45OdsKEa2iHwBaQ
	 CMareG//C4JCkvxxnRhMOLKWAiGkLVTLig2rsxyLgldGaYjn0pD0uzhUxeT9aeVZ3U7m/
	 xPxmMmpHlDaUTlI+kj23TR2Q0LUjRArnmxAjCNN8Fu5EwSauwC3NOzUn/agnLqEG0/flB
	 xHkvjtrNPyFTf39+I2Jrirf4u0Wrh9Sj4degtkjuDknPZcF7CU5UecetkBXTipDISqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYGpXgt4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1B4606A31F
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 14:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYGpXgt4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3730D1F000D9;
	Tue, 29 Dec 2026 14:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554348;
	bh=7az9RcKD8q7AGeoegoq6deJQCXuYAtfDcXodKsto6nw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MYGpXgt4Usazi0VmG84BrH47OJGcKNV1CMDx7nDmDP+aUvlD79+aOtGv7d86HM8ij
	 gE8QJ1Q5flVQ4Ax6GDfATjFBC4v08Od2EfFTWWuUG8E6dEwO4AvmzAlRuOWWDJvPsj
	 F5WpqrDaHb+shaPlqcHMMt5ljRQtjH6GSaVyzhzgNeAjIWCrDsNkp1vRDEAEjhJkkf
	 jFdsx1MHF0b8jzCON8N9HYakBujSprI06oCveL2A8AjJ1zCk8+aAx2GHqbjUY0y1RH
	 Gd5jT9xZWE4UHpYdj9kdukD7whyBwL78J4QG0RrbCHOAgvofla4y+LMfyZS2hwa6iJ
	 YEjkqPgKYgMVg==
Message-ID: <sashiko-outbox-291640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] serial: 8250: add serial8250_type_capabilities()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicolas Thibert" <nithibert@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261229141946.941129-2-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
 <20261229141946.941129-2-nithibert@gmail.com>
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
Date: Tue, 29 Dec 2026 14:25:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: export serial8250_type_capabilities() in
  SERIAL_8250 namespace
--

commit 436db172285e617e9b8c9edc9f2614cb6712dc50
Author: Nicolas Thibert <nithibert@gmail.com>

serial: 8250: add serial8250_type_capabilities()

This commit adds serial8250_type_capabilities() to return the default
capability flags for a given 8250 port type so drivers can build on them
before registering a port.

> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 36b2b0a2c05cd..685ba93314226 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -3272,6 +3272,23 @@ void serial8250_set_defaults(struct uart_8250_port=
 *up)
>  }
>  EXPORT_SYMBOL_GPL(serial8250_set_defaults);
> =20
> +/**
> + * serial8250_type_capabilities - default capabilities of a port type
> + * @type: port type (PORT_*)
> + *
> + * For drivers that add capabilities to a fixed type port before it is
> + * registered: serial8250_set_defaults() keeps the capabilities set by t=
he
> + * driver and only applies these defaults when none are set.
> + */
> +unsigned int serial8250_type_capabilities(unsigned int type)
> +{
> +	if (type >=3D ARRAY_SIZE(uart_config))
> +		return 0;
> +
> +	return uart_config[type].flags;
> +}
> +EXPORT_SYMBOL_GPL(serial8250_type_capabilities);

[Severity: Low]
Should serial8250_type_capabilities() be exported with
EXPORT_SYMBOL_NS_GPL() in the SERIAL_8250 namespace?

Its declaration and the UART_CAP_* flags it returns are private to
drivers/tty/serial/8250/8250.h.  Since commit 8324a54f604d ("serial: 8250:
Add serial8250_handle_irq_locked()"), new internal 8250 exports use the
SERIAL_8250 namespace, which 8250_of.c already imports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229141946.9411=
29-1-nithibert@gmail.com?part=3D1
