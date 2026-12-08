Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738973;
	b=HdXc77vUOl27KUhk5QOyXz7Ne2fI2+uStxzXxhEPl85Vsad/8Ai+LrN3DPk53yLjEf0C
	 J8wl2r4j/4vlrsvVZ47KM+1xB0oXm3bz/LYWgBSTXtjeZUfwbNoU1CBtTsTnAFfimKevi
	 QJuoFeUXCuyExcZZFiNnaZAtmqLe6Zk3LssBkwVsZVUAZXfKzO8A51MMMJ7Y0T5DDTyR2
	 DC8RXSUQZeVxhHLBKb9KX0QuJggqPTFhQrctY66IAYhv9+7vPmmjwLcFXhUgprS8Wwe/a
	 qjGpprAZShMhuVEFIqt+pFGN8m7/e9OzR4LKqMP0bCMlytJJE5bVCuow8IcF184ho7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
	b=RGKB2tnq/e7EZdpPQuJ5HSAD8SzcPn1/XtiU0peddQ8qSNyjq4KpB8lzPkpRB/bK72Sf
	 GDc9h8lQpDRT6bBxaSWTzPoIT9Mgg003gEc+7Q+hN9qk0YG+seJ8RUpAYpn0WxcGNqjIm
	 TGLpjeAHWRzF2/UJB9HgDgcFKxjYqNW7rugNGxVN+Gxu3SBVGFAW7umKva4IaruU6W7Fp
	 54TVK0n0pGApTnVr7Phnyu2I2NApKsWCji9LH5h+aC5BG2gvbHLbEdJivaFCJktmizTrS
	 R2AdkGd2sUG/RqdEWjkOjksefVBYdbDkMfltlHFpT+ln5+6MCB+qb7jYcGNqKaSrTIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lnKBEeX8;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06DC606A6A2
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 14:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06DC606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lnKBEeX8
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso8234253eec.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 06:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738972; x=1797343772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
        b=lnKBEeX87AWxW3zwmgdLCkFkbS1NOoZBHuRYrk1I0d4q2naaQh7sskn25gIBBL19iE
         z8xn7PYR6fZzBsXvw3CbUqlshOAgD04d+V/OiZRozDXKLNxf/DBOjfrtCb+cOor/Nkuo
         o+XCZo+82E32PE14wIDYy9osvVvriwDuhN3vKRsQdB/0fX+Q9XDjzCuYejXUihxxd1a8
         uJ87dJMuxC3z4O5w5JkkrE/3BMotm0q1/BmyqWF2VrzjrKTIbX+OkVgtJkdy9nHeSBsq
         lFRyGv6/6MYZp0KqctsifWwN9yFofU0V9VsAkju4TmNbtYSToSd2bx8Umhtb30RZLQn8
         FYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738972; x=1797343772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
        b=kCW8opjW9b5mCu4vDha9+yuTb0J46eeNNGBh9n+lqf4KbB+ppnCPc68xUqpikFnzF5
         MCP/nw8FZnMCiaenMrWkRv0/X+aP+wUd3BwrTIDdnL42sd6gKuAbCtKhC60ESIhmFieQ
         HD/5h2DtP/ykBbxjdoBBQ3F8IkvjHxOqd0g48SMm9IZir0ZwflT4K0FbXoendFOJJfmq
         WD+rEGyOiPcmKtPp/ajSXk7sPeuSP2CX4caZ0PMHOCMQBEVrhU3VjL6y3E9s5AJXokYM
         eKl2/ipsbQvAoogEonoHyLv7q/ywo+7FVKsYs751lrVgqNZ5jIb1uai3q2Hr1g6v+S1Q
         srag==
X-Forwarded-Encrypted: i=1; AL+hErHWokUaSAGHbsLskWvYZiNhBISWCLyty7ZgNI/+otFQnemjkvhie6ZU5hDHVQob1mIBcc5Y0jMsHMg1gBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJbC/qVnnf5rQaldtNzX6lyye9+icNizOp5yqZ0eefiF1rzi9h
	kKQmXTfYbukUT+A68Ll5RS/6l5ZUcXm3A7GP+jGMVg+IkX29o2z8mwMTYF4m/Bw+Ug8KqsKZW5x
	2oEPG8kw=
X-Gm-Gg: AZFdTZcOMacycWeUbCNRYpkAB57OHP/NlokVGAW4xvMBZkQyiu3bO6e/6zv/WrT/9kB
	YgRjoUkCUe4/O8if5kzGcGOAgQO68XqqfciYDTLTPRWy0zgN+nc4YY+7owmM/brfwNvA8HOH6LE
	edlQD1CXK8T+MlrEH+oRvB1zEgKwqCcXuiG5yPWa0LjzPNpqPSpUOmeHUiMhczWYa9WO22p57Kc
	14o85GcT+yBeaf5RPFJ6EHCTEkDpy2EsU8/p8lUP/OCJwQrIfedx7q7J2PgWuJ4FF9BTIG3ZPis
	NeO0WlC5TN1vhIhmyKDo7BgpbeYg7Dz/NOfiwHA3IK31fgWkM3UnPn2YjL8pcw0OY3t5Q/Q90zW
	+gzPw+CBfO8w+G7Txb0zb1g8U46Igr2S5e1loCQ6z7XX3GLyx864k8lMFvJgczQXM7INJy9Jjj+
	H1Z2m9c7G91iLy9AWcTFZYEv02f/YC+P/1WsEmZYKmBYtsalQj+uxZ4cm0SXUbDVAU2RFzO1aF/
	G3/k5OOvXDlni/ryFI+6UardUxxJXLtpdtflC2pcwWeb98JnxhDEU+MndXu0WgLChMyQn/lX2+o
	HDchY4B0NwzyWCXL3i9CoSIvSdca6hx4lfqXjUkPiOXf0qIS55gNtl/+qjMYwtW3NHXtsnDWS75
	p3Wc4/FoWcBoCux+LhOCdUYo957JMzcupmkW2gkIHreypWPGoUJwRT1eliYQ/hp0Dsmzw
X-Received: by 2002:a05:693c:83da:20b0:386:95e7:8497 with SMTP id 5a478bee46e88-387521cb576mr13347371eec.28.1796738971770;
        Tue, 08 Dec 2026 06:09:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm57213021eec.23.2026.12.08.06.09.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:09:31 -0800 (PST)
Message-ID: <f4b11d03-13c2-4bfa-8a60-17a63030a4b9@kernel.dk>
Date: Tue, 8 Dec 2026 07:09:30 -0700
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
Subject: Re: [PATCH 2/6] tty: turn the line discipline read op into a
 read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-2-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255840@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255840@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
>> @@ -2232,11 +2199,34 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
>>  	old_tail = ldata->read_tail;
>>  
>>  	add_wait_queue(&tty->read_wait, &wait);
>> -	while (nr) {
>> +	for (;;) {
>> +		if (!nr) {
>> +			size_t n = kb - kbuf, c;
>> +
>> +			if (copied + n == count)
>> +				break;
>> +
>> +			/*
>> +			 * The kernel buffer is full but the read isn't, hand
>> +			 * it over first. atomic_read_lock stays held, so the
>> +			 * read still returns contiguous data.
>> +			 */
>> +			up_read(&tty->termios_rwsem);
>> +			c = copy_to_iter(kbuf, n, to);
>> +			down_read(&tty->termios_rwsem);
>> +			copied += c;
>> +			kb = kbuf;
>> +			if (c != n) {
>> +				retval = -EFAULT;
>> +				break;
>> +			}
>> +			nr = min(count - copied, sizeof(kbuf));
>> +		}
> 
> [Severity: Medium]
> Can a concurrent buffer flush during this unlocked copy_to_iter() cause
> n_tty_read() to block indefinitely after already copying data to userspace?
> 
> Once 64 bytes have been copied to kbuf and handed off to copy_to_iter()
> with tty->termios_rwsem dropped, n_tty_flush_buffer() or isig() (which only
> take exclusive termios_rwsem, not atomic_read_lock) can clear
> ldata->read_buf:
> 
> CPU0                                CPU1
> n_tty_read()
>   down_read(&tty->termios_rwsem)
>   copy_from_read_buf() /* 64B */
>   up_read(&tty->termios_rwsem)
>   copy_to_iter(kbuf, 64, to)
>                                     n_tty_flush_buffer()
>                                       down_write(&tty->termios_rwsem)
>                                       reset_buffer_flags(ldata)
>                                       up_write(&tty->termios_rwsem)
>   down_read(&tty->termios_rwsem)
>   copied += 64
>   !input_available_p(tty, 0)
>   n_tty_wait_for_input()            <-- blocks despite copied >= minimum
> 
> Because the !input_available_p() path does not check whether copied already
> satisfies minimum (or copied > 0 in canonical mode), the reader sleeps in
> n_tty_wait_for_input() while holding atomic_read_lock and ldisc_sem instead
> of returning the bytes already copied.
> 
> In canonical mode, if another line arrives later, it is silently
> concatenated onto the prefix of the flushed line.

Yep looks valid. The cookie continuation held termios_rwsem across those
copies, so a flush couldn't get in between. I'll make the read return
what it has if it finds the input gone after having handed data over,
rather than go and wait for more.


> [Severity: Medium]
> Does this loop introduce a performance regression on streaming reads larger
> than 64 bytes by churning tty->termios_rwsem every 64 bytes and keeping
> wait queued on tty->read_wait?

That's a deliberate tradeoff. The copy can fault, and I'd rather not
have a reader sit in a page fault with termios_rwsem held, as that holds
up anyone that needs it for writing, and with that the input path too.
The first 64 bytes were always copied with the reader on the wait queue,
this just extends that to the rest of the read.

> [Severity: High]
> Will these continue paths bypass n_tty_check_unthrottle(tty) when the read
> finishes on the next iteration?

Yes, also valid. The continuation always ended with a call to
n_tty_check_unthrottle(), and the loop doesn't reach it if the read
filled up while there's more input left. Fixed in v2.

-- 
Jens Axboe
