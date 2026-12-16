Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427953;
	b=yQzk4h14uYSEIh59N36uLY23572BoEPY25G/EldukuIQDUwRzLXDt+TydnNCI98S0zP4
	 P4AbZJIf817MvK27RzgOtD98fMpZKmZ8j7teIRGjMfXk3WDbIdZAdrPGLNJiOWkNtgS3V
	 ip8WKliHY61Ec6Q5wrXl709KTJiaO9wRwyx5XFRRVkWCRP2t7gOSw9WVmvo9L/I6aiCTI
	 ghX7LYDqLkM4oDriHzOpMAz0HCJLkJK+pMYBfjq8J9/b73E+gYq12dxi77uDnEPdDRlxm
	 FcF3is+KTN3cbohpiz/qRB2A28eKZDKp/iYOPRoGW9hkYzqd8s5kEALtI9GR9DuAumQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427953;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1DA2LWz5Cuxd+ftAzBKn25maXq2JyNM10WnAj4WVLcI=;
	b=LRxSkYCilozWsT8hQUt/ULd17lOUrDjTyGslymij66an+GV1v3Uc0kuy3VdbIy+81MEb
	 H7G4UzzQlAnIi1vhkeJb8ttH7h3Oz3UOOQlH1CUtnplgzNU0Et/IYXyta7db0liiFbv3n
	 C+nYaAudjk8hMYv3S4fMe005ftJXH/SV4AGo1JIpmIXkH/czL2kCaekuH9UVpSSLzABMs
	 N6XHVUDrOHVK521zRwaKPXxMuGH4OXdg+oBiEtWfJ4TZwTdHjPhhbsMSPXd/JdjW0liPw
	 f1sw5T146DW9ns+hjo+TZVOpt0FO0XHPGuWf0NIDXqnjuX24DWKIz/95CPUwPFnOeDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EmbuPmZq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ojilt3pN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003B2606A320;
	Wed, 16 Dec 2026 13:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003B2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EmbuPmZq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ojilt3pN
Date: Wed, 16 Dec 2026 14:32:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797427950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1DA2LWz5Cuxd+ftAzBKn25maXq2JyNM10WnAj4WVLcI=;
	b=EmbuPmZqmSIae1r0Znjbc9w/3S78hRlEzoAmYwEb+Jq4L5BSYHo8BZozGF38U3Rcdjusov
	xSf3LFbBv/uxSX+MqoX/uTdQO0Gn9EUCesANXUEoMpsnkJ+qeTKPOKbChRsA0y63SzKB2i
	i1ffdk76y6gotwMIrjDSZ905FrGspTYO6DMuCsPtVKFNYrf9o7IlKcszzfr/0w+DnGcSiV
	RUSAgBF4VEGg3Azwd+4S54kuRP5AfpdlmDyerpARgvDQd5tUXQiNlDosGDVlPVLQjg/VXV
	QZi1Y6t7N4YlWS4NeEfbgCWR5ELYuRY95YTzaSI08VazKvf69jX2nRaivZmTlA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797427950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1DA2LWz5Cuxd+ftAzBKn25maXq2JyNM10WnAj4WVLcI=;
	b=ojilt3pNdfvkZEL1Tdo/f6Kjk/u184bqnDtdtkddmKsFA3fACVYdhWkFUvusYS80Vi0RTW
	kVKrjL1rr7c4FAAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED
 for level IRQs
Message-ID: <20261216133228.oFIdlLnp@linutronix.de>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
 <20261216094352.137749-2-shanshanzhang711@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216094352.137749-2-shanshanzhang711@gmail.com>

On 2026-12-16 17:43:50 [+0800], ShanShanZhang wrote:
> PIC32 EVIC level/persistent interrupts require the peripheral condition
> to be cleared before the IFS bit can be acked.  The ->irq_eoi callback
> writes IFSCLR for that purpose.

This information is based on the comment in pic32_of_init().

> When such an interrupt is handled by a threaded handler,

forced-threaded handler or ONESHOT mode. If it is voluntary threaded
then it is different.

> handle_fasteoi_irq() masks the interrupt and wakes the thread.  Without
> IRQCHIP_EOI_THREADED, cond_unmask_eoi_irq() calls ->irq_eoi before the
> threaded handler has cleared the peripheral condition.  Unmasking the
> interrupt after the thread completes can therefore retrigger the same
> level interrupt.

This makes me wonder why this behaviour is not default.

You might want to combine this with IRQCHIP_EOI_IF_HANDLED.

Sebastian
