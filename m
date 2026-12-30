Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643789;
	b=pRYBBR8+/XDt79TeuHWEKar3voSTi7ETxuvF8WDJZEsLJxoGCP4GV7lZratmVKHHMGUa
	 YXLgcCnjGIRH2j3ynD0cSfKXWYuG0+zNyYfLGAreOdLYlK4lH1GRUUcN/Wc7Bv/UmizOF
	 VVx3p2qAxfZCRTRREusCcLpfQXiQhYjX54rh7ehNdAm41K98/7QvDuvj8WY9UE8EUOx4d
	 Ak9tbhaT+IXVBJveUiwkUhfMmgIsuCHohR/ujYYb0C22G2Sf+LXmQ5wX09/vu9j/Lb9KL
	 oqX5OkLJ4OedjUbp0OFlMD2nepmxNJjZkMa2iL//sWTwRDtYhH40oArig+zre9O1law==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643789;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FY7sO08aO2TOkizfxMj5z2jNyeZ+KKMqqmc0idbReNE=;
	b=sRvhFKETrfGfkmSFkUjGtyLW+BYPF9pq6b8p/2sx7l3WB0q3Qitsb15XWhwHb5V9mfeK
	 o9QmtwvrxICpPkUJmBMUWICxSHv4h02OEZinxGisgvN7CFm4Q5OzX2pMU+N3HqXED6LBT
	 vgtSoZWZkUDK08Jcs2fhNHCRjc1nMWtOrWMIpMdn3bCEF4Wp0Dt2/46+zVktWywbDKMTC
	 PgyHvfrO28tDWRmWyZT6ioHdiq6V2tdPc2YKgaAQZ3aPxb/cIo2s4uVTWVaWGPCtZGCfT
	 +IofNdKs/PARSM1k7YdAJHJUoyu0jkRRP3VETTcrl7+XWFZD1oIYrM407wM6KBiBh+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xRhJ0VwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE4C606A693;
	Wed, 30 Dec 2026 15:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xRhJ0VwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C561F000DE;
	Wed, 30 Dec 2026 15:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798643789;
	bh=FY7sO08aO2TOkizfxMj5z2jNyeZ+KKMqqmc0idbReNE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=xRhJ0VwFO8axWuiMxZn8pRSE7qNE3i/2HuUbh9JyAKvp3Dw/PMEsNVyJ2ZZtkhNuz
	 +O9q6+KscAHBIJTokuEHMwWNCM8BQEhqkW5vTgr8mcyhFxcil4Es/fGtLOY/A3PJSH
	 fyu+IRMu8YsPgp+ZntCT1cl0W4UBrotU1ti1TB1E=
Date: Wed, 30 Dec 2026 16:17:01 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: zengwenzheng@ncti-gba.cn
Cc: jirislaby@kernel.org, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, teel4res@gmail.com
Subject: Re: [PATCH] tty: pty: Send flow control characters while output is
 stopped
Message-ID: <2026123013-bluish-blurb-94bb@gregkh>
References: <20261230-pty-xchar-v1-1-4204734223e0@ncti-gba.cn>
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
In-Reply-To: <20261230-pty-xchar-v1-1-4204734223e0@ncti-gba.cn>

On Wed, Dec 30, 2026 at 10:03:48PM +0800, zengwenzheng via B4 Relay wrote:
> From: zengwenzheng <zengwenzheng@ncti-gba.cn>
> 
> After tcflow(fd, TCOOFF), TCIOFF and TCION succeed on a PTY but the
> peer never receives the STOP or START character, even after TCOON.
> 
> Without a send_xchar callback, tty_send_xchar() tries to restart
> output before calling pty_write(). TCOOFF prevents start_tty() from
> restarting output, so pty_write() returns zero and the character is
> lost.
> 
> Implement send_xchar for both ends of UNIX98 and legacy PTYs. Push
> the character directly into the peer's flip buffer without changing
> the flow control state or allowing ordinary writes to proceed.

Are you sure that those ptys are supposed to do this?  What changed to
cause this to show up now?

> 
> Developed with assistance from OpenAI Codex.
> 
> Reported-by: Cheng Yongkang <teel4res@gmail.com>
> Link: https://lore.kernel.org/r/20261115163638.226086-1-teel4res@gmail.com/
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

Full/real name please.

> ---
> I tested both ends of UNIX98 and legacy PTYs in x86_64 QEMU.
> With output stopped, the peer received neither character before
> the change and both characters afterwards. Ordinary nonblocking
> writes still returned EAGAIN until TCOON.
> 
> This addresses the PTY part of the report only.

What "report"?

thanks,

greg k-h
