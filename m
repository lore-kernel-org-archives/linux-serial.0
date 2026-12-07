Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682885;
	b=f8efncq3W/h1gLQyzE/UWxr+izcC8ArgNSZKDpitbf4mCLck5pGcb8MMYN+OcDPX9O9v
	 Z+UmDr33rycmDgaWd6Qz5lzFgM9L39VfV5R8N47xNrpL+2I9KbW7SPLJ6VDeHuTZMybKV
	 0yz7k/tR/RwkCBQxaNneAwP+RWKAXifiu5BdllyXbq1aRNZcdtFy0twkWUtqAPBYYb1i2
	 IS2CDTokoPJLNoDmWL+oZbEPlL097FjmwYDYwyjLnV3yaQNY0O9fnwNYiYul/0z5i84RB
	 hP+fSMpM7LSW3/+Jh9uXL2W96gzew6wsiA+7uqHPVyxGydPSwdJfYOi7Dbrp4hrX0ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=98YZvp/ufeV6eq8qviMdclU1hxeMsanm3L9ce4TffoY=;
	b=QaWQwVZvfFaAhw2LBGywpwCdzTIUSurXVD9p5f7sWxuHBkmgN1/U0AfUCK54lMU5AFh4
	 x+CoNoSaWIqQ9gvQqCbiKEbc9+/6F0IZtW3WSoTTcPbYX7tbTjuozKvKJKSaxfr4gDz2Z
	 IPB4sREMw/JcdEHyM5FIPK14BJxQ5gIfRyc7NEkLnxAw0QFbWZ+0qw3gJIIdFywrOXJD9
	 XY48HAWcHsHzpOpztFDYNgtlP47ek1NvJMTK3/KANgiI5KY1gvIAbwNexc3tbRq8QlbJ7
	 qG5ex6wFSZuxR6JJMBHPItOfKEVFeWUASOR2acWS+Ieu39KYS+PG0y/2XlWHAXJHE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyASoREd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F4C606A31D;
	Mon,  7 Dec 2026 22:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyASoREd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192D91F0093B;
	Mon,  7 Dec 2026 22:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682885;
	bh=98YZvp/ufeV6eq8qviMdclU1hxeMsanm3L9ce4TffoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GyASoREdR6kG05j7obotwU78dRDJupK+ZM8Cfgf/9+2Nc3KCslkZi/iGn8wUC/KIT
	 q4hDwtZa99fJcRBcuNlosyOKcl0qCBDczXqW32YXw7JZIiBf0wJmsjgqeZ7hvJih3t
	 mu5CnEDRjajfSmfqoqrwg5VRpoHZly3cMYINyvJ9rrymuGKyjSRksPEaTThvZDZv+r
	 CR9NDlxGC5+XV9RGoihkfuSuBTsoTOo4tvWUxZG6/7gty5zTxe36GFutzxvXCEGNCE
	 YPxuSaDBwmyUAHEDZ+J1EASFjSDqhMQgUFPkte6gt456KJA6kTairou5Em+7rEMuVr
	 1amj7PUSRUxzQ==
Message-ID: <sashiko-outbox-255300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 5/8] serial: core: allow drivers to reserve flushed
 transmit storage
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-5-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
 <20261207-submit-serial-8250-dma-cancel-v1-v15-5-89aa2d4c614c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:34:44 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: core: uart_startup() drops pending x_char when TX is
  stopped
--

commit e3a4c16cc9fb9c4009bbbaa7b03d6d4560a84925
Author: James Hilliard <james.hilliard1@gmail.com>

serial: core: allow drivers to reserve flushed transmit storage

This commit adds uart_xmit_block() and uart_xmit_unblock() along with
separate TX readiness tracking so serial drivers can prevent reuse of
flushed transmit FIFO storage while asynchronous DMA transfers are still
retiring.

> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial=
_core.c
> index 98c78e2c7e875..f8d9cec194a60 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c

[ ... ]

> @@ -379,6 +450,11 @@ static int uart_startup(struct tty_struct *tty, stru=
ct uart_state *state,
>  		return -EIO;
> =20
>  	serial_base_port_startup(uport);
> +	scoped_guard(uart_port_lock_irq, uport) {
> +		uart_xmit_enable(uport);
> +		if (!kfifo_is_empty(&port->xmit_fifo) || uport->x_char)
> +			__uart_start(state);
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can this leave a pending uport->x_char unsent when transmission is stopped?

uart_send_xchar() queues uport->x_char and calls uart_port_start_tx(),
which now returns early while state->xmit_ready is false.  When
uart_startup() later runs with uart_tx_stopped(uport) true (such as CTS
deasserted), __uart_start(state) aborts and strands the flow-control byte.

Calling uart_port_start_tx(uport) directly when uport->x_char is set and
UPF_DEAD is clear, while keeping __uart_start(state) for queued FIFO data,
would match uart_send_xchar().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-submit-ser=
ial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com?part=3D5
