Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310605;
	b=MFMypdp5VUWnItglV4eCyqg2nY84cMxYwA+ilAlQomuayCUl0G2uBb2eL6934l4UcW5n
	 aAoltgxj3agi5z8sbyZlvVxbhuFl/nEUBdwPeeKZUM2B7Y2MX6A7dC/yFcc1ENaFdK3XK
	 qPXy+EQjh7Jdw//k+8qhg2kuyalE11LKNYEmhpWBSEpmqusbQcUBJ++3cciul9UBSyY08
	 r+P+/daWB55YAaCd1+DhY5o+6CUq2v36MsBTwuSyf8aLNhp7MNCd1vuh2hOUZfsHuwHP3
	 Oz5DlBt2lE0CmbYgMn8hc1ac+2gkLcvnZJXq0kWY74cvxmxbzao5vETvK1xNpfx26RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310605;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=ymoUUTyeZ9aImEmkVSYkJC1MiCRVi+qD80ILAUhB7Go=;
	b=1dmOOoAN3KvATVP/mDk6qU/yij6/ICJsr1zGGtsX/WodIFDu/nO2D35mSaIrOIuCM2Nt
	 jEDvKInj2/OGY2re7Vid2bOkdOoSdDNN9Q7cYegGH2n6Wm65GfvPhvXQuGEMLoQ7EqEa8
	 Rc3vcmkR5pN/4knZrkCfekHpf5nwV8O9WnUTIjsExWWkgUKaN6SVaEJnAoc5DZpm7DKyf
	 0YZiuqhU2X4WpqQFsuDj4u13x9SkbeGg2M7SqzNptXAsSruOQ+srVPnZgv12H/BynLKI/
	 PtsPxkHTUj/GnUT+bTvisuvcjJFptfQB0eZuUJuMMTUWdvrm960xVwXM371L5cCkbvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xYToWjgh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZO8cfKqm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEF5606A31A;
	Sat, 26 Dec 2026 18:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xYToWjgh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZO8cfKqm
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798310596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ymoUUTyeZ9aImEmkVSYkJC1MiCRVi+qD80ILAUhB7Go=;
	b=xYToWjghNeP9+J9+XfIt/aq6Ke2944DGsbEnfx5wwfu/fPyiYtAHboDRLcAMQjsVcipoRp
	nQu8Rm3+lVv6cHoTO6QpAFAGq40oT/fA6f2eC9xFufDgA9TdWa/1diCPrI9kCDxa13SGKg
	GggWaerGg5dblj5EFuJCJ/drKv/tMPH1igPHFgMioV9akMCA7HBWICijBAdf357xG7VsK4
	NVbT0TWGli28atooprCH6+LZnrtX6ZMSPRA3Y9g89D8AFVkNPjebjPVyd8l2Y1deefvoHV
	gOwNDVhq1Tz4+2Q5GfY1fR+Ll76iCSv40tZp7J0hUjJco9PeZSc1C9DD2FUjsw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798310596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ymoUUTyeZ9aImEmkVSYkJC1MiCRVi+qD80ILAUhB7Go=;
	b=ZO8cfKqm11JaEYoHWUwPCKIDf258Qmdc2/IaLHZbI5MmTVc739yu5ILQsAStx00twv0F3B
	LWmM7xs8u0kEn6Cw==
To: Bramuel Barack <bramwelbarack89@gmail.com>, Petr Mladek
 <pmladek@suse.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri
 Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, Bramuel
 Barack <bramwelbarack89@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Steven Rostedt <rostedt@goodmis.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>
Subject: Re: [PATCH v2] printk/nbcon: Touch watchdogs in atomic flush
In-Reply-To: <20261226114655.53118-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
 <20261226114655.53118-1-bramwelbarack89@gmail.com>
Date: Sat, 26 Dec 2026 19:49:16 +0106
Message-ID: <87pkun7uij.fsf@jogness.linutronix.de>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-26, Bramuel Barack <bramwelbarack89@gmail.com> wrote:
> In emergency context, such as WARN(), nbcon flushes pending records
> synchronously via ->write_atomic() with preemption disabled and IRQs
> potentially masked for the entire backlog. On slow serial consoles,
> busy-waiting for each character while flushing a large backlog can
> outlast the hard lockup threshold and trigger a false lockup report
> or panic.
>
> Commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs in
> write_atomic()") addressed this for pl011 by calling
> touch_nmi_watchdog() at the end of write_atomic(). Move the
> touch_nmi_watchdog() call into generic nbcon_emit_next_record() right
> after ->write_atomic() so all current and future nbcon atomic consoles
> are covered automatically, and drop the now-redundant call from
> amba-pl011.
>
> Suggested-by: John Ogness <john.ogness@linutronix.de>
> Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>

Thanks!

Reviewed-by: John Ogness <john.ogness@linutronix.de>
