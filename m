Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789685;
	b=j2XRjK1MWJEKDaSsIibEZPXOj19v1ip3c3+xWrkbQ969lBHLmGltYqGh/GxoRmdKfvOK
	 NX//uhA0/YV9g/pemk7+a+xmC2C0YeDW6zWSvHK7rA8GnvRdJCAC3DS8PmYFUdTU/7ip9
	 tFV/W0S7fnaB8Iy4gPs240nHrD1cH05Ev0NB8ZwrDgbnQsqjUp2ia9YbFrjp0kEX8g0up
	 6cRov14O62c+EvODehOaOs1ZTAlmwAThreR/2+8Ftc53eA+AlP/MeODFBJ9ykz9RDHp+Q
	 6JYdEox9PUC4ALPPznuZErgbzq+HYAs//FBEAAKTGg/mLUAauyuXXc15LItLkzDYtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
	b=EzPm96ug+VwX0NFsV74GsdxevPWKnRc/ZoMXfDEGDiyp0021zYh8Gt6M8lMzzyQ6VBTo
	 4kjBFjYsuXqNDRf/erhqHypHeYClcpa8Sa5GmeQ3yiUyE35ZWFUKm0HAXxt0FNnfSZwTI
	 GAHVNvlYeDAWrGKpQlxP63lBPlfjUZvCW34sRZA+l0PU2yig1/exXA9oKPyldVa8gvRwI
	 94erkvVqVnaY6si/VmnDj93yokddV2bOtfYO5ZCGUIQFds+wGeKhVPY7bYf6ckSVoOT7S
	 Kq8Xm84m7XU2ocvp8MFVW5qFp3BuW7O2P39iVdyPvj7kxPL/LZ0n2AFH1we+SVzmCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dKVSxp+K;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12835606A32F
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 04:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12835606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dKVSxp+K
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso228923a91.1
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 20:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796789684; x=1797394484; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
        b=dKVSxp+KxNQGnHvZL62i7JZySLhBzc8xT0BSeXf+0Y+SSgaPrqs3y3mzc7WzSziAZP
         UO2dbpEjZSEswHtQFwPtqQ+K26SD7BQssa4tmr303AuWb05aCIeb3MT7m33YUtE/2CW8
         wfEvHiHrlyKj2JQ9j/OH/OsyEEJBmvVnd5z/G27YrquSEnEMYu1p+sU80BV0k/Y73u47
         ELDQ3FINRVygF93uFyRWVH/g60X5oIl6soFXyjNlmzx204rlmqVpT/g6zKFA4iqshtO/
         C4FHr6T9InvNjirIHRXIYUQ+JlPigLAkixBfC8768XlLbxtoniBkmrsBpRXFuggLrFTx
         pcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789684; x=1797394484;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
        b=jvhIPtW04lMHjnh6E2rlEF3XeaK6r1DCIZrdQ+PYsFiWwhBzGb1CyBwc3YODJ3Wsza
         2ZvyBB6JLXI/iMiLXRHwKyR2ngct2lvm0cdZ0ZNNmGHHML2kflJDOE1JXdUC28qi9f1+
         7S8evJ41naY6PsoNJaODlvfOEc06KQ5G2eH9gBwwX1qDEZCu5jKY+pKPJuNb4VyWtXlb
         ZfwfNKy3XySZxBuWBtjNtPQ1KsjPa+5GR3R6HVfWLZdQffTBCTKip+4YqaoeOT1kfCFF
         yqGoZEHwC9szGxT553vUxZVm7sMefL7G7IBsfIRHSCxOCqFMpiXMnWPFwaJBalUhIO69
         kyLA==
X-Forwarded-Encrypted: i=1; AL+hErGHV1XbNp4NXdRvNKqBxR8uQSFerXerUrStPhhc95zIGE8/iBORQCUze4uVQkvGB8HSWfQm39rnOsJqcX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp4Bj3mtAjqcJEl7ype3rdsJmDHCd9KF6tlQprdYFcz8Vqlwiz
	wsc6PWmfj08XburosjTarmq5t/tnk3GI3s5fsL9FFlM2vhtoZhWCf2kcLc952D3ZH4c=
X-Gm-Gg: AZFdTZdPxmmWZvD2Ka2e13ppwxnVauWVSkpRIt6OgDv0DzOLq5PqNz3jQzTeY5IXEBg
	O5hUGMykj5r46gy+uNO6JIfr1dBCrjJEKOGAhTxtS1LSQQ/X+9yPpf+mioSNc5MJfJZ+GBZj5wD
	QT6G1tHKZeYNjEj1LnWRt17uPPlFI9tvh4gK1PGaKmRV/XoSdtf9BH8lHeu/IGOc6MwPskczBLh
	Q+iJV+fL/LCjuOPoLMHJgnVzfbYQKxcfpH8EAfMxtNwgcP8LhK5UIWAJJRZzRjZWdTJ8lJZEyrd
	jY9kepxH9GWG4M43u9cPyl8SVbCT5V13g+jmX405SIgzTFl9mCxSmGrvhm6vbtHM250N42Ntgdx
	9Nszsh7YQk1wNAG6hvLuhd+P5o25ZxJKaPlH/whtKOZxfC5AVVcWo5awiGpcA8u3n16RRH77GeW
	/fpRaTToCRLL+pXJUkeQZGLKVO9SMwdWEsH2eEGtEtc9skvn0QuNCetpBArqSM3bUe2Q+ba6Nyu
	hK+CQBRfmELpiGWZmOTMzRTg5IHSuR1HqqSaliW2ilN9BBcjj/TLXS1vgi9oPVXoyJAoC5sA6Cy
	q0jn8DTbp6YBBcbOYmEvm9yEdLe739U+NEh4BbDQlypg
X-Received: by 2002:a17:90b:3848:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b86f378f89mr1826906a91.58.1796789684278;
        Tue, 08 Dec 2026 20:14:44 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.166])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8848218c8sm147794a91.2.2026.12.08.20.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:14:43 -0800 (PST)
Date: Wed, 9 Dec 2026 12:14:38 +0800
From: Leo Liang <leo.liang@sifive.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
Message-ID: <axjVrjG9_njPxGfJ@lliang-1876.localdomain>
References: <20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com>

On Tue, Oct 27, 2026 at 11:10:57AM -0600, James Hilliard wrote:
> dw8250_probe() installs a divisor setter that makes the UART idle and
> checks DLAB before writing DLL and DLH. When dw8250_setup_port() detects
> fractional-divisor support, it replaces that setter with the library's
> callback. The replacement writes DLF and uses serial8250_do_set_divisor(),
> bypassing the divisor setter's idle sequence and DLAB readback.
> 
> If the LCR update fails to set DLAB, the subsequent divisor writes can
> reach TX and IER instead of DLL and DLH.
> 
> Expose the library's fractional-divisor calculation and DLF write as
> shared helpers. Install the BUSY-safe setter after hardware discovery and
> use the shared DLF helper to program the fractional field only after DLAB
> has been confirmed, alongside DLL and DLH. Keep fractional-divisor
> detection and calculator selection in the library, preserving the core
> calculation for integer-only ports. Let the shared DLF setter check for
> fractional-divisor support so callers can use it for either kind of port.
> 
> Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v4:
> - Leave fractional-divisor calculator selection in dwlib, removing the
>   platform driver's DLF capability check and getter assignment.
> - Preserve dwlib's existing getter callback through a static wrapper
>   around the shared calculator, as requested by Andy.
> - Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com
> 
> Changes in v3:
> - Move the fractional-divisor support check into the shared DLF setter,
>   allowing the BUSY-safe platform setter to call it directly, as requested
>   by Ilpo.
> - Rebase onto current tty-next.
> - Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com
> 
> Changes in v2:
> - Share the fractional-divisor calculation and DLF write through exported
>   dwlib helpers, and use them in the platform driver as requested by Andy.
> - Select the fractional calculator only when DLF is implemented, preserving
>   the existing core calculation for integer-only ports.
> - Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com
> 
> Previously included in the DMA cancellation series v4:
> https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
> 
> Changes in DMA cancellation v4:
> - Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
>   discovery, writing DLF and DLL/DLH only after confirming DLAB.
> - Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com
> ---
>  drivers/tty/serial/8250/8250_dw.c    |  5 ++++-
>  drivers/tty/serial/8250/8250_dwlib.c | 24 +++++++++++++++++++++---
>  drivers/tty/serial/8250/8250_dwlib.h |  2 ++
>  3 files changed, 27 insertions(+), 4 deletions(-)

Tested with HiFive Premier P550 board.

Tested-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
