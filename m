Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739125;
	b=pLGz3uc9hWCkN//gESjR5J6FLGTbZFZmeWo0BiO02P4vzdeVFZcfJreeoGF/TSQ3WtQb
	 KX0raG0b5K2hwDzu+2B6Zmayu1NFrQuklfQN9hah6YMJSkNd7h7D2A0tJpY/9NjRmcRTC
	 F7z/vjUKMI3YGJWoaJLvy9WnCwGc1QOfXKMVqG26G6a4ZapXsyJDbJgSo099Tn9kZC+5/
	 mP6g+vLOyGWOq1274WxzgvxJ+MT9IpMkgv61CeLwLRcNtNZ3r8GwVeUcj4Jl/YU0Lu0qX
	 8CKsJm2m8AxgCTZWGU54m2yzDWyI+gLTEebrAwWvktXZsJ/LjzUE061a+wiwHtDBaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
	b=ysOOh6/24ciw/rJwjFm7+IFzbrR6k8yqRdLB0kZNiSE/fEbE4p7LPxKnDFzAV2Fu51Rh
	 85UUhtujaLkaeTZANbJeu/VEMK2uohwkNLDA1MOYZ3CK6zfx3342KlstCfTJt0F4c1pIg
	 kqyrloxDkzbedtQcp6G6sp8En4iJaZZGrLEWJw8Tkr6j0wIwAqxQwOfFOpOFjwfOeDnVT
	 eD9qDe23NUOY0oT5qTo9pHQRcvw1tnfhx0YuTizg/fqQY1mYD/ezw4MU58FBVuCuexETa
	 1yC997CoGDO+ZiXk21NGhOHru0izc0kmZnqOkA3Gr8S9ZX6/wSbYO8y8JfeeAYWlE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yOdui9G7;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77945606A68B
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 14:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77945606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yOdui9G7
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so6244723eec.1
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796739123; x=1797343923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
        b=yOdui9G7xBc//o+psmuy4NHCW0Ul8jDRao7oomu5O2p7e+yLnvtdKZx3vvyjSohy/3
         ewO3xTdsowITgn5Idh8GYA6XeiTU/iu3NsJvr37S34HeAoIi5Twadl5gzCzpxdNsog7s
         6k/Cu92fXzqm4M2vmT4YsgtLsmTxMXr9pWvsxAuDMvqi6Zoobhy/rpV0v1ujypHF+Kbd
         AqwDMbmEgAYhL2Tx+affdAfAhphpkbX95kcOmAxKpbAPqCuA+tDJtd60Glhf2+aeTIq4
         iq0KhQ7ZIuEwASpjSOyINkupLDRQpp9xPs+q/COrLNHBkIxUpTgfnzr0OWDh5Fotuned
         xd5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739123; x=1797343923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=da/2rdOafg+6qVg9uDBHetDGrBB8Zp2t7pKL7wRldoM=;
        b=P6Irv4By1cb5XLHsgsLJwLnGXO09VFCRuyfRsFXPsN2XRzX+0ospIuMK1i6kyqz3rn
         YW5xaiMf3Ep+r5IfOjQS2SJG02Nve3pxlxWFEbHKipT0Uy119G00svBzbQoEZ7D7UATL
         1JjAbJqCwzSyE9Xdo6RQEhfHRQylIRYvL63geFV4y8bdfG2Q6NmkexOIXeDOJH9Hxcf3
         YhvwcnRXUOkvNghSicRwYzJj58n494fdTUKStgD1Rd/lNveoksz0tKvB7+XosoNGwjAA
         I5xyaeiQ27MfPBl+JQycGyE56tF44LZ0Yf1LeXXZtIAMQPyIrwzdI/wqZsZPiBz5BKZ4
         0KRw==
X-Forwarded-Encrypted: i=1; AL+hErGeSESdcXPW7y5HSrJrrdFFHuSuhjtyuci3ge9u/iJx+5L8YrlyU0D9Q2kSTH7wgYzLPpIhTE4oVCGCOzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXxkpMpPIte0WHQinAkPmexMhRigLg9Le4QLFL+gpEqRHPSmJV
	/5ZYERjv9UwpbwT5oFMuIPPKH2MyNscH1/reV07o7TsrRZUaK4r4M4TqpTaiYYR/b3nG9JZz+nc
	viwPN8Qw=
X-Gm-Gg: AZFdTZd+sNLUmwDJui5vXyPo+EXqlGO+tUWQEJAGuvgwgGobF5cQLGX9w5qqP6cANeD
	aZ0gen4brMNdKhz0vBwtPwpVsSz7vClm6GGI+npvKPhjSDqY0no4Zuv9au+TJsiiWTEOMycEpbX
	jB1V1Nfyh/rM6ifVysHINk3SxGj73vmzSmv9TmiEqJO40yf86wLMx6cRpYDdUNMu3aVrma+F7Lo
	YW4wq10vXrl+hm+xCm81OL6iFPTTkapDsJpTiDMho83EYQGedOceUdRKQ3bzFVz4DXgh4NBtY9F
	orFbKh89z8h/yA/xE+5RY4UAHKipNDa6vsB3+9spQ5KXJcRqv/oIdWusnwUROiTLdhz3RCKY7Tp
	CY8+dfZb2pB5AMVAX/TKnAgClJiXGKXhMoBzL/ghcE7ovwMeLCbOaku+YpiJ4bhk+HZyVuu1wTz
	oGv9FhujfDk14Iob1gymRTAcMXbG7KTAl8qGgZ00RpW+R/OVUlHeoWdK6TQ+wcQPXF1ANo+t3F6
	n9NHEdJ6d2r5uOJriq3eYlShyC3+E+Gw1bTqnWHIyypHcBmql7mRs709sqOW6UcBamwLD/v3S+u
	y5AtURf0ZXh0fafD45m/YpwtyiKbuDMt8XJ1vh7EgOZcgKVviRKsqajk00aEdO/O7IOMWeimDcX
	7WyQk2kLMOalBH69oyOW2CFUxoYRnV9d4mmWrNA835xiaJNDjcBpBPwVr6hqLtm5XXEam
X-Received: by 2002:a05:7300:10c:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-387521c5cb1mr13140405eec.25.1796739123458;
        Tue, 08 Dec 2026 06:12:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm9809548eec.10.2026.12.08.06.12.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:12:02 -0800 (PST)
Message-ID: <1f41ab13-23da-45a7-9779-f5de04f5abb2@kernel.dk>
Date: Tue, 8 Dec 2026 07:12:02 -0700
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
Subject: Re: [PATCH 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-3-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255841@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255841@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can skipping the flip-buffer flush here cause spurious 0-byte reads on
> non-canonical VMIN=0, VTIME=0 ttys?

[...]

> [Severity: Medium]
> Can a race on TTY_OTHER_CLOSED between this check and
> n_tty_wait_for_input() still drop trailing pty output?

I've dropped the flush skip for v2, so that IOCB_NOWAIT flushes just
like O_NONBLOCK does. That should fix both of these.

> [Severity: Medium]
> Can a blocking n_tty_read() of more than 64 bytes block indefinitely here
> after already copying data to the caller?

[...]

> [Severity: High]
> Does n_tty_read() skip n_tty_check_unthrottle(tty) when a read fills
> count while data remains in read_buf?

These two are the same that were reported for patch 2, fixed for v2.

-- 
Jens Axboe
