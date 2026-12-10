Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897654;
	b=UYt6G7RHX850UHGWI4SV9rX7PhzKCkg5VSTh36z4oIpMml2YFg4RKH7N1BXto3mTNTaQ
	 xHV5N32HxinUtHQgRRIwVi6cBUNx4nc43GYZjvdisnBUEp8+y+XoeSzv5BoqwAyzIfGCE
	 gyJpTOfYu6aKy+T9BLufPbtdoL24DBUgAsLxImtxhh7xM5VdLuCrE5ZUyLwgny9wJjAEq
	 k5B694QovLpdp7/i1LZmCMesQUUXoxij8bLDg/7aAYFI2vfLfXy1f8y2tZxvjggNu/fd3
	 D+z24xG2JoXJaIqX8VTuQGuxyv4sx1p2xDePv4hE4SgOeG/6hiQL+qfaN9GRBazioWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
	b=lZzG6zEaQ6ndcFsUIfqHcfmIURb8YF1rE6vLmaPARC/xfvdbOSQEhahfkxCbqW7Mof3E
	 egAj7OChVzdAeOAMotevHLxALDeUZU86QfZwGcgIMeb2fywqAw/c0SavO8Nf2MzAFVaOR
	 bAMxDkGHnAlQrkQzpRM1GHtsFBT8Qo9cdytTQpmVvj4VL6ZHbDmNcdHJ4O/vvn+wEUhBt
	 gMxonpOm7y+rAVttelYyKH4Ch1G93O1V60iG6cZvWq3BqlrbnCYrv7JMnt1zbgSA4OwBg
	 2Knm9yZH0HsYJKzTC/CiX2lnOOUR9jaM5PTretBi47RhwhFAHP+VfQKQq57HbyeNpBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aC+YN+Cs;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89602606A33E
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 10:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89602606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aC+YN+Cs
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso942501f8f.2
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 02:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796897651; x=1797502451; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
        b=aC+YN+CswTnPYZ+ggcPWl+zCQVtIID+dijRG23+Non9aVXOdrfmIBOsCUWwat2vQBq
         0i/ptj8LDadPN7j3Q4FSOG+hCsMyRMFm0rPwdXRyzmw4A10CxqRtWcmks8mJ8v9hizZ1
         jtpW2Oemmk6XDFS2de2T4yBCaIz9Mj0aUbfr3vCc0WdsfJx2eYIGc3ctwrbCXaNwZ/mF
         zZK3g1xJusNoTHCVjEPaJ+dgUe287yXx3qQueFUKFEffEitOmVAxysCgv1dCRnKC8r9z
         bA7hSy0RU6fFXPLIqWI8bew+nsOshk6/tvaMNcM+arO5Cjxr/Y3NZDGv3tTaW0wdRD9X
         mvrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897651; x=1797502451;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
        b=Eedot8E2n7WZn7i4/Jm+/MtDZM17jczHt1m2LASDCV0rhvxX5bjOVOh4QXftQWLqmB
         nMPh2HwAkyAZRKfZW1edSYCLyN9zJRrIequHJaUSaBB6Ff8zKIHAnHI7lV3Q97kDhaRV
         Qj/mFYmbGnZoe5MVEoT6YYuSxksuDUU9YYc0khifR5pj27ReCVoA1pJHbbwDE43/3cbB
         1sxszFCAfcMzcg4XAOaI/XOVS5vBsUtAoe0fMi2zsrrcfs+ZT+DBVLWYN9ekp8S6PPsV
         +mgMoOPw8VVql7/+jAO320IuhUZ2yQziyurh4ra7ktLppHbNwick3s8rtG8cIyCym5aZ
         jw8Q==
X-Forwarded-Encrypted: i=1; AL+hErFnWbvtENc47ooN2zzOhIVrcBp0+mAgrCZ7m32ZFXKc5WK12M0axdZnaov2k1vhfTYX4xcpRoB6WICaTtw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ptSZXRio/nFf/mPFy/TQdkQ23wSLdTGP3VBTJRS/Bz56niQdf
	qgIFpl/QTI2cC1YdeoLVb4r5b5jTreS1hdAUcxRCkYbKW8ZgVPLg2SCkYmjNjarIenIcYgvkGeF
	bjqU/SpA=
X-Gm-Gg: AZFdTZeF42doJjb3r7vRrq2je5lRSwPvMUpJiww60k1TtjtNZ78OR0zUkVnHLd/Gq3y
	zAInrb+MrB5L8nBRIEtPyhQs8gARj2RXzFhsXlq87q46XbPtHOSBv1OeF99UU0zxE+JFUxcmBjx
	/mvI7xIzcvKQgu3j+wZv5iFQowFrtRV6kmRPHKuL6LvTxUZKfE8kjMoMRhu1M6nG8dWULmngRXJ
	k0WuZ56+1vcGeoYhEvxdtEnjfAQI+8IZXavAJrzZt6oVamnaEMiy5w5/W+VZ0KDk9Eq9evOl+nz
	vFYI4F5QfFh6WK5IHxNcTfwrFFD7ShoAJqoznyOAmbimRLj9HOHDe8JjYBMYHdfyEwHcU42FbpG
	EUA8tUfHZUltBj3C6e8a3zp/tsIVDUuYIxsYF1KnXJjdyDdnC6RLbwA8roIlty25aZvNoJE872p
	8Z7zSApXYpXY67al6WeldZVGtnVT9JgPoKlLfISY/XRvA7romlpGe9GyXCKJbJmYPIz6nJ0qMW1
	TJGCOb/yi/TJXnxMvgRe018aw3maChgT6x7d7SC7VGF5NxDhg/lIrWLrFNWf+kcXp5ZBPHwH6qp
	PE3xPldS52nYjbn6Y80w
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr97958265e9.14.1796897650834;
        Thu, 10 Dec 2026 02:14:10 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm12488935e9.4.2026.12.10.02.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:14:10 -0800 (PST)
Date: Thu, 10 Dec 2026 11:14:08 +0100
From: Petr Mladek <pmladek@suse.com>
To: Eliav Farber <farbere@amazon.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: core: Don't spin for nbcon ownership with the
 port lock held
Message-ID: <axp7cB91IqWxMIeT@pathway>
References: <20261202092712.18975-1-farbere@amazon.com>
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
In-Reply-To: <20261202092712.18975-1-farbere@amazon.com>

On Wed 2026-12-02 09:27:12, Eliav Farber wrote:
> uart_port_lock() and its variants take the port lock and then spin until
> they own the nbcon console context, which synchronizes port->lock users
> against the write_atomic() callback. During a panic on another CPU the
> only acquire still allowed is a reacquire by the context that lost
> ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
> during panic"). The wrapper's acquire is not one, so it is always
> refused and the spin never ends.
> 
> A panic on another CPU only has to land between taking the port lock and
> acquiring ownership. The CPU is then left holding the port lock, and in
> the _irq and _irqsave cases with interrupts disabled, so it stops
> answering the stop IPI from panic(). Triggering a panic from a shell on
> the serial console reproduces this: a CPU enters the wrapper while the
> tty is transmitting and never leaves it. On an 8250 console the panic
> output slows to tens of milliseconds per character and never reaches the
> reboot.
> 
> Fix this by retrying with the port lock released and interrupts
> restored. __uart_port_using_nbcon() is re-tested on each attempt because
> the console can be unregistered while the lock is dropped. A caller that
> already has interrupts disabled still spins, but no longer holds the
> port lock.
> 
> This message and change were written with the help of an AI coding
> assistant. I reviewed everything, corrected a few things, and tested
> the result on arm64 hardware with an 8250 console.
> 
> Fixes: 4126f149c48b ("serial: core: Acquire nbcon context in port->lock wrapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eliav Farber <farbere@amazon.com>
> Reviewed-by: John Ogness <john.ogness@linutronix.de>

JFYI, the patch has been committed into printk/linux.git,
branch for-7.5-uart-lock-fix.

Best Regards,
Petr
