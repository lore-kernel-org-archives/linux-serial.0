Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739344;
	b=P5/Or0D7WCkH1XBkPP7vN7m1WmR9seoyY8MuQV+VheL2FnBk4uo9pFkPZLSO+k5dJ2X6
	 jsbkCrdrAf9ut/cIQHF07tgAqUN5piwYkvoa6B0wiySipmxJxHIlDGM3Ehpp8kkD2IvNB
	 IeC1//voAvKfkOSulr26HzCZCIndz5fe9foU9FyeTU9mxqpOQwmr8wrjbnu34kxq6ytU5
	 7bmH+1zVCyBxxaKwSBN2vUPigL8VQx8gF0wgh0Fp5/m64jC1pHFp8frkbxfuN7KfApDoj
	 ibWahjGAdZtp+JI5LBOuYsmIg4qU8i8/ZDlA1b4UcDNh6rZWxMObo2VyqLV5NeBTsNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RgBAPd223fZYywE7loIPyL/jvvt7VjxjHKZ8NYqgGao=;
	b=1OMmlwsJyCPaUI7d0i8skvWGK9ihCZuCA+6O8HGP8vsqs2NzNeFiLNzwLXlwinFh2rj3
	 h1T7wwfSSRmb46tndLPfqwz2NZs379uExzj36+O93Jt+a3jOURn1TX95udBbSCiZgXk4i
	 QVywyDQ/nFu4NHfYpesuNYtAgmatdnsPfunJsfrKrQ7zEG2TP/VuO5VDqjgBzyGyAQAaT
	 u1FxG/vIFz3PHBfZ/Oc7mQhROsBfpdZvXB1ohbJMla71Hv23eJJNugImHsmv1mlDlm7nq
	 ORfs0uGWOtmiN6F6Z6ZYKB4qANPI30tlOnh2ZknzBFYMU0pdWbH6eSQWsWRESpWorRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yR2zvlBO;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E9F606A334
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 14:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E9F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yR2zvlBO
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2af4c8d00so6730791c88.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 06:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796739343; x=1797344143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgBAPd223fZYywE7loIPyL/jvvt7VjxjHKZ8NYqgGao=;
        b=yR2zvlBO+WrYNpFRqY4XE7/gsxQaavqg9Qhi2CB52k+N7ZxA9AkODN3p51jFMGw9b9
         T38nv7n7HqM6vD2bMU/qoKuH+L4o0AwOWyWui0xemUx82I2KRA0jIWoE1nqv1PghxjUK
         hMYicROPxw5ZCQ8CPrkXUeGCudFmBbNFqV01WCVZ28SYSR6zNofKJ2AuZg9STljAuu6s
         pD3UROxBL1OqIS01xnXBC4XtmHrxBDecVi+ElDW6abqHRYoEcuR+PAQcGQRB/9IFffIk
         jpRs+0/hjJ1KBCB/qmkxM4ixmSHnI0MNmnj5vW7f6Af1Rez3ii/4f79eylg2/YtrYqqb
         MKvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739343; x=1797344143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RgBAPd223fZYywE7loIPyL/jvvt7VjxjHKZ8NYqgGao=;
        b=EddoeYzeDdTDoN7GOZbQPd5kL9BD4JbkJ7slUgb8dGLEG8yt8UpIGQ2cF5cZTBDju0
         u3VYw/OaokcN+bcQBUz0Snvw29MPWzgQt7SbnV5WnfSMxcFycovho/Dpmd0r0a7zgr8P
         ihFLCwAiXpEVJcVVjJel47L8Ny1AaYOa+mz1ZD7fgrn4BevE6+P+f1XdgtD3PpXAXkrM
         5rDDmOdgzgVkbx44RZRrHynx+ypKMHaoDFrz89elgt2tXdWvlUQtkHSPFm7oAJi4VgSe
         JTdyf5+NieQhCm7KDTspvgkPycOyXRhNifFHo4r2Zp/mNVgVDT2ZmfAYcc4VcushoYeI
         NwRA==
X-Gm-Message-State: APuU4Z8Z0WFY8zmCeYQFVk8Yg+hSgpT5ZrUIjiif/ZJdArMAhVRY5Ba0
	o1eUOMYST+44njk8h+34+C2xzd/v4ynR/fBDNAQ9XVLD6odubjZEdfw+zz+q5ZIlVKA=
X-Gm-Gg: AZFdTZejjVvynH3Xs2vuG1xJ0i3wixqvHgiusZjI/kbXVcBAW+Wcw9hhztoYhf67TE2
	fDsMvUujL1p/y77YgS34chRLNRKYrfVpauS7/1U4XJ2PjnUp6Ie1GURtGtEzNgw15uKIl+NCcik
	2TQH8iVeljLPRgh9/G+4kEQ53MIeE+n6/exIOBdZNrnBalRXPA7xzJ/Y8I5hzkP3YaOro+y58EN
	sk3/uRfHnDGP6DL/SKDsriyvc5fVUDwcp15pdiUfVZzkprdMXF/wNiOttzV2FrxmsxvZWZ64Yn4
	0acb0PvC7v6iytSlQFgCIRf6RktmJOXTlUjplNcqKpBIK7ANGMV/KRwfXvFyE1BcX/VZd2eEGpY
	yVQQTk3PTUUaT7xQ/9A2V8TUUxk1M5nTpEQMxDQbS25w2LqAwwz4gDZ5QewXinugn3C4T7+U99N
	7BMC5CyPxrU6nUeqllofzUVlXgEy2zYXtbXEDKhB336Iu8q7MMkTz7U8ltnD2Fy13i1XXwpC+EP
	y4JLYg2j6GcAmKRBZcoTAGGAYAkv3tn17k76gjDFBhF764Ry1iHqBZOdi7BUlClZWVfMh5TEgx7
	JtT3MHDVr+sfLEwRv7MJHbDcJiG9yzHw1Y7Dn6lU/QchQwdlnzcjehSYohiSPMslLq8gUQgXSRz
	fhFgHyypz16Cd52aRGpuY4dzwtbbq/oqlFny90Fxs+TmUaqJJAL9YkKngHcz5gRVzISZL
X-Received: by 2002:a05:7022:7f1c:b0:1b5:f446:363f with SMTP id a92af1059eb24-1b5f44637b1mr2521484c88.25.1796739342627;
        Tue, 08 Dec 2026 06:15:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm48689977eec.16.2026.12.08.06.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:15:42 -0800 (PST)
Message-ID: <7aba906d-451a-4a14-8e04-59981ff5a637@kernel.dk>
Date: Tue, 8 Dec 2026 07:15:41 -0700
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
Subject: Re: [PATCH 4/6] tty: set FMODE_NOWAIT on tty files
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-4-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255842@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255842@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is the commit message accurate in saying io_uring previously punted every
> tty read and write to io-wq?

Not quite, I'll reword it a bit for v2.

> [Severity: Medium]
> Can enabling FMODE_NOWAIT here expose a TOCTOU race in n_tty_read() that
> drops unread final output from a closing pty peer?

[...]

> [Severity: Medium]
> Can n_tty_read() return a spurious 0 without flushing flip-buffer work on
> non-canonical VMIN == 0, VTIME == 0 reads under IOCB_NOWAIT?

[...]

> [Severity: Medium]
> Does n_tty_poll() still block in tty_buffer_flush_work() under
> ctx->uring_lock when n_tty_read() skips the flush for IOCB_NOWAIT?

I've dropped it from patch 3 for v2, which fixes both of these.

> [Severity: Medium]
> Does setting FMODE_NOWAIT regress blocking io_uring reads on non-canonical
> ttys and ptys configured with VMIN > 1 and VTIME == 0?

Changed in v2 - an IOCB_NOWAIT read on a file that isn't marked
O_NONBLOCK gets -EAGAIN until VMIN bytes are available if there's no
timer. That's also when poll reports the tty as readable. Will add a
selftest test for this too.

> [Severity: Medium]
> Can concurrent readers on a blocking tty or pty hang an
> IORING_OP_READ_MULTISHOT request when n_tty_read() contends on
> ldata->atomic_read_lock?

This is what an O_NONBLOCK reader gets in the current code if it loses
out on atomic_read_lock. Nothing tells it about the amount of input
that's left when the lock is dropped. I'll improve it for v2 though, so
it'll issue a wakeup when the lock is dropped and there's input left.
The single shot case ends up in io-wq after the retries, which is fine.

> [Severity: Medium]
> Can dropping tty->termios_rwsem around intermediate copy_to_iter() calls in
> n_tty_read() (from commit "tty: turn the line discipline read op into a
> read_iter") cause a blocking read larger than 64 bytes to stall after a
> concurrent TCIFLUSH?

Same as reported for patch 2, will fix for v2. The termios change part
of it isn't new, a blocking read drops termios_rwsem while it waits for
input and carries on with the minimum it started out with after that
too.

-- 
Jens Axboe
