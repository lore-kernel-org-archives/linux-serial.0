Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014393;
	b=K/e0v4dhOOaypxe+d6WDfO7dLeWSTlU7mQoghYBnfK7pFneKza7QV71s58eFZ6Wgt/Fw
	 hqfXcCxdHnSW6NeW+qMD2DeTrsw3kTLdIUC1zm3ZC0tz875OyVZQlmSgyUDUmCPCYnvtt
	 De71XlTR0XtDg4M7ypRX1/XMmPfHXDnmL+c6eR8Fdz+U+opmyK6dOfZ4T4S+G+NKB/CV9
	 PiNMHdrjp638cjnYudIfcP45tUPSi4Gjo+d5/p2bsdeqBVmz+3T0Jd0HFObhMdhHScZUu
	 nnShLdTcke4kW6u3qWi7S/oTYyMfc8xRHd4/SQURV7cAsyryhan78ObRg17yoYKn2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YL6CvRYB7O3j+cNCqbbzOFScURiM4Qav5NotcB3pCEA=;
	b=PuWbvLP1GZZnSmPJr43+cyXGkQ+gKCo9hjbcDTgQYuQpsepGMYTqw0aUlSEeYLUPub2l
	 KNCTqZh4pO5O2uBdSFfAnleYbVaVzJQBS7QKvtCa+cDwkySKiL+6pQ/HoXgoATwQjC3bH
	 XcN5sy+yBntzKLeR6Xkd+4MjbZCaBV+e+h1BDiI6xWIPhvdbTPXGZv40VGbLOYVLD19v5
	 Ww4Bt0IBgD0Dd7b6MbCfK3wfsfrQWv8c0ZBxOLuo3pLvQfNeTXgIieaJhpyVRE7qRu4+w
	 hglagMLl2v/W/AimeGduJGDGoYSt9i8HSNvhi8zcj+KS+DWFecgpopXZyTVPhNwKYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIYlEsVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E67606A31A;
	Fri, 11 Dec 2026 18:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIYlEsVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F091F01563;
	Fri, 11 Dec 2026 18:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014393;
	bh=YL6CvRYB7O3j+cNCqbbzOFScURiM4Qav5NotcB3pCEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TIYlEsVbvSBwlRyq9hMBphH/q3ppk9oYDOkFK0MYr9rI1VAHYjjy0+9TNMrCUYj17
	 jHDFcOcpGoB6hGBgk2LM7U8h+l3zS5/HbZWrnzoafkaxv6RWKd537DZvtEdQ3EAE0I
	 kGFJqUjRGVXnzk1edYydICaIAOSu8SJPDxembBUKE6V/MyYp8H5Pq2HlQy0AaXdbnE
	 Hg8eL/LMW8UDtiHQjpA1kHrtqXc2tVqR5BRXdx2NeKlf33VtcZqRhRSMRRWTko+laA
	 la9t7/bE1j+NdpUQyQseY+/8P/NcgoD0KjpXKqpHvEex8jP8lcNOUEl/ReS7tLDcg3
	 8OxasO7QbRk3Q==
Message-ID: <sashiko-outbox-264300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 06/11] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-6-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
 <20261211-submit-h616-uart-fifo-v1-v12-6-baf5da5c300f@gmail.com>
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
Date: Fri, 11 Dec 2026 18:39:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: 8250_dw: missing port mutex and state checks in
  dw8250_get_rxtrig()
--

commit 0210b8e23a7216a9d4e40c6831d1f1e11cddec4d
Author: James Hilliard <james.hilliard1@gmail.com>

serial: 8250_dw: derive RX trigger thresholds from the FIFO depth

This commit computes per-port RX trigger threshold tables from the FIFO dep=
th
in 8250_dwlib and installs get_rxtrig/set_rxtrig callbacks for CPR-described
FIFOs.  It also enables runtime PM before port registration in dw8250_probe=
()
so sysfs trigger writes can acquire a runtime PM reference.

> diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/82=
50/8250_dwlib.c
> index 4a06dec6e263b..c7dee5e862137 100644
> --- a/drivers/tty/serial/8250/8250_dwlib.c
> +++ b/drivers/tty/serial/8250/8250_dwlib.c

[ ... ]

> @@ -208,11 +217,88 @@ static const struct serial_rs485 dw8250_rs485_suppo=
rted =3D {
>  		 SER_RS485_ADDR_DEST,
>  };

[ ... ]

> +static int dw8250_get_rxtrig(struct uart_port *p)
> +{
> +	struct dw8250_port_data *pd =3D p->private_data;
> +	struct uart_8250_port *up =3D up_to_u8250p(p);
> +
> +	guard(uart_port_lock_irqsave)(p);
> +
> +	return pd->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
> +}

[Severity: Medium]
Can dw8250_get_rxtrig() race on up->fcr with serial8250_config_port() and
return a bogus threshold after port reconfiguration?

rx_trig_bytes_show() invokes uport->get_rxtrig() without holding
p->state->port.mutex.  Meanwhile, TIOCSERCONFIG calls uart_do_autoconfig() =
->
serial8250_config_port() under port->mutex even when UPF_FIXED_PORT and
UPF_FIXED_TYPE are set, updating up->fcr without holding p->lock:

CPU0                                CPU1
rx_trig_bytes_show()
  dw8250_get_rxtrig()
    uart_port_lock_irqsave(p)
                                    uart_do_autoconfig()
                                      mutex_lock(&port->mutex)
                                      serial8250_config_port()
                                        up->fcr =3D uart_config[...].fcr
    read up->fcr  <-- data race on up->fcr

If reconfiguration sets p->type to PORT_UNKNOWN or clears UART_CAP_FIFO,
dw8250_get_rxtrig() also returns pd->rxtrig_bytes[0] (1) or a stale value
instead of -EOPNOTSUPP or -EINVAL, unlike dw8250_set_rxtrig() and
do_serial8250_get_rxtrig().

Taking p->state->port.mutex and checking p->type =3D=3D PORT_UNKNOWN and FI=
FO
state in dw8250_get_rxtrig() would fix both the data race and the
inconsistent read result.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-submit-h61=
6-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com?part=3D6
