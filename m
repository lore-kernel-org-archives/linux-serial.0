Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938897;
	b=NtPr03WZg8DUFbnLIsfFz5iAFlX/0e5OUkelrvS8y0pLLitcEembb5s8W5RQR6H6GLWG
	 Lwi/a7zYHgJQCSP8dXR07x/hDiLDjheSqkewuDvCBRU+hNw57wm1nQ5OZxmisrpp1H5vr
	 YrbjZNYqXvguDPYIYKtmR996/L5FmVZSYG6P8BWvqpAVcOi2DE4w5D2UnbsstwrR4iph7
	 e0yP88Afk3j9ZEb0UnDLSKx/FzoO70O7KTOvNtVS/2hOsmtn4hPB0tDoc6MqkSTX9ODIF
	 rKV4l7HO0QUAaMfkHHP3d4M+Cw9xML7hmn/I3vQxFM7OduIAwxTHu+2hBMe5l2RShjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DNr/w/pIJDWRI3+3V7V2Pf5HS3/rQzFFazB6v0MWY08=;
	b=JJgi+KtdisQGSqnQPP7mFEJcynPSVFoXPoBxyIJpHec+Ks0TAvniUBh3k4xT8BARuAkP
	 6XJXeTCAOipt2k3iHgCHao9NUDkK/XHWHPSPDEFAHFRt5b7HzrfP3gOuzx+/Ek9TZWDIt
	 4UM7abSR1wxlNPgNX42jNHqo00ny9TrYtXpBC8m2/ELgW3HtPEAn4IcfLDLKisaJqrYkg
	 puzD0xe7kXUvJi97/K8IdhhiKB1rlzjUFat+LJUFo1rmPziQyLix9DGP+LG4u778Tw5G7
	 3Hffht++7YuUeBEnC501BrpJM2RvqZA9E73J4Mpvqquq55NpFBQhhxxjnkz2fwXZzEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HolSsEWS;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D976606A31D
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 21:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D976606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HolSsEWS
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so430283c88.1
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 13:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938896; x=1797543696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNr/w/pIJDWRI3+3V7V2Pf5HS3/rQzFFazB6v0MWY08=;
        b=HolSsEWSD5OnU5c7WJs4XdCQivzGVthzkEOV1NMPAmX/sUFK/r13rbbsKb9nMzCSmn
         oDeHc1ujf/Dwu1Wlv7owXK+6NlqJXsWc3xh0o/ej+XEMx0YTLvYtsRMv6opE28zTsWKc
         3qOCD6w1Sg1G8Q3awZIYIt6SXQNR5un76EWlrv+/NsPzJI5ghag9N0KrP9cqIJjaE3fJ
         Fn4PsfkEU1cpf7CR1+W1d5VcgcPDYiIWoN9SNtTGmf7ZME9EoB3AMJ/lRuX0M28tTLRd
         XI84TRobH53y3dG9rnD4/ObJ95sP6ab1p3b68kW7lGnzFEdydAkhT2IH2ExrkZaK508e
         4C0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938896; x=1797543696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNr/w/pIJDWRI3+3V7V2Pf5HS3/rQzFFazB6v0MWY08=;
        b=c4tx7OJhWPESZRlrR4DlsDtEwgVllv5nFxs5/bFdpzn6/iY48+X0I7sP9OPe48mBdT
         DY6QFgtc9xDsfStDspxgsp7wKAETJGpQhGqUrOvc3jHS5wGhfD5m7hpazHZQCKBEEuBO
         vVitJ3dkACGQCaArGZNpXD0uFNbhd7z6KTSqbR88WwfrDF9HBYC96QpDp/9GYBCzOkYI
         yrMgWXlmCpLDn+0kTqO88UphzVoJHl1hMh+RqLcdMQCQtwvsrHVk7aivCFy95UbXGmwl
         1VxFF/CZdHFGJXb/52hnp/1/Hjam4yozDy3EEo0wlzPq3Ng6DbE5K4i4qmN4s5ec6+LP
         MBLw==
X-Gm-Message-State: APuU4Z8Bvo4LK2648sIwsl9Tw3q5GUisf2gOQ6Yzbbswibq4/Xxm5OEl
	nctsrdEaeyrUVB19w9uXJUlOxI0huLuvLiUaf5Oil2yhEKehIoz14ihHzKs3wPGY1oJ6bfPv30w
	5fHxRbxI=
X-Gm-Gg: AZFdTZf1Pe90PI0r9rOdhPjoksDIsJ+AwVxb/+EMw+kMbE3sJIMTjgIeh8jgOuNCY74
	Ycz+z1jDTvY1r2l74tt7sQvPK3/+S054rC2E5NpX5z2r2b1U4CL9TrY0DaAvJ9yvV+tOnMcXTzB
	GkbkaPnfJOJVDwQ0Hk3YZpd2AzRokLZj6DRKP0iFTPbquXMg/ZTefJ1VtdqYTsTU+9RJBceRrwD
	+8eJueNZFU5YzAsN7zZFjvJ+1zm00N5+O/cz2XVS9SSezC+2x0ug6bYHmvQT0PfDQm/WnzxV5AH
	CTicFotLchtiDpknpdONZp3fBqCzt+LP3ZK+6MriRXA9BCVaIMfXk/tPF8MWp87uRC+tDTMd481
	5OvBkch7z42yKxtl6BH7gk/C+B9lWVQeTUcUKOEUnASB72UHa28GoZKd8QMwrAz8V5p8Kek9HAN
	Xj1JkNI2cmUzrcRM37e2GsXS68jcABm6MAHXKBGJg54xR24Lb9ZtCY591WADCkAm71gVoJMHl5U
	kEgD1B2qWAYE0n0NsZ1ODpdkNTxf1bOxmNwQkI/TBFvKFk7X1gJ2Z7DjcxAJnHQKa6mKcdkh2IH
	zF6B6322DcWyT1tNnN/hccNQRU4XdSiuvGiIuW5l5qfI/BMwq4PX8Xe/QhJQWfk8rYeVEKD5AGA
	237454wOoWIm2PNzZt1hl9ID2YYQTAyfZOSkJUQaS5IDlPX6V39bnjgg/mQahgPYLAG4VnqA=
X-Received: by 2002:a05:7022:b052:20b0:1b5:f642:c9a8 with SMTP id a92af1059eb24-1b614dc7fdbmr717593c88.24.1796938896245;
        Thu, 10 Dec 2026 13:41:36 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168cbc24sm766208c88.9.2026.12.10.13.41.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:41:35 -0800 (PST)
Message-ID: <11b43b64-8b24-46c3-b224-b33dc665d5a3@kernel.dk>
Date: Thu, 10 Dec 2026 14:41:35 -0700
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/6] tty: set FMODE_NOWAIT on tty files
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-4-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260593@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-260593@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can exposing IOCB_NOWAIT on PTYs strand a concurrent reader on
> tty->read_wait when a peer close or TIOCPKT status event arrives while
> another reader drains the last buffered data?

> [Severity: Medium]
> Does n_tty_read() need wq_has_sleeper() after
> mutex_unlock(&ldata->atomic_read_lock) to avoid a lost wakeup on
> weakly-ordered architectures?

> [Severity: Medium]
> Can n_tty_poll() cause a busy-spin now that blocking ttys accept
> RWF_NOWAIT and inline io_uring reads, since it reports EPOLLIN while
> ldata->atomic_read_lock is held?

Ignoring this repeated bs, already addressed.

> [Severity: Medium]
> Will setting FMODE_NOWAIT cause pipelined io_uring writes to a full tty
> or pty buffer to ping-pong through 128 retry rounds before falling back
> to io-wq?

It takes multiple writes going at the same time to a tty that's full to
get there, and it's bounded. They end up in io-wq, where they wait for
room like they would have before. That case is not worth doing anything
about.

> [Severity: Medium]
> Should tty_open() avoid setting FMODE_NOWAIT on VT and VT-backed console
> devices (/dev/ttyN, /dev/tty0, /dev/console) whose write path sleeps on
> console_lock()?

I'll have it clear FMODE_NOWAIT in con_open(), then it should be the sme
as today.

-- 
Jens Axboe
