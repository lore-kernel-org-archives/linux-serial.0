Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176867;
	b=ZCqU7DMi9IA1GLspajUnYc7I2THMUeUIV0CqcBVpj+xCI1bosj7Oyord6vD8eV7+145N
	 wfqej9XFwuPebfAoThMGgpd+JU2q5yhckOReQpdY59wymzoLle525Nnsi1tlTwfco1UPr
	 quWo993ogcJAgUCXnoq4Oj5+RQXCY9yVm6gcXc71i9Ycwckg3qsNaPapszf1nMlN78Uik
	 5DzWN13kL63JiChnXHzyTB9DRTLvlLblaasIQQDZ3LpywIgP9Eei51qc7l8IwFD+BO5xo
	 VV8mxSvU8E5Xed3YNTdKwfvgHswGebkIaKXkcFmg6B/NWJG4N7G41X9L2pIsfwigVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176867;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xAK5+cG4gxfXi7wfVUjfMXp2gWqR/JztbfeYnMCnXDI=;
	b=zKJ2I2+AxxVrqfLP+nhXOZnFem74NnPUWiXSBYoW4FGltjjK8DMIFZPLzgfGzh/N3EzP
	 iw3nubZzf4J0TMrtPhl4g+RawPc6F/A+CLbt0D37KQGOwMXn5K5VvFxyZ3+ouYDaaO1Es
	 WmX6a7Y757UFOpboHJXR3V2rifNjhBqz3XjRbiY9wRnbdLvltsDdt5O0KItpBke/EjK6+
	 5sY+DsR71F9WBn/+CU0ExFjmDILeNzN+kCwiWORXdOEf1JhhbR2aYIACT0UGp5ETl6XxX
	 Zkr4wFw/N9FhsXtY06BrMLD2+LeEFoR9Y/W+3kX8rdKfoATtiNsGJV4wEfnMKTyBBRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e0DnEYUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9BF606A33C;
	Sun, 13 Dec 2026 15:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e0DnEYUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BDED1F01563;
	Sun, 13 Dec 2026 15:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797176867;
	bh=xAK5+cG4gxfXi7wfVUjfMXp2gWqR/JztbfeYnMCnXDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e0DnEYUkZi6lQrvNYVTzcLQEpRvqZEPTj7ngJblWZq9vL9oz272PkPOQUiAY9/+F9
	 IZm855RriCS+APGU32T9TEP9H3vrAls8pES/Mzt5tVIuKDa7Tis2spfC/b5hNpb8D8
	 DPP25FN4j+HJPND/WNX/AKfad30Y0in5OIcZe6sM=
Date: Sun, 13 Dec 2026 14:43:35 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED
 for level IRQs
Message-ID: <2026121317-pretzel-thicket-4de2@gregkh>
References: <sashiko-outbox-266387@kernel.org>
 <cover.1797168239.git.shanshanzhang711@gmail.com>
 <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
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
In-Reply-To: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>

On Sun, Dec 13, 2026 at 09:26:03PM +0800, ShanShanZhang wrote:
> PIC32 EVIC level/persistent interrupts require the peripheral condition
> to be cleared before the IFS bit can be acked.  The ->irq_eoi callback
> writes IFSCLR for that purpose.
> 
> When such an interrupt is handled by a threaded handler,
> handle_fasteoi_irq() masks the interrupt and wakes the thread.  Without
> IRQCHIP_EOI_THREADED, cond_unmask_eoi_irq() calls ->irq_eoi before the
> threaded handler has cleared the peripheral condition.  Unmasking the
> interrupt after the thread completes can therefore retrigger the same
> level interrupt.
> 
> Set IRQCHIP_EOI_THREADED so ->irq_eoi is deferred to
> unmask_threaded_irq() and is issued after the threaded handler has
> completed.  Non-threaded handlers still get the same immediate EOI via
> handle_fasteoi_irq().
> 
> This is a prerequisite for threading the persistent RX/TX interrupts of
> the PIC32 UART driver.
> 
> Fixes: aaa8666ada78 ("IRQCHIP: irq-pic32-evic: Add support for PIC32 interrupt controller")
> Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---
>  drivers/irqchip/irq-pic32-evic.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/irqchip/irq-pic32-evic.c b/drivers/irqchip/irq-pic32-evic.c
> index 3c48288c9e6c..01a18e57d555 100644
> --- a/drivers/irqchip/irq-pic32-evic.c
> +++ b/drivers/irqchip/irq-pic32-evic.c
> @@ -280,7 +280,8 @@ static int __init pic32_of_init(struct device_node *node,
>  		gc->chip_types[0].chip.irq_eoi		= irq_gc_ack_set_bit;
>  		gc->chip_types[0].chip.irq_mask		= irq_gc_mask_clr_bit;
>  		gc->chip_types[0].chip.irq_unmask	= irq_gc_mask_set_bit;
> -		gc->chip_types[0].chip.flags		= IRQCHIP_SKIP_SET_WAKE;
> +		gc->chip_types[0].chip.flags		= IRQCHIP_EOI_THREADED |
> +							  IRQCHIP_SKIP_SET_WAKE;
>  
>  		/* Edge interrupts */
>  		gc->chip_types[1].type			= IRQ_TYPE_EDGE_BOTH;
> -- 
> 2.43.0
> 
> 

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

- This looks like a new version of a previously submitted patch, but you
  did not list below the --- line any changes from the previous version.
  Please read the section entitled "The canonical patch format" in the
  kernel file, Documentation/process/submitting-patches.rst for what
  needs to be done here to properly describe this.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
