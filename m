Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713083;
	b=o6MD4l5HGgAXwWxqVSMLTWVvj92Q8pM1vS8eo/yB/DVAfJZaNlIXksyijvZ0LbF20H/q
	 kl+QTTeMgWnCCIthShWQQXi4NLXtBCGlZwHv/fdbF2PJw5J34bW528lwHEH4J0Rj05GyF
	 2/PLdV6T0aGFgULMe2e4jPRML3ilqOgfBUp/7nGaDZfw+rlWdyVuU1y/H9aIoZHzFrABi
	 fNBLYKPtOdFXJUvtNnqmD4QTAejL/WtQszEem5WeacP5xDkf2HBDPeSiUAV4QeQ9KU0Ue
	 LLVaW5ShxlOPVxwrGqwQoI/x8n+O9yY5e2wgLouyv3abRfOsf/83Y5pCzzLv2kboehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713083;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gRK/VaSYrITBMZOuMMkb8+Jk/9SBrry873C3ygYrLjg=;
	b=yagUj10T+Dp8Hwj3X59SUst3fWilL37B6tLxcPJVZ+lnoGzvQmfrHBZh+P38FMw1t8G2
	 P6ejrOQ0sOa+oA+GtDj2oc8GPasF8TFudBuc1w71PSNCOzN021VBb9tlDQMwVPS78i4hr
	 PQ4vIPWGuollPi/vpr8/+24DaiTEY5uJIo67G5i1DvnpEUVA6Ye6atQXy2IEpMk630qeL
	 v2N+RliZ/KXEGMfWZIZQiTf+QVD6/DWI4PWUs2LhMGeanu2TEkDG0Bl5BMn6zur8xmV7c
	 Xn8Z8m4Jr1bdxczWn7Y0wa/AHmdjhF+xOnlr/IvUFoAIcG9ZpIXPM8PeWGUdwOLRXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WlcT66QF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92383606A31D;
	Tue,  8 Dec 2026 06:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WlcT66QF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E2C1F0092B;
	Tue,  8 Dec 2026 06:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796713083;
	bh=gRK/VaSYrITBMZOuMMkb8+Jk/9SBrry873C3ygYrLjg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WlcT66QFl5ifj/yZBvBQ8bcIDzU4g0bdAdRp+V0SZM/Mp+LhT5laownM/0F9WLX2f
	 8EARWcwA6Bh/UlmN2vpxcgNeXBiqrMTaOrKbuiPURRi5b8E4zsN5+54L/OmtY2qkts
	 Xf2WWfyEkRRa/YU9ZKywSXIFIZNi/OH0xn2kp0Qg=
Date: Tue, 8 Dec 2026 15:57:57 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Lee Jones <lee@kernel.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Ingo Molnar <mingo@elte.hu>,
	Alan Cox <alan@redhat.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 05/10] serial: 8250: Hold hash_mutex across
 serial_link_irq_chain()
Message-ID: <2026120822-patriarch-drainage-6701@gregkh>
References: <20261207165913.619240-1-lee@kernel.org>
 <20261207165913.619240-6-lee@kernel.org>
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
In-Reply-To: <20261207165913.619240-6-lee@kernel.org>

On Mon, Dec 07, 2026 at 04:58:22PM +0000, Lee Jones wrote:
> serial_get_or_create_irq_info() releases hash_mutex before returning
> struct irq_info *i to serial_link_irq_chain().  A concurrent
> serial_unlink_irq_chain() can therefore unlink and kfree(i) before
> serial_link_irq_chain() locks i->lock, causing a use-after-free, and
> serial_do_unlink() on request_irq() failure mutates the hash table
> without holding hash_mutex.
> 
> Acquire guard(mutex)(&hash_mutex) at the start of
> serial_link_irq_chain() and assert it is held in
> serial_get_or_create_irq_info() and serial_do_unlink().
> 
> Fixes: 25db8ad5c567 ("serial, 8250: remove NR_IRQ usage")
> Closes: https://sashiko.dev/#/bug/linux-a01c121e-7710-47c2-888a-d9a510eb9341
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/tty/serial/8250/8250_core.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
> index 42319843cb5b..a14e31d3dd75 100644
> --- a/drivers/tty/serial/8250/8250_core.c
> +++ b/drivers/tty/serial/8250/8250_core.c
> @@ -108,6 +108,8 @@ static irqreturn_t serial8250_interrupt(int irq, void *dev_id)
>   */
>  static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
>  {
> +	lockdep_assert_held(&hash_mutex);

Shouldn't this also have __must_hold() if this is the case?

thanks,

greg k-h
