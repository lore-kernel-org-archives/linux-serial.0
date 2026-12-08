Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739401;
	b=CelAmRh4Ba/yy5SyPksIIsR7Az7KXfNDtnxhvOzkOYUes3IOEz/E42nBZKM1WBa2yaRF
	 2T1xGzHWIbtlUxTGXuDSdF6jDlUkE7nAyRrl4qORyrQ2tqem4yAVjNtfFbGdQwpsRbL73
	 uz3iPJJoL96NibEdL6lEU1hP/EysHYrGJ37KNIvSui1l5LzG4yO3BzNV2TUdYbj53PtH+
	 lRsM6fGZvZvecakfLj6ya+gmOJU1v1yg31jIlHbRG7vWper1pO8SpjJS94jHNZNbcDUTv
	 XDl87lujx+xgY/b/ghsqqp/X0u78srLdsQ9+RSDnGur8F8u0PrxB3qhRVgSmzRafD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CueXYePcxSg8WECQSKyZir8SGDEEv8V6h0bY2bm5HDM=;
	b=LbW7kMiyGMOG7yhbMqzZkiMShAe6jsTLjSnW/ACaQwZDnZOAFEf8XvZ0HxDTf9LsyLne
	 NHzxok0n/8jA7JHQcWyLa/hWUamkpdYzu4Ktd8gQQWJpv3NimOGkTBTWEDR2ismfgr/Ua
	 fPqXk2j+tFgTnp4nlIg1d/eloXEdeM1bjt8v/6mGrAokDZgMPP0LwLwG0aVRvUifppYBp
	 pX/D+05QQSG3PiCzo+J+00h3e19oyMURXSTqaiHsKIffHDaCgE8lgv6la1DIFChM8D4nr
	 4qN/TwnuYGnGCTzB/Y82hcvibHfOZs2dz6yVgYMDg1b7tW7HYcHEsXndTRtMeMbVfww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iGIld7Jy;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A8D606A684
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 14:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A8D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iGIld7Jy
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so7167115eec.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 06:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796739400; x=1797344200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CueXYePcxSg8WECQSKyZir8SGDEEv8V6h0bY2bm5HDM=;
        b=iGIld7JyOyeYPmuwcu31jWTEPTdAXW3BfD/9Fy6r7DoPRy6dXotlwTsKR1hyFNyUp9
         PKkP6OYEBI35T7Qe1+CaeYkn+o9BrOVOBs8FX8wjFdRqVmvGqxEswKQMGGKqdsuuNUFA
         khhpwSbSMNcwTU/9u1YQxkakTHOswYDcSXDxhQFnbWUzKAPLvlto7mj3N8q/S5VWcOnA
         SX1n/ST2Z1HoDRem3qGU0XHkAHs+MLpZclzHUPx2m5s8Szwdnqj7yt8BKgArqZSC1g9K
         CFOLD3KYer3LiNBu0Vmwbq1gl58abPg/RuJJ+vOnT5iw+fh/SCKSGmu2QmbzER+elE9T
         LoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739400; x=1797344200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CueXYePcxSg8WECQSKyZir8SGDEEv8V6h0bY2bm5HDM=;
        b=r39xkB/6/3IsMTl2NmRLmVoJ9EjdGZZs8LSGr/w73IkGCvx99eAifNgV9m4a1j0+7V
         bAyLhnEQbS28pju6k8DoYb9lFOWyFD/V5mjX3Kb2s6s/95RLEDYBS6AMZBYD1oOP1Mbc
         cXguNvx+UlwAxumzNIe+3bz0T1OTU+8PMgWvX+3/1GiLTsYEHsM3Kq86vtnPa8mhq9u1
         wwW8zURnfhXZ+nee7ecds74WksNrot1+8WQX/YwgEpriy8uHH0WfthCBbH87Sx2TgZt8
         7IFc892tnFXVfL4OL9hZ5k7kScf9+aDXlBz2ol3VoBpnZCqJXXcAjXjxeT71oBXbwEiY
         498Q==
X-Gm-Message-State: AB4q+uEs3XRbhNlYkJvZXDWfEcmbRDQ+P3TYiQYZA/NJ64YOoUgm/M7Z
	7n7rgZlWdlkpqEiOH7NUz6ynn8D27yY88GOxeghfHkFuY2YEh2OeYD6DmhidmpZ/xEQ=
X-Gm-Gg: AZFdTZdCDGEaU07xSlZ9IFNfE0JmcMYnPskGEInqn9byWi9O+dai+f+6ly9+T6j2GBI
	S5DEZubKt4xSiNRWXg5/OpLjoCCtOtn9YZt4xrF1mP/NW8frSmrd2X6Q8wWc1BoID/pw+QpQXAP
	GuqPrdGBA1nnlCSeUaftvw2lPO09SDk4MXtlvLUvD3KgulitpFDgSWXthn2mwtjosQsFdbDSkys
	OUu1vbreF+QjNP8rfOSM6gg69rxqD0VKap6rdIs9BgqrXqUVSSofRo3iWRF1UBHpvdT1fRuzR/h
	GiFhFSfxVBQskdTaRBYgpsPYvY9BstQmXmvjE/Wtj84xKUrOpuR08ua9FHH5ROUPOIklk1/zX/X
	7Zp3CzNs6+AQUjZNxt6sRn6Fn73PuRoK2Fk8S/zYpaHcw2Tcs/W4oljZv8Nh+IxKX78U7/A1DSz
	+BbWDTpNGQsaEHiFC6Me3yQCqm7wB3uZp3xzlTTP91p3kpSkMkYm2+gOA33txAEZMqNWR7tzqsJ
	4jYXsfp8sKjq9hJsCyA1TNzH1Ea4ga0vwH88CMb1dLErA0UwWUR78u6JUEuWIzsEmXjmXY58PDo
	evMbMCICWLb3h6gO0G1ianbNd/COJ85msWeMmubESzJb5P5RT5OW4TDJuMGdgT1FRD0O5JkLKO4
	6aCxOEu4qwa1yMjOt8HJdVodLGbY4itee0vea/WPTZIjWX6g=
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr12901955eec.36.1796739399646;
        Tue, 08 Dec 2026 06:16:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm51191888eec.9.2026.12.08.06.16.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:16:39 -0800 (PST)
Message-ID: <4ac52a09-55f6-4029-96b8-9093d8385d71@kernel.dk>
Date: Tue, 8 Dec 2026 07:16:38 -0700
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
Subject: Re: [PATCH 6/6] selftests/tty: test that io_uring doesn't sleep on a
 pty
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-6-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255844@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255844@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should CFLAGS append $(KHDR_INCLUDES) here?

Added for v2.

> [Severity: Low]
> Should FIXTURE_SETUP(pty) also skip on -EACCES?

Yep, added as well.

> [Severity: Low]
> Can write_without_room() race with flush_to_ldisc() and fail flakily?

It can, if the flip work is delayed for longer than the sleep. Polling
the master doesn't help with that though, n_tty_poll() only flushes the
pending work if there's no input available, and there is. For v2 I'll
have it fill the pty and submit the write, and if the write completes
because room showed up, do that again. Once the master is full the room
doesn't come back, so that ends without relying on a sleep.

-- 
Jens Axboe
