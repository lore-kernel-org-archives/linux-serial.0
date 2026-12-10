Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938809;
	b=npNdqcOrP3KtuE3ZdvpRhghZkr1AhG3zeqH/lAlDwmCOer4qWtQIsJqmp4NEdZFpHJ83
	 kpcgDisIl46RrZdVR5kIs8WN9vNUT1g8MgMTT2DMeOQRMJBXz2P19fJdXRYAi7foyXrSZ
	 XmFSDIGDijDmraUO4/afGXlyGipydC5b7FlWHk4Qqc+GGxydJLIqT3nqmVcxaL6/CgcTJ
	 oaIMBB0KvR1B8/t0sNlnMV2apRo4w1VePjBHgz/s/TLL8cRfLjrOIyKCnk8zYZ1j3BQ+r
	 6eG/fkVhYzg7qo7wJAC18Bbi2Pk/eU2voR/Dff3eAb2vC2YQOFovNYIPOzMiA2tpyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
	b=W8eBb5WEziaVJdi/tcLReVN/CEDadfQcnlvdWcy0VywHY3F9Xpb38+PelKJFcUl5duvu
	 c7/13ga2bXS0/eDpWK8C4CXdY2UxfquamAjRTV2+3u/Oe0YXTRGV/OUqYq31hAIrUCVZQ
	 jOxpTbriNumKIKsN3Ch8EjeQU+P2IkDkWDhoQKh7zjM29CPv3fm95wczN1UQVsPdUH4ZN
	 6JtJ0N+bctSlu+kRAcq5Vsnkz6c4a3ucdvh/pxsUS3pmLPfIy/+yJ7hR+HylQY9H7o1KM
	 r0USfrcTFRxt5rFcvyOmi23Pd7kQIuGTCVOwOq/vjgqReIJZehgZE1qbAvLyGBYxdvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MLc9d297;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35D2606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 21:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MLc9d297
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso45889eec.0
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 13:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938808; x=1797543608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
        b=MLc9d2974kfADpy1uPvqSq17MK5AgL6XyXWlUBO/iW5xwyyT/PSUaBFeZFoTQmzZWN
         +OBMhA2m+mNq0LRNBnsYJOrJ/xMYDXkFnlnLmT6nkPctdAMrT+IbYNOIQybtkPI8rh42
         S6ggx+KHlz5j8/YRGKei1Hedj7r/d8WP023MPEwqboTxAT5XpLbb+ds6gu+IYEzBJghn
         FzNuBluqHH2fV7/mWx5a6uNmbsE9w30DSZAQLDzczvPRzbsIC8/mhIO359UaTQy7g3MN
         lrMPUyx4tX76S1ETTJ50Mpo7LQ37CAuvZUo0Xw+vXsEp9kqfXkHi+MmnwEFKBX7iHY3S
         SmCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938808; x=1797543608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlHa3GZnGGIq5UACdVORy6klVLoL3rRXBHkXThyMOAI=;
        b=OhC49awzOHM9BYv+E8Ibw1k28YbKkyBqq1yjCyq56eW0jj6W2NKqwHswqItui66dRL
         wzmV3TkGw359KfimeFqcvVmCluVyJIT6eAuIV8IqniPq2n249WQYljr387UwCFp+Exsc
         wouUlDw8y6lw77V2wWxrT2s/7boeSIqMOY5p0seori9t0nL8DjVERbD51q1Eh6o5KyJH
         lF1ceR2JwxBmGq9veBsqKQFn+9RLTMiiL6jylV7E0Rhnufurp2hnxFT7XsvQSwDzbbgb
         9hJBttzore+2/Tclrj49+kEGaCdhDHIex5DmPlE+l3sil9WJSYIHG7fR6eJL6lv9KldE
         LEQg==
X-Forwarded-Encrypted: i=1; AL+hErHjjNqanSP47dCt/wcAp+5+SwrgvSfiY5fbuD8dsuCIZIgP0jkN7DHHIRIcBDvc46jissG939TI1WGN49I=@vger.kernel.org
X-Gm-Message-State: AB4q+uELQdkfKistZQpud4jDyZIL3yTrKNHFlyjZBwbD00trMwbUO7TJ
	Wtmito/15Itgwi2s34JlQKFRAbFYtBu3iSSaTOz87sO7ZQhmwFG9jLeVknGZf+743wk=
X-Gm-Gg: AZFdTZenk4qbm6qxJ3b/H423ZHPFVs8ROMxTU6/066/a4qDCw0r19y03Q2KwZwnI5mJ
	dVRMcRq+O9m17CkSwn0RrS2TuyNYTpwHUBgfKn+vXY216CdozNpDVzACVAN7bFJCqYSypTyK+G9
	Ge1p4rXVuTIZ+pX1fO1S2XN1y8gSzP/miYQW51ZqPynpeZNstuDbc31toU+wjkswsM2K4hUM5BS
	rGj72V4FRiN/2GxpHN/VNnxNzq2HNoK5eYpywXrgF2qJ1kuouTuQf8bilRk670rsPXC/zmPIa+R
	S5CujBRGsKXIPTc2z0JvwkHv/ipjq2/Hq09vmLDRBAhg+IAvC9OI7O6YctpENCmG8/dadpttrAp
	fpsV6tqmHDXgmF22bHUfNwY/NfXbyJBwct6kipwzXJZ0OXH08ON9XXZ06UWrCRJ5oQDmPgExRnI
	O7Q08yfPM+YYAUByNjvj/QTfTWiu2IurJxCkZtlRHMedsdrdCGx5axgVpoXySWoyRDQRqFzKnuy
	uB+DWGgRaWTyuoIY3969/lJmc84NUto85K2VuHWRSOAOAr/e7saNyGyUCgu6vMPYdFZq/eowSGK
	gKPkmVH0FKE4dnPGIzBEBX2BlEmHSwU+3hjZDpS/X9E9DT+l649o3ikwzXW0pnQ2fgpxcywmCQg
	2eS2iZa3oeldYjmzAnWGvMjsbEX6FWWsVX44lemnYqmb6/ZcGjRN9WgdPBeDtumQJrVZKbg==
X-Received: by 2002:a05:7300:6417:b0:387:43db:4d9 with SMTP id 5a478bee46e88-389e3623321mr419748eec.16.1796938807602;
        Thu, 10 Dec 2026 13:40:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46ae440sm373512eec.20.2026.12.10.13.40.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:40:07 -0800 (PST)
Message-ID: <5e08a137-a551-44e0-a2a3-fb4fdb891f18@kernel.dk>
Date: Thu, 10 Dec 2026 14:40:06 -0700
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
Subject: Re: [PATCH v2 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-3-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260592@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-260592@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does returning -EAGAIN here cause contended io_uring reads to spin when
> n_tty_poll() does not check atomic_read_lock?

Same as for v1. That's what a nonblocking reader gets now when
another reader holds atomic_read_lock, poll has never known about that
lock. The io_uring side is bounded, it ends up in io-wq after the
retries, which is fine for a tty that has multiple readers going at
the same time. No need to change what poll reports for that.

> [Severity: Medium]
> Does gating want on !time break blocking non-canonical reads with VMIN > 1
> and VTIME > 0 under IOCB_NOWAIT?

I'll change that to return -EAGAIN until VMIN bytes are available,
regardless of the timer. With the timer set poll reports the tty as
readable from the first byte, so an io_uring read retries and then ends
up in io-wq, which does the blocking read with the timer. The selftest
now checks that the read returns all of VMIN for that case.

> [Severity: Medium]
> Is a memory barrier missing between mutex_unlock(&ldata->atomic_read_lock)
> and waitqueue_active(&tty->read_wait)?

Don't think this can be hit at all. I'll spare you the details to avoid
arguing with a but, will switch it to wq_has_sleeper() to shut you up.

> [Severity: Medium]
> Does this post-unlock wakeup miss pending packet-mode status changes and
> hangup events?

...which is what a contended O_NONBLOCK reader gets today, but it's easy
enough to sort. Current version issues the wakeup for a pending packet
mode status or a closed other end as well, and without a key, so that
it's not just for EPOLLIN. hangup issues its own wakeup, and the reads
don't get to n_tty after it.

> [Severity: Medium]
> Can this unconditional wake_up_interruptible_poll() cause spurious wakeups on
> every partial read even without lock contention?

It's not unconditional, it's only done if there's something left to
read, in which case the tty is readable and that is what the waiter
gets told. An edge triggered waiter can see that more than once for
the same input, which is harmless.

> [Severity: Medium]
> Does returning -EAGAIN on ldisc_sem contention need matching read_wait and
> write_wait wakeups in tty_ldisc_unlock()?

I'll change it to wake both wait queues in tty_ldisc_unlock().

-- 
Jens Axboe
