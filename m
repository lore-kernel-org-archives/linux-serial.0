Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865976;
	b=aoAfNpC2jTkBO97C1VZWPtZ1CwmBj4iRs1kCZpvdL/Ag/a+sOSCxMchhKiDlC6HY95af
	 Obj+Zv0B09Vkj1a1tl08R26zTX95VYt3wc9k7NLWFq+l9cAui4MgU4cVs9CPRMXmFgiM8
	 QDvQrB5WsPcQb5ZqKiLOsR+vFU9t/NTbrbOBd8XFLN9KG7xVZFydtKvoCxNzhl+vb3jgL
	 8+KKE8azENjeW+kWH+tyW8H8vReb0Y8pKno9tfT3G+oTuR0OJVfDKFjx6LhlWpbWKrGB3
	 N9p7YjYUDicDSjFWvX+AvohoptvM+2m5xQyLtMMAIE2jF9DGgNM9L3K4tvAk+tJRqJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865976;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=wRDAcn47vA1spXtR3icznLAfKM5UepIHy7W9tWgGSWY=;
	b=SGpJlubXgcVJi2T29p1A2UnRrW0AOSNAhH1m61tolmn+yPELZkljEUT86/y0tgjS7kZ8
	 K2AC2Gui9IvwjupCixwxkN8JhAgRMINdLoA2YFFJWcNkwKm6qeqBQ9EaccTy0pFHi1546
	 tNdlu/EmGBFvjjTdRvr59QPhyC6a6q0YtSafgfvUs0tyYeuFE7ljHQa3u8KAOd60Mp0Da
	 Wa7lix/Xw5UgiiIAGjqru+6fBjcE+IVt2k2uTN+3VMYCVgYbrCGtSh8d/XFT9CgCKLxSA
	 bRlUOWvamohD6FHEfAx74i74uH+VXP6jNCJD+kG/ZX66NGwYM1v3pvidhjHIo2My3IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DY2al3af;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=695qMF+k;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5500D606A334;
	Mon, 21 Dec 2026 15:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5500D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DY2al3af;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=695qMF+k
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797865974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wRDAcn47vA1spXtR3icznLAfKM5UepIHy7W9tWgGSWY=;
	b=DY2al3afA66uZ7FFcYuecEzaS3RSftYOsezzDsPUPd48+drEK6DRWQj+tGhk0jTYMq/8AT
	rfhkv28zstTrl97u7Avb3YVxMJs2h99ku1Gzk2CnLi6V+XIGtci5Uqt2+KctqrKi7xbkU0
	CS3OSLRvBpOtDYjogNalPDbUab1I8Zo4V8riUJt0Dv9nNGRyNuw4q3NgY+LxlymguV0NVp
	RXjRs0Xx0jF4+SVnwK4n6MZA4ezEHKarHC/5iRH7+i9CIQP1Ehj4BRG9JERt4t4aj0Thc5
	bfjjfU7gjj7g9oWGVDCqNFj3qu3Y8sFiEO2h6shqhypCFQmWF/4gb53OsUrAww==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797865974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wRDAcn47vA1spXtR3icznLAfKM5UepIHy7W9tWgGSWY=;
	b=695qMF+kwdNULjjhJ4/Sv8AxETvlzYvVxrOnRGnPWqYtOJEiKcSWirNgFUx94e0AuOcHHC
	jxMHqDAVz2GnHCDg==
To: Bramuel Barack <bramwelbarack89@gmail.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Petr
 Mladek <pmladek@suse.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, Bramuel
 Barack <bramwelbarack89@gmail.com>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>
Subject: Re: [PATCH 0/4] serial: touch watchdogs in nbcon write_atomic()
In-Reply-To: <20261220182422.29287-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
Date: Mon, 21 Dec 2026 16:18:54 +0106
Message-ID: <87zetyzmyx.fsf@jogness.linutronix.de>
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

On 2026-12-20, Bramuel Barack <bramwelbarack89@gmail.com> wrote:
> In emergency context (such as WARN()), nbcon flushes pending records
> synchronously via ->write_atomic() with preemption disabled and IRQs
> potentially masked for the entire backlog. On slow serial consoles,
> busy-waiting for each character while flushing a large backlog can
> outlast the hard lockup threshold and trigger a false lockup report
> or panic.
>
> Commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs in
> write_atomic()") addressed this for pl011 by calling
> touch_nmi_watchdog() at the end of write_atomic(), matching 8250.
> Extend the same fix to the remaining serial drivers that implement
> nbcon ->write_atomic(): imx, qcom-geni, tegra-utc, and sifive.

If all write_atomic() implementations are going to include
touch_nmi_watchdog() at the end, should we perhaps perform this in the
generic nbcon code instead? Something like:

diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca88665..c6e98b7165425 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1064,9 +1064,10 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 
 	wctxt_load_execution_ctx(wctxt, &pmsg);
 
-	if (use_atomic)
+	if (use_atomic) {
 		con->write_atomic(con, wctxt);
+		touch_nmi_watchdog();
+	} else
-	else
 		con->write_thread(con, wctxt);
 
 	if (!wctxt->outbuf) {


John Ogness
