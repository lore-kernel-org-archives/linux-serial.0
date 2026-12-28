Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798452562;
	b=3YtzCHYOb91a+qMDE220fwHGWX2z3hvSHX4BSDcbzduzrirW0hqOUy6sCniRNmWRK2ST
	 1LAcmoi5xMi2Tg01Qqr28yIhFSTtEWTmaK5qjGUXOaQ/vlFy7gRl5cVbIYc/V23ug8+pD
	 K5EnsuAJa+6uzDcg5BHNXqU7/JN4awXENcCRUwDdgUBqKeH4XlrmB8j0BXxf06t7mPdk9
	 CJdnNRvZpPAB7z/rEQ81ET7F/pnYSceN85fXuHWE9gXgZ535Kjnawrmdd+tkc48ojPNKd
	 o0he0xQgFvTvydcykWGOrpVr9aBi67xq8fC035gpMTqYlAEJyCLLInPeogkM77InZrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=FFlUliMltaLxrfXoSG2QtLUj6r4TsWvmT35Kz0X/f/c=;
	b=IJj9IBH9SrkQNw5fcjd/s59cz6U3ZvZtjZPQpHHKJ2no4V5nI21F2yLou4NfgvLv2ooS
	 2PizNaak7Mob01hSBppnKLb9dQH/0K+hxpR6B671oh7tqY9YvF+z69tA0aS3kEgvmcmrd
	 KX3qy58LCkXgTvXz23XtLQfI0vdY9PgqKY+3Pg8gddJ5jDWV6q1kZXItuTFdtw41ivPj+
	 B6TB7K9kOwYBmAjnOHE9ppmxff+Yz2/Q3p+SLIX4qlodZ872+bs2Ckz+FRi3OIMYc3FbT
	 PpystjbM2NPhdb+DxXPLKewAyxPheaq1UE9916bcWRezg8aLn9bI5qyBMeYnh6e4hMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SmMt9aBv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55207606A31F
	for <linux-serial@vger.kernel.org>; Mon, 28 Dec 2026 10:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55207606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SmMt9aBv
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-924a08243a5so34038016d6.1
        for <linux-serial@vger.kernel.org>; Mon, 28 Dec 2026 02:09:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798452560; cv=none;
        d=google.com; s=arc-20260327;
        b=XoNLuaqh5oWeABBLCnFzpJ71xmqGMNf/bn1/DJOqrc3yoXXBvqqp0esqRy/fIlT2ga
         XKF1f5I9+8aj4ozdLP4j8cDgxBQgQ+tBl5fdaTPg+nVOikbZ3XLoIZbyp2Ml58Uhyndu
         OA+gRjc5sLF/65z/KmOWyu4aiT5jGiIz5k4ZkTZfQ0abBLBWsT1V+RXI6LC+2tBnn+Sl
         pcBCNO0pe5OAq2bIhNeAzFJP9MG5uu9aBPShoxosCiUUSaJIvBbQY9xQIYLw7/8pOZDb
         H17igVD03lpLMQuTIZJS9/GZ/8McknhlCLJ+g+e6tIYbzSxfJepHVmPJuTVqUQ1wbO9W
         jnAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FFlUliMltaLxrfXoSG2QtLUj6r4TsWvmT35Kz0X/f/c=;
        fh=3xwkVqf7pOGEVxIfFiioFsp8V5pHuGMuOEVeglcpJ3A=;
        b=qmdrP1W+jzmvu2kIy7Drsn/MTAfz6UP4JDtXICKW4ZtPicX5NtHy6yFdPCoZWeV3Bz
         XyFMzvvaNYOZsxXbPMzYwKlAy3bmLKmFNfjDdQ+cpaA9+Xhzb5r3hDicP7Cz1KpXgujM
         yjZJmRIHpeaR/H1ZJM4vizZhJb2z0f6Xx5X2m/jG0uW5pJKVSP8/UZ1XkQfU7YnQ98hh
         9xRykYmMgn3CF/7zEnH1UFff034XZx2J7e+E2g5ZMBB0yGj9TTJ4p1lxcFELyiR/Mhbr
         HR7ihAI+VrXuX8zmr0ZN7GRUp+ZYIybaRbv9Xaqoeq3uGfUeWPp3EIehLbKVTbARSM0A
         Muaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798452560; x=1799057360; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFlUliMltaLxrfXoSG2QtLUj6r4TsWvmT35Kz0X/f/c=;
        b=SmMt9aBvYojY3Hwxay4olWKrXFyneZlC5hKuWsVrHfHEWkzNREsSTz3+qYuYmtfa8L
         RD8Dk5nv4/lo8dK69aB7iyXjcfpNXtmhgFLADncGsVK6BISdvT6CC38luNcar/RozWEE
         fH4RuwGkxcT2DlvbR8dutxElSnnG2dCwEasByZOMe010FoNRDPW/NiFSa+0nGaeGzVl5
         JJs+62mHnpUebYZZDBG1oUyEp3F8e5FX8NujjpD3tNNVI80ICyIiUnMXt02mxEbD4eMT
         OiRLL8rkZfqdbyK7tptnHxmk0arch4QS7YfZoU+br3hy7TXjHhoAhqmfMCj7mAQvGOuH
         pjYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452560; x=1799057360;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFlUliMltaLxrfXoSG2QtLUj6r4TsWvmT35Kz0X/f/c=;
        b=ZWwIdcAv/NQ2zac4x2z/XF0n6J5VnINg6JSit29VZ3qzGIdBadupyQQPe4oT50bOKe
         X11tWb7Ql+KbQbPlDTQKEZso50gAHhUTvmwdoMOsoIkbn+I+Cva8Ey9MMfxkw3ykSJ8y
         R8gWzuS5S4axgqRHG/4IM+nalaoEfDWLA6AaHqSdC3EFDrMWvHSiIM38gCM8wVIEKYbe
         uoqeQ/k/gtUjubcslVBdiN674hwja8wwrWn5EfewQBhRjfVfC+XAIc6W6pS3ZGYMzMj6
         Y9Jv6qyonHkS6KadMgCNWtDnHub3so32OOtm6jHInQ1Qc3A8puvA1UnvsfENv2OxRF4d
         YFjQ==
X-Gm-Message-State: AB4q+uH+ZuDhe/f0yy1pQdhLVmAxnzFVPhgHIGdHiAu/H7q8SrFH7rT6
	VuIVZ56n81r/+5Epg1jGj8LqTcTDkLh157QAHTTG5IuL2FyeHThQT0BVqve62qZhcfJjQ3reLsX
	vofz5VB5KkLedZ1cHt9B0zaIIwzm4DIep5kLT
X-Gm-Gg: AZFdTZfjXGoHppHJ7Gkr35AKqhtpVYALTEzO5kkzwM6NRE0/psaT8g70yzfUpK4upAW
	NB9CDBbPGomukVrGF43fYVLD7N5cxcngWv/Tv/OKHlTTdNfuCF2eDZLvn+/xCRoFcAceEQWUIPR
	wW3rGEJoKHWst7CGrn9+ismgN91keXrrDTNQu2mFYuTWVTbcT0EAHUl59gF/xK1RFAka7Gbie+w
	tDDX0V5Bg+1Wp8wMbvkYM5jf2wmbirc4gv6BJ2whmC1/wBp4AJT84RrjJ5gDoYk9NFtvKq4PXY/
	kmMeh0mzLPr+1IX14Z5HGJwADru7jtcNNgs8id5oVYKhm6a4O+aMJIqzQnnUsCuAwAAo00QFX3R
	R3ae3PL6Y/ZKqjxhgjExNFDNdveifF2Q+3V4pIAYZ2EwH3LzSizOihiY=
X-Received: by 2002:ad4:5d48:0:b0:924:41dd:1459 with SMTP id
 6a1803df08f44-9249fe66181mr328368776d6.36.1798452560200; Mon, 28 Dec 2026
 02:09:20 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andrew Kroll <xxxajk@gmail.com>
Date: Mon, 28 Dec 2026 05:09:09 -0500
X-Gm-Features: Aa3M54oYuIymsKWKbDgBDc9SSvkngjgC2v7KM-fTJesbanq9sTIulIeFW4x-lQ8
Message-ID: <CAGhYp1CDCh9rWxgi_DkmykPtTB=R72_guSPwtvOHEdOjMdBPWg@mail.gmail.com>
Subject: 27+ year old bug in serial drivers.
To: linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

It's been a long time since I did any back and forth with kernel devs
(I'm an old guard dev...) but here's the problem.
There's a bad assumption that has caused broken RS-232 usage on Linux
for decades.
It's been there since pretty much the beginnings of UART support in
the kernel, caused by hard coding values instead of using such values
as a MAX value.

The 8250 driver sets tx_loadsz to the full FIFO size for each chip.
On UARTs with FIFO but without AFE there's NO AUTOMATIC hardware flow control.
That means the UART dumps 16, 32, 64, bytes of data into the TX FIFO
and assumes the other end can take it.
If the other side can't keep up, you "just" lose characters.
No error, no retry, they're dropped, and the data is useless, so you
"just" wasted time, your networking breaks, your screen is all
garbage, users complain the communications program is buggy/junk, etc.
Character pacing can't fix this either, and that's if the software you
have has the option.

This bites hard on any asymmetric link.
Some examples:
A UART with a big FIFO talking to a UART with a small one.
A UART talking to a machine that has no RX FIFO at all.
SLIP or PPP (Yes this is still a thing!) to a slower box and the above
hardware limitation, good luck getting the SYN packet through!

The basic rule for data transmission (especially serial) is:
You don't assume the other end has buffering unless you have flow
control of some kind telling you it's safe to send.

The core problem is ALL the drivers assumes it is safe, and pukes the
entire buffer.
AFE was designed to fix this, without it, you simply do the correct
thing manually.

I posted a patch about this in 2000, then later in 2006 against
2.6.16.20. I also placed a copy of it back then on my personal site.
It's still up here:
http://dr.ea.ms/~oldfart/linux/patch-2.6.16.20-serial-ajk.diff
The header comments hopefully explain the hardware reasoning pretty clearly.
I've been carrying the fix locally on every kernel update since about
2000, have tried for decades to explain and nobody seems to understand
the need for fixing an obvious wire protocol violation. You fix it,
because it's incorrect, and breaks the contract of data flow control
that's been around since the 1960's at least.

As a Fun fact/taunt for me, the sysfs attribute already exists. You can read it:

    $ cat /sys/class/tty/ttyS0/xmit_fifo_size
    16

But because it is read only, it is useless. Someone built the read
side and never built the write side.
So the kernel will show you the default value it chose for you, but
you can't change it to what it SHOULD be or want it to be.

What I'm asking for is just making that attribute writable, and
possibly a kernel/module option to select safe defaults of 1 for the
UARTS without AFE.
Validate it's between 1 and the chip's fifo_size, done, should be easy.
If you want to go further, default it to 1 for non-AFE chips since
that's the safe assumption, and/or no kernel or module option?
You guys decide, I'll take any solution for a real fix to not having
to patch so my bits and bytes stop spilling on the floor without me
having to patch for another decade or more. :-) Other OSes let you set
this. Serial terminal software in the 80s let you set this. It's
nothing new, someone simply forgot or didn't understand the
implications.

If you want background on the hardware side, throw that 2006 patch at
whatever LLM you're using for code review these days and ask it to
analyze the patch
The comments are written so that a model should find it easy to get a
summary out of the diff. (yep a diff, I'm old LOL!)


-- 
Visit my github for awesome Arduino code @ https://github.com/xxxajk
