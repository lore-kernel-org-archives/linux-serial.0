Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938612;
	b=f+aGQiixoZGhrhSNTNCsSwPlZdpaFLe0agg8mBDhGsYT1VBbR6qgSkrCCmxD4BT1WBit
	 mtZyB2BKzW5luh1BpfaG9PmDiXHzRxmJrSEfZLwq6DofLsirbNgx99X/KW642wh31K/u6
	 K262upzQWUsd53Hal+b7PMakYcSWmGOxRE9uOaBFdQIvmuNiepYQjZ+MafeZMTJ/oQDYF
	 5IgeJ8wEvjmKQ/Q9uw30ceOD+LD7ZYH3QY5k+wV2umutknJ+1OnWv1FQf2281hjiSsSNo
	 enyXyCEY41xdvYUi87hu1//5mvCjlB+UAiUZBB3rDeBsI/yG8fiBx3igDmxUjL1GYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
	b=jkkUVh4rq2GchIrsFeOVU2bliO4DojrharmoeTNwiQ9yo9TJeUYWwVQXH+K/GYRhDicJ
	 o2epKf2yLZYC3ZeiqJc3phM7PaCDqT+KdSlArbkP4HgCC00Zpz7NUIwZRGrTSx44XMZV6
	 ZV96ZHSAAdenHf1BS0VwmPJBb6m4GExtbFkYToG0XFQYlmgsqu4GKmWey2RdL67qGVjKY
	 qfq9IHZu7a4os8858kIT0e/AZmB6JBTDROtBlX4R0gvY+soVhR5aFOcuKE3XyURJ6IvCQ
	 85/6GaQ8hxiptzAEH0cXRB/WlDURoI9wySjWZB/WCcyEhgEKcYazib4duRXmC51WXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O4tAkInl;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76860606A325
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 21:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76860606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O4tAkInl
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so408459eec.0
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 13:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938611; x=1797543411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
        b=O4tAkInlFF2MiEFziuSaD3XYQn8POgCvJorY7JkHhcOLL/3z1EsJErHLV34Exn3xdv
         NZz55VdiwX8366Tq21ZngWmtD0WIiPEdLCNOyqo+0VyNYkXZ/z2fUE/qegKSuTHxkYJp
         6e49m59ilCZO0MVpnCaNEfL8KS/JsrJ+ips9CZeRMwQejt7aIwFlpBPrMnBPP51pcRCv
         i4Zc74FcH4g1ibNYG9BE/EoK2G6+08H0enZNhlr84q1FV9Zb93DQ1717IGs7Puyj+VaG
         BDySpddOudStg/WyDZTG6hsOIJsSH1NhtDIgNXM0PasizIkAV3VS3bMf///dydNkYm/P
         A9tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938611; x=1797543411;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
        b=OtW3vfoyeZTjRT7Yv2mMyQGNDtoJ75zouL2OdF4wMRsfBmTD+BBT7PHwwjOr2fFMt/
         ju+WpvcEX7uag3qKNutJbx8bClUbmzey4xClZhFY26yPCFUvBBfF6XiKPXPmC/9ru75B
         CaNemyAMl3lm9Ll2eCIRdpO4ATvqy7wEnbYKGXUqUUh/ykCnHrAvDS1PsBxchE+MHJx7
         gE2nE8hT8G22e8CB8dUNlnzZYLmNR7BQURgF6D2A/DW6D0kqTr3SoGpANg1E8RbgKvhH
         GUO0fLBumckPK56TussiahlYGHRteNNAuQkh8ipn+TbsZF3bu+6WfZr1ZqiUGwehxufd
         MzBw==
X-Forwarded-Encrypted: i=1; AL+hErHMF1STuoRuHjKpYyUpxGKrinSC78gDyW7KIQ6qZj2CyTRpVTpd8tduQIPVUYYCDtirxJAtRztiUFd1B/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHABzb/yqm9FbEoTpUc2JsguZR7ydfvHF6yiTj+A68q2TLFIlWJ
	Olhm8FNHMMR5MDof08JYn22S0eiR2iZdxdG0d7fHmsYeUnCeJnmAQGTOs21lD25z4+mBTSD22e4
	INXSrhmM=
X-Gm-Gg: AZFdTZfKQmIdW7v2/9nBc7kThCpflzGX+doo7Jtqghn/ORYypyslpN1SmKoSbRs4eSd
	LQUGsWsxFFkgaejuqZpcbSEHmdsGgbkWPkbEKf8n1UFB02gVv7eyoHrCbM6Xt8Ksl7TuVgTy/JU
	9G3TBvZ1g29pPExr9UnDo47h1QvLn3u4SuWmrL4z8pkBKg/cNrZDcOYP9IVZPBKeeq7vB4sNzMt
	MImWOvWasSxgohpuwWqt78LqT0umg4pMh9+dQnCQeJwfcVunVmTiL+EulToObmvPfnCTWm+TLQ5
	+zIUE7clWsjsdJSjsAtKO5QNZGu18A0no7S5NVwAsJi4uDN/scIPl4aQ8Exq3KTgxKLIMMCZ1/C
	19y/rdwH7as9HroAJQmo90xdpJVEWZyptWmPKBMbIpSflvBd3oOoiHfxRxsfKDYnmmXQnpmqkjD
	QkwPj7MQptRrVVQ3dTqr+ulCH37j4Q3O3MqN8SalWDwOHDqcgbIjLuf/sRmVQnjS7rdSNn+WPFI
	eQHxGjbGh489RVZi1F0eYm4ICj5xZM9LO2J8ZKMf7xP5ul/J+Zt+ve7H9tKNrSud1UZyEcVOSG/
	f36OKMx+Su4DfxzkbMrTWKXOuFjhtvSHUarTgbd/FzJTvGQWudgEEorQP6keuC9hdG8Ukp9cf4V
	rpwwkPa05GNqhDGfGPlGgz7n+Y3Tkox6s50y6QPXlOOWBkOKy
X-Received: by 2002:a05:7300:220f:b0:369:21a:dcca with SMTP id 5a478bee46e88-389e35bb81dmr427785eec.10.1796938610479;
        Thu, 10 Dec 2026 13:36:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46a4941sm373929eec.16.2026.12.10.13.36.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:36:50 -0800 (PST)
Message-ID: <1e6a7324-cd5c-4b04-b1fe-73cf0ec7c0bf@kernel.dk>
Date: Thu, 10 Dec 2026 14:36:49 -0700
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
Subject: Re: [PATCH v2 2/6] tty: turn the line discipline read op into a
 read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-2-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260591@kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-260591@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Won't dropping and reacquiring tty->termios_rwsem every 64 bytes cause
> significant lock churn on streaming reads?

Same answer as for v1, that's deliberate. The copy can fault, and a
reader sitting in a page fault with termios_rwsem held holds up anyone
that needs it for writing, and with that the input path too. An
uncontended up_read() and down_read() pair per 64 bytes isn't a concern
for a tty.

> [Severity: Medium]
> Does every normal read completion now call n_tty_check_unthrottle() twice
> back-to-back?

Moved the one in the loop to after the check for the read being done, so
it's only called there now.

> [Severity: High]
> Can a concurrent input flush make old_tail == ldata->read_tail and skip
> n_tty_kick_worker() and n_tty_check_unthrottle()?


That's not new, a blocking read drops termios_rwsem while it waits for
input and compares against the same snapshot, but the copies add another
window for it. I can fix it for v3, though.

> [Severity: Medium]
> Should wait stay queued on tty->read_wait across intermediate
> copy_to_iter() calls?

No, and I messed this up in my v1 review reply. The existing
code takes the reader off the wait queue before any of the copies are
done. In my current tree now, the reader is only put on the wait queue
when it finds no input and has to wait for it, and it's taken off again
after that.

-- 
Jens Axboe
