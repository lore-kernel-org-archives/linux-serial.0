Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736516;
	b=Fb2I/WUs9Q8I/RYNYeYrB9e68y0yaJMD4qh4l+VjKceBVi9lWfFcOicV58hGVrj9ZlBe
	 SDKMIFpHs0WMEMVUsOBBx/xQD6V/ZM4cPWqgY9WzQmMnXq+U4th0uQracvTf+P9Lert5/
	 iFADctQtJlOw3yaw5+2+5PHko67e1QMASqai3kynDNGLaDdLYF1z0rjFwC5V2c9th0Jhv
	 1MUEwwObxsuf3mrGFmY0kLhmTbPSbDsWvg909uNAgDSvWhymDM1k9R9ETPcpEUZgJoBd/
	 XHuodKTqgb2bj853O9HrREQ5Sn/jdn2R+S7b78ywgU+cuC40qmUbKFaqE2jxZT9Wp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
	b=R5WjezHFWCFXZoTIgcn2SE8932yDZZ1Q2meNW8T3BIgmmTKV1e8//1s+jFix8wBzleGu
	 fBA9amuTJYtmrpSDrEO/VSD0q/vNZMV3PQ2jDJpMA/MY6JlV9Nd2GqCy9KN5gq6ffI9sm
	 9kQf3LS41tJNWKsYIRVx8Brs41yqD7lR6g0r9e+6RHfJBbLlaXDzmzE7TMGUGikZg9CqK
	 /j/ZpeQS2oNmFJbKKkLbvOzBEzt3XyxpjLhk0N1/CHGPmGCL5DUfwR2TP6KM120MnY9fT
	 5gMw+pSRf1HiQ8IT0Jb/N1tEjqlus05zmI37gJwWBubLPwHwxiDuEPQj/QsgKZb4CmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6634606A335
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 13:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6634606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so6379826eec.1
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 05:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796736515; x=1797341315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=pvTcxQrBjQMUkETGQ0LZygLH5XjK9zjspGJrid5aAncclCoNfgpT7mP8y6Ej13fsV+
         FwNftsGBv+Ih8XmeNNQrQGFGDxVXTQoKeUcwOtr6PQjKR7fiE1UUnDbOEZaalbP2eFej
         g7R4ZqrHowSxYmfQmSP0wZFXOSppuRP8tvj/iMJuV8prI8L1lclhdMw5cqOscag48VUz
         8ZLWH8VioO9HEJfbS6695S2V/0ZVIDeWW7YqHPKdAzwNwiz7x1yLa05EJR77XNztLcpC
         d+DoE8T1SHhPd8vDX3Ohk2bSh+M3AtoQWyO9WltuRvDSTqz8LdQ7O9Z2wDfiFNLdL4iS
         QYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736515; x=1797341315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=kUmPNiChRb4KFH6jtiFknynflAqE5ggqNjetnQVkLstaz28hn5etzs1Agv6obpBegY
         acDWv+UqCkKNPGppAGjcwC/XIZca4yOMbcz14OQGT0WSlSTTFsxCI16Xiz2IOEXR8icH
         vPdUy8ma5MDet+eWZzqoPaE9OGf/Rky4f8RIFzDtL4mYIcM3r5QSMaHAzlX8p4x+KJMh
         De+HK2JsPwo3U52Kz87k8k8DkL2Ub3tuLOaun6oaOSeAUbUXrtg5/MCK3X+Qr4pUVBK8
         krjyfDru8sBslxjfCR4QArVrkLkZiDAgZJqbDT6kyXn2fo3OjfnHw53gEXznJ8hPGEFM
         6A2w==
X-Forwarded-Encrypted: i=1; AL+hErFnZHduqLBeM4y5W9q81vi8nE4VldHbkJVf3YbRCCANy1w2ru+ouSKLi7N54rONs7LyE98XYUSRpZWQ2Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsbrwL5Tk/UdBtMOydvB/adq7T02TDn6ElhYVH3SyuNQoohmX3
	Fhly8KBSvl+7B6/CiW6/gaxcLibEe+5/vvWVUutaJQ/yDmLEuEHb8KXR8KpWfgYLHSc=
X-Gm-Gg: AZFdTZc1fd7SF8w2MagCt3MrXyJi7bZknk9OJX1tlUriqUNAigCKtTN+NDV6RyJf5D0
	tMNL6ai9IAiEDjrXN2Vg0mKkqx/0AQ0fHJa+VXbYA+BJ9mo28Zgra8Uc9+0dECqE0gkJGWE40vs
	JoppnOFO2d+XGmgEpjmEWPGnDvjUKzq/9P9C/N0J8FcBGdWb0UzUInSO602tAjFbuwyaWAFq9ln
	RI0P+sIoUqMd26wb4hLM7fiOuSaCZEc2nzCJbjlmcaXxqffXBLSqz2lRj+4vPqg47cC7D5872iv
	NFIUJj3+WLLBZoO1R4xjLdctk2opgkKTs69XFyPeXtFDNr3r1rvAukdiAgkJkw4S8Lm9HVUOin/
	kJzwMkrRV24h8zduxC/nAN2yi0kwDaoAmrqtgASFekaWf+N6Zba0SmoHe+2lbAmN3D72xWez5zq
	m9MD2NYGt17KXSIqksA4JekbGCKxg72jYa6NVcoxflVY9n6k+haCWlnmWcHiG3g0+CxqVwe3cPV
	M1Ohno6jxkIfxRh4v32j7O/qn2TVenco1oiW7KsqkppO5mMbQrD3jGB53mknfVvawa5sn3P9rKP
	F/HqI02x1tlc37LFgF53xe5FE75mWJvEXv59dO4TQpx2edsBEFjtmSF8H2rkws+udLmtm6JyAiH
	0RAhlh9ewDPnHzthiLiVmySTzRMVwLuN7MuseLjuScA+NIUw=
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr13598985eec.40.1796736514616;
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm53667657eec.27.2026.12.08.05.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Message-ID: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
Date: Tue, 8 Dec 2026 06:28:32 -0700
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
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
> 
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?
> 
> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.

The goal is not specifically to use io_uring for tty connections, it's
to ensure that the kernel drivers are sane and predictable and allow the
use of proper nonblocking IO for any device type, really. We have a long
history of shitty and unreliable nonblock semantics, and let's not get
into the historical mistake that is O_NONBLOCK!

And while tty and model speeds are obviously low, there's no need to
equate io_uring usage with only being for the fastest and lowest of
lateancies. While it does do that, it's also just a generic async
interface that you should be able to use across any file type,
predictably.

I sent out 11 short series for this, with the hopes of closing all of
these gaps once and for all.

> Anyway, sashiko turned up a few issues, if you want to address them?

For sure, I'll take a look at them.

-- 
Jens Axboe
