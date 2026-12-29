Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543035;
	b=t6DZ3g0mJnTrT9dYNX7CXayqdl6X85ix+RFKpo7XHVXp1n9zoa6dLcRRfnV8SI3CsTJc
	 MubDMBlG35wD1M8gX7vb6/pMkJ3dmDJw0sZW314yPyCk5UtDjW2LcJjJ9IKs0BBQ78ZZN
	 lLUBZ2Ko7aPzgOr24Wd2WmwYyQb/UwkWMye9snGNDfHGHHoaDW+8wweCDLFL09022iDL7
	 PwBNdMYywkOBJ49AW7IErYe9AewsuUhGieKSxOtlgelPFtFvlDxZ5T1mslXqDKdKGthEk
	 17KLRltib270GHK2/MPCFLJX0Ts8Bkdm/JN7lXgwpew6BF99eClOKT5xBxFQjuvCnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543035;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=CNtWUxJ3OO6ciFJ9/HABe6YpYA7ilT1iXFmBNO0wMqc=;
	b=powE/59pCgko7Vqw4FixydB7BC82P5A6IjBzHMNGqdxuzCDqonuLjZZTgnPSpzDNXnff
	 NkDEUJGyZ7evfVGVq70Q0d6NfUhGGLGmtPgpTfKeqJvsY8dVBtSknWn75dyXEtBFXIYBV
	 HaoW/5dxbYODVk86PaFN0t2U4XNbpaS1lrvjkFNKmD6fq5cl6MGJ+G/OnyddmBgmp2tNG
	 DcDaAzZgPJcF5Pe0iGzC9hDkpUumqlJ/XXPVizCTG8Tqfo2p8jc2Dk4ZEq4VunIECKvGM
	 vtLaXTqQq3aj2RbJbUkGzVSMDVQqqrHDiWljf37j+C0ztPG3DVFLZ1dWuqZMn3WUh6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Idyy87wV;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA6D606A31F;
	Tue, 29 Dec 2026 11:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Idyy87wV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798543035; x=1830079035;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=CNtWUxJ3OO6ciFJ9/HABe6YpYA7ilT1iXFmBNO0wMqc=;
  b=Idyy87wVL8r4b8droSzayR+HuTgsNrmuSLmh+tWWt+cAcj1XNIJ6U3TD
   6WpvAK0yIAxY7KUUOjl7Sxo/bIuF8tE45cussmyhZ/8AA+yqE+rUXOJwF
   1w62iy+ErW2qJIX9FMloTj+9LeI9GlHtaCsZFZ4WCMDGuyPek+8eKezWC
   PDhYHrQ5znSxTYHZgQordeCkqZC+nglL932MoP6B4bH2Tee4CILvI5/03
   gCgZki1wLM90XOnO/BviK9OcaaiJSG11IE4p3NayhioC9aAwiVgUajgjk
   FnuX9G3LuiW6sMyF72LnmYGhSK/cJrdx0CEekyUEBSnUTUj0E8XinPvIe
   g==;
X-CSE-ConnectionGUID: DydBCX4rQvyr4lur0zQhUQ==
X-CSE-MsgGUID: qI+Tb96SRKibNNBrAhKm+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7360358"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7360358"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 03:17:14 -0800
X-CSE-ConnectionGUID: fALSng+5SXy2NM8W1kjYlA==
X-CSE-MsgGUID: lQaQHa9hSmq3kcUGoWVEHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20770603"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 03:17:09 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 29 Dec 2026 13:17:05 +0200 (EET)
To: "yangyang.8776" <yangyang.8776@picoheart.com>
cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
    Jiri Slaby <jirislaby@kernel.org>, 
    Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
    John Ogness <john.ogness@linutronix.de>, Petr Mladek <pmladek@suse.com>, 
    Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
    Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
    LKML <linux-kernel@vger.kernel.org>, 
    linux-serial <linux-serial@vger.kernel.org>, yang.yicong@picoheart.com, 
    geshijian@picoheart.com
Subject: Re: [PATCH] serial: 8250: Clear and disable FIFO before clearing
 interrupts to avoid PSLVERR on reading empty RX FIFO
In-Reply-To: <20261222120842.67051-1-yangyang.8776@picoheart.com>
Message-ID: <e43592d0-1aec-b137-221a-880bb05aa21b@linux.intel.com>
References: <20261222120842.67051-1-yangyang.8776@picoheart.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 22 Dec 2026, yangyang.8776 wrote:

> In serial8250_do_startup(), serial8250_initialize() writes LCR.
> For DW UART, when the UART is busy, LCR writes can be silently dropped.
> dw8250_check_lcr() retries the LCR write up to 1000 times until the UART
> becomes idle. This retry path calls dw8250_force_idle() ->
> serial8250_clear_and_reinit_fifos(), which programs FCR to 0x81 and
> enables the UART FIFO early.

What?!?

NAK for this. It's based on some older version,

$ git grep force_idle drivers/tty/ | wc -l
0
$

> The second serial8250_clear_interrupts() call within
> serial8250_do_startup() then unconditionally reads RBR.
> On DW UART with PSLVERR_RESP_EN=1, reading RBR while RX FIFO is empty
> (LSR.DR = 0) triggers PSLVERR. This causes a RISC-V badaddr exception
> and kernel panic.
> 
> Fix it by calling serial8250_clear_fifos() before clearing interrupts,
> which disables the FIFO so empty RBR read will not trigger PSLVERR.
> 
> Fixes: aa05931abcfb ("serial: 8250: extract serial8250_clear_interrupts()")
> Signed-off-by: yangyang.8776 <yangyang.8776@picoheart.com>

Your Signed-off-by does not meet the requirements, please use your real 
name (like you would be signing a contract or a document).

> ---
>  drivers/tty/serial/8250/8250_port.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
> index 36b2b0a2c05c..df1097707adb 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2382,10 +2382,14 @@ int serial8250_do_startup(struct uart_port *port)
>  	serial8250_initialize(port);
>  
>  	/*
> +	 * Clear and disable FIFO before clearing interrupt registers.
> +	 * This guarantees subsequent UART_RX reads happen with FIFO disabled,
> +	 * preventing invalid read side-effects such as PSLVERR.
>  	 * Clear the interrupt registers again for luck, and clear the
>  	 * saved flags to avoid getting false values from polling
>  	 * routines or the previous session.
>  	 */
> +	serial8250_clear_fifos(up);
>  	serial8250_clear_interrupts(port);
>  	up->lsr_saved_flags = 0;
>  	up->msr_saved_flags = 0;
> 

-- 
 i.

