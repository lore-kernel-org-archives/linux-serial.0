Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586292;
	b=ysOMS/9bqMrqcoOscWKaNaprP34oxXw0tijsWW5A3FqGgjCBm4whhmnLmr/p+aR8qAjE
	 hZej00aLktNiZQPXsQ6WK8fW/2VDh9dQRD833nPZEwd4xi/If6azUL9X7nT0qu9G976Z6
	 +9Nqb3Y0UPLYxb/AcMBfbQSMOGyzHW+cAc8Vy44VqWSR2oReUTX+nnKfb1k/90gflSZXO
	 prD+tQhIXTkRex9ObwA9YQJQJzyGdhO4OP1HNaB4zokJO3EM8Zx4Rv0uNiAwZ6AVAXTTc
	 /hFZ+IDHw+wt16C8V2sfxu27jA7+zccB8dJpjKbEotYgWuW2SMElOinKSW8JdAwALVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
	b=SmWDU9tezjSEYoZOigSZk0F+WEDtUOTvW410EZ8hMF09l+jq03B5aglO5AGMxkU6zlFj
	 TicG/apl8lVsZnmZhFe12iXO5RR0oUZLwQIEA6kT/9Ew1cqAxXGpacSA/MAZTwk/T+v4A
	 59OrXyrdgqRCtdJkc8UHw1eUD8wugvxRo9SrokgXWZDpVNutQWdGNRmToTn0pax+bnwOw
	 tgjDMIC4b6UfvqlfpE/RzMOOIW1jCLJKDZBqEAMwraIQwuOLhXHaslClmfLd4X7p6THtw
	 zstr67laR/EIMuqsoTkGJDMx0oNXGdO5f7ALtbLGIJrI8JD/wl5DbueI2twmhEhFu3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED9D606A33C
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED9D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so12548705e9.3
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 01:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797586290; x=1798191090; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=NYRc1fMrMY7GPDuTiEsFmpqOAlNjBt1aoUynY0HDCLpR06CY2qwHAEPiAXA8R3hant
         56NboLNwbX/6gc/R6Xd7vPJNyx4BlNEdE8rrmKMDkGjITeMnox+RVofflG9y6lAhfDRV
         SFAs0Qusy63gfgT2H7IhQwgTytPJz862pWBzRYMTd2k83CBHEKgikDy0X15QstZEVF7z
         MZZI+rnia3MnspsmMD09A8SYIH426gENvAJgme3rCp8nvfS2IXSX137D/zBhg/rMvUSS
         tbkLtWEyWKehxAlDbqzAiqPWL9zvlGvkcY8soaBZzg5TcW4bkcVPWDnGu9iyLxkcGqit
         BX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586290; x=1798191090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=pMZew4htpa/OuQ2y5IW+iSpTRgJBRNuFccv8es/6NVYFrX9DKyc2WPv9dWQnadVNNB
         Mbw3f5zd55bgRpn24z7ZXZO2nHTr97/43P5UABpTR1l7trA0HO9GfyIxIHP37TCtsoGx
         XBUNJ9W8GMDIGqaf14PLk4wkUGdSHUyCIIgg1UNSS0Le9T/18Gje2ZgWwjHdXepmkEk/
         rJhyOZb8FNQRH938t9SBdNTOkKmpNgFP2gbEHu6Mb7TJAob5fNeSYeOgT9m9e/i/C7Qq
         jABrQeg+FA8XMvch+/Z/PggelXM2xjtDIM6H4USxuasgin1uI/6M9okUt6x7H70J1Moz
         9erw==
X-Forwarded-Encrypted: i=1; AL+hErGC7cZOHSVbMclR3dYRdXr+xWrXhoQQRF48ilyuhZ97AY7BUT1/bu+nUxUsZVdAW5H8kHEU5tB+VXcoU8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmGLAxAV6c+dYmkPR0HmNGSYMNjLYZ0ktHdMDOoehtaYCCLz7P
	9NIMRzvVePBT0mFNWe6ii+LiwWJrEEkLT0xK+nRIRaIcmz2Up+MdbJLF/jzocJH2Ak0=
X-Gm-Gg: AZFdTZeTl0dJP/5zKek6PywYl7v8wj/Po27dgnd2wFsm7I2uMFKhiZJK7nVctA7XY0G
	ObjMtnkzxfgsGZINuAlP62T6mxU3nevonfVT71iTLYOl3150yhGOgfC9eq5dbKRqshSFvNvjedH
	TQzGl9c+n3JS1f8MYPYgMCT8CFVzeo9cFqDIB944F6geHvc3sHS7eNDVDA6fj/2HiwpqYXcap92
	13bcHBlX80RD5LRXrV6hlgetWOodsuKIx+tIzTVPH83geL3hwgvOrTbIFWuwefB10wNVuSamQeD
	LIb6BSOm4AQog93jwoAQy7ooEhtYxJIF1coY3BidVSmx1PUkrBkksx2LLM4EWBGhXrYhdl2N9/E
	cgDXP/M4+AyOmpoaHoHVxnJGARUpCuT8PBj4MukxK/UK705kQKw8fttZh+yXA53iCf0tXfkNuZr
	uEtid5uexZMyLk1MYmhLt6xZVpV3RiN4oa0MWYbHxUK4b2rlGMaFMPhhqzB3AJ05jiVvFxKlZoF
	/YkmVkuAa1UIdA5nPVAizAwgiB6UBpED+Q+CI8Sgdxm9hg5P8gfdd62705YTSwEB40qhAl/Weju
	3inC8HWLuwKnSxipbaL7Z70qKXyzleGE24mwTGoa/KCv04ieFRC6ANbt3l0YQk8MlI5+I2AwusU
	Ny7OCdYpqVsTf3EAg+6xiKwDWLk0jTDH4zqkJVYhAKByjHw5MVkC60cUjS4GwRwt31rb5VjyfXl
	Fva6DfGxw50l2Qbw3PXpGH5slget27jCAvLZTZ
X-Received: by 2002:a05:600c:3144:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bda1f263b8mr65763525e9.10.1797586289835;
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm269088185e9.0.2026.12.18.01.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Date: Fri, 18 Dec 2026 09:31:27 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net,
	gregkh@linuxfoundation.org, jirislaby@kernel.org,
	dianders@chromium.org, skhan@linuxfoundation.org,
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org,
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [PATCH v2] kgdb: Warn against sharing the console UART with
 nokgdbroundup
Message-ID: <ayT9bwODv9bu0WdD@aspen.lan>
References: <20261217073956.16265-1-evers_chen@163.com>
 <20261218022301.31414-1-evers_chen@163.com>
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
In-Reply-To: <20261218022301.31414-1-evers_chen@163.com>

On Fri, Dec 18, 2026 at 10:23:01AM +0800, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> When debugging CPU roundup problems with nokgdbroundup, other CPUs
> continue to run while kgdboc polls the UART. If kgdboc shares the
> port with the system console, a UART interrupt handler on another
> CPU can consume incoming GDB packets before kgdboc reads them.
>
> On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
> to connect in seven of eight boots when the UART interrupt and KGDB
> ran on different CPUs. With roundup enabled, all eight attempts
> succeeded.
>
> Expand the existing warning next to kgdb_do_roundup to mention
> this failure mode.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
> Changes in v2:
> - Move the warning from the kgdboc documentation to the existing
>   nokgdbroundup comment, as suggested by Doug Anderson.
>
>  kernel/debug/debug_core.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
> --- a/kernel/debug/debug_core.c
> +++ b/kernel/debug/debug_core.c
> @@ -132,7 +132,11 @@
>   * all other CPUs) is a problem [this should be extremely rare],
>   * then use the nokgdbroundup option to avoid roundup. In that case
>   * the other CPUs might interfere with your debugging context, so
> - * use this with care:
> + * use this with care.
> + *
> + * With nokgdbroundup, avoid sharing a serial port between kgdboc
> + * and the system console. Another CPU may handle receive interrupts
> + * and consume characters intended for kgdboc.

This doesn't read quite right. Your patch is an extension of existing
warning (that other CPUs might interfer with your debugging
context) so making it an additional paragraph seems odd to me.

Also we don't need to describe the mechanism of failure. There are
multiple ways for this to break. Racing to read characters from the
FIFO is simply the easiest one to reproduce.

Something more like this would be better:

  In that case the other CPUs might interfere with your debugging
  context. In particular, sharing a serial port between kgdboc and the
  system console will almost certainly be unreliable or broken. Use
  this with care:


Daniel.

>   */
>  static int kgdb_do_roundup = 1;
>
>
