Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267578;
	b=uyFiQFTkiwj3+6ZE6xHcR9atR67fdVU3ziJdr23ADRSwlAfA55iW91/PyU86hwL4OB96
	 b4Tlg5aFG8vpERy91kFmdq9+A3LQirxpc33FvL2HxEwndaVRSC2zxkSFIVpbImsXVCENZ
	 ehkrWmQHJd1gaa9mpskVgbzjQHYG4Wz+3TBS8VMxW3E1KAaFWnDtAW9pRxUItzG6z7kyk
	 8Z7OqL3OwSMo1CX3LWqV9Z4jI/LCJvPlI+pbB+GYVC0YiaNdCQz0HYwd+1XowVVxmvR0x
	 9lpZHuM9OeoJ16sP1sKX6TyjbnTUIjDmv+Q/pb8PwDLXbvrvRIB/AKU5thNus8b6gOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267578;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=97b8+5E/vMEBOD2QYOhifEOxy0h2mudrr+fXK4+n/WU=;
	b=OXZVLqbaOo/xDcyIYcja29gGD3dGj2irPLEPeQL1wSM8AXn/LDhFXgIEa4xh8sso4SKl
	 4bEcT6ueG6DZzQdO24mZz2QdB04KL2j4v+qP6HfdcDD9JngY3GnIfsYHNjm+0mg6fNzzT
	 udlagWAYztqdqa+fxZDg3G+zJ+2jP6R73X7PzLQx0AvWqORbGfiLKzx2iAhpT+gp7VwPT
	 upSWVZxPTSgUZsD+1fa88Zmls2Q/xnr+Cma1hEEjEC+nm/AKx4U/jBy5Tw99S3Dt0sCV+
	 Fm8s6QDc4QcmHnG8n0MeZ+ZA+1rVkUHxB/ZPzjydcB2sveIf7fxp8dIyNfth/nDZ5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aCoMXnAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF25606A6A0;
	Mon, 14 Dec 2026 16:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aCoMXnAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85A01F01807;
	Mon, 14 Dec 2026 16:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267578;
	bh=97b8+5E/vMEBOD2QYOhifEOxy0h2mudrr+fXK4+n/WU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aCoMXnAMOpc5e1scbiMJFVxAiDZlkhoQ8A9wnU592TlC4/57elSEXGGZpNy5kRHQ6
	 bRhcACp0ZAymR/SX/0Fp1pyxZbPrNCVFNY5gYMOOyMX6K9BzLGRL+mO1fBRtLw/nr7
	 GBwRW+qLfOYEioYihwCX7yN5Fm49EM61jFbZONM0=
Date: Mon, 14 Dec 2026 17:42:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, Johan Hovold <johan@kernel.org>,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH v3 1/2] serial: core: do not hold the port mutex while
 waiting for references
Message-ID: <2026121437-parrot-circular-ef9c@gregkh>
References: <20261116-serial-core-remove-deadlock-v3-0-899237225221@vaisala.com>
 <20261116-serial-core-remove-deadlock-v3-1-899237225221@vaisala.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116-serial-core-remove-deadlock-v3-1-899237225221@vaisala.com>

On Mon, Nov 16, 2026 at 08:06:28AM +0000, Tapio Reijonen wrote:
> serial_core_remove_one_port() takes the port mutex and then waits for
> the uart_port_ref() holders to drop their references. Since commit
> 8ca59f7baee7 ("serial: fix ioctl hangup race") uart_wait_until_sent()
> takes the port mutex on every poll iteration to check for the hangup
> before it touches the hardware, while holding its reference for the
> whole wait. A tcdrain() in flight when the port is removed therefore
> deadlocks: the removal holds the mutex and waits for the reference,
> the drain holds the reference and waits for the mutex. Both tasks sit
> uninterruptible, and the port is unusable until a reboot.
> 
> Reproduced by unbinding a UART driver while a process drains a few
> kilobytes at 300 baud: the unbind blocks in wait_event() under the
> mutex, the drain in mutex_lock(), and reading the driver's proc file
> blocks on the same mutex.
> 
> Drop the mutex around the decrement and the wait. The decrement is an
> atomic paired with uart_port_ref() and uart_port_deref(), which never
> take the mutex; the clearing of the port pointer stays under it, where
> uart_port_check() readers expect it. Between the hangup and this wait
> the removal already runs without the mutex, so a mutex holder seeing
> the released port is not a new state.
> uart_wait_modem_status() takes a reference and then the mutex in the
> same way, with a smaller window, and is covered by the same change.
> 
> Fixes: 8ca59f7baee7 ("serial: fix ioctl hangup race")
> Cc: <stable@vger.kernel.org>
> Reviewed-by: Johan Hovold <johan@kernel.org>
> Tested-by: Johan Hovold <johan@kernel.org>
> Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
> ---
>  drivers/tty/serial/serial_core.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
> index c0deec0e6af41db10de15ccca4169c603d9cebf6..2e53d194ecfe853ade1ac6f33e047eb8ff11e283 100644
> --- a/drivers/tty/serial/serial_core.c
> +++ b/drivers/tty/serial/serial_core.c
> @@ -3266,10 +3266,17 @@ static void serial_core_remove_one_port(struct uart_driver *drv,
>  	uport->type = PORT_UNKNOWN;
>  	uport->port_dev = NULL;
>  
> -	guard(mutex)(&port->mutex);
>  	WARN_ON(atomic_dec_return(&state->refcount) < 0);
> +
> +	/*
> +	 * A reference holder may need the port mutex to see the hangup
> +	 * (uart_wait_until_sent() does), so wait for the references
> +	 * without holding it.
> +	 */
>  	wait_event(state->remove_wait, !atomic_read(&state->refcount));
> -	state->uart_port = NULL;
> +
> +	scoped_guard(mutex, &port->mutex)
> +		state->uart_port = NULL;

A mutex for an atomic write of a pointer is pretty pointless, so this
obviously does not actually do anything :(
