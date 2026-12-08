Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754699;
	b=wBBApHOA9AAV3epTPPy2UGQl3pU/e9CDMLxnnKOUpVT6ZLWZqs4gt9Sq3NEyyVOgmjvx
	 fPGQIE3u+1eVOc+iudehBEDtOeTbKSPgELtD3Kp6SXOnBWwE6TucdXaKT6vqDzF3k5ewR
	 lah+gfASXgKxFiCWJBelYetxOzI8MTYL4JTYJbFDWz8LgtrieVvKXgqcdoR059otpBLM4
	 p0LBjXJXVXlr/my4ZclRDKns2YqvtCkjPPneiLN8rGeEoFpW5H8z7iLrelLDK5g/NnFnH
	 VuYq3nK49Zk3EPI2lst5KdW7h8/q4qalRtF1pIBxVSsIhsaMzKUSrZbFq622S47SekA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
	b=wU7C2F8iFqTCrBJaaQKVAGg9skaersdtd/XZwf9+Hqo95D5w1bI+CMdrf6R6jFJL0Ar8
	 Tz56afrkdVJnfiMGJ4bL1YOL9ioMWiIXZoEHGm+FPzHUkWlEhFOgVWya26QkOsNChcpl3
	 3vA2yfkAzLoMy7j/l180yXDrJgnI1w1nH18PV15hnl488JZv59j6SQgvGhvImGLJdi/9y
	 ZbbCYxOjlIMKE6rBgHSy/SPizBkt3fH2X38MA9uIY5/ZS6fZVARJJ8cNjeWOXDhaMfdKF
	 QlNUZbIYrdk/a7cl30YuIkiNb/TPdYemfTqD/D/M/kPKMcuAbkvj0dkhh9SwYcIYbqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1308C606A333
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1308C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e740a7131so10132241.2
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 10:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754698; cv=none;
        d=google.com; s=arc-20260327;
        b=ew0oD1uoR2ZhSuPDsdD6x8UnehRvWWYOe+90e5Btf5Ej6v4Zt0jokyB0jd+VozsSBQ
         COHD+nmWNdvk+0hHeuaiKAQMbc5OO3QZKSi+svwBwD8azxhvqkGM0C1bNN8s2Jn/Jag2
         X4raVWSiAvi8VOOIMMlCXfrCKRIyiVf0lXgnWZMnvke9jq+c1/HWHYPKNVtpk73/szzn
         LmjYzZY506tgK7zIhbIb7nBswuM/I5YYoRdo2RyA9Z2dqDlbYJTY298Pk4gnEzQrd5dB
         VChUDOHTzMZr2nJupTzoPATfFIFm7oHzqe4aCgnOi69WRzZJnhZvT/u0WN2J2eZIDjBR
         SKUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        fh=aavOvtV619L5J0WGfOljogjhvORVtYnNbCxm7jv96OE=;
        b=JnQKWC4vk+z/x4yd3+TYIHzir2naiQgrfCxG+3KweDcj3AXvMyMR7w/Ui57K9NesKK
         kMF+cQTTkefvgNLvUrFxQvE7OLrolZYuqoSBU0mt76R/byQpmy9FDcUckZv8+BgFb0Vc
         S00w0wAYKH5CZBMze5OUUQlWMig1DcYIwhLJYKWkAqH/G+1W72H6yOnSuBbvQ0/ZWeWZ
         GVKHd5TZSlTdOcO8sZKghgxms2EcM9MNglB6c0gmJ1uzjyUoqjnLise6D/u3VtOPxARQ
         m+ILzNJZSP3+SiyUz5pJ6GhYRhc8kxtyJmFqiSCMvAHCyZqqT8LTBUHEAPyDfqDqH8mG
         HmDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754698; x=1797359498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=hMhnRgW+cVT3SOMgOTZp73cy+dNeRkFKHluxwA608euM6gfkM8GDYbDV4o9XDeQAyc
         lI76xclnaWJdbDN+9dwIbRffW6o/bVqJCJ1x+7220sTZX4Z3b8u27QNPK3yDuRToeEio
         NesAn8U14n/qpLygxszHJWEDgxaZbZectaCz5qpgpUHEf2ZR+Cwj+TSEboQAmskc1+xt
         l87J5fDmINgsKLP+QrCZOGWbrX+D2Qn+PSpr5FUkRMCtWBGN285LIA91IG0cAWbQhjE6
         ecUyyc8dZPHrFTiJ9uwrz1L3AzDGnH9v3hbuZ2lKaVboChEqWCOna5unPxUCf4mdEFjW
         cVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754698; x=1797359498;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=IpBZRSscjuuh31KAX0QhI2m8k2dNZIQW3ciujIpn5tEqBnADEc/zhQKGbcjbt/ZhGS
         VsFIVHQdxvGhBpUCoEff6Jy56mZNKgLjM8CpmMv6SSw8CBSTCSH309DKGdZWkVBh75Bq
         uzvX8HPnETsg/EgGfs5T/bOvjuJ6X3AiffppXFsMzmN0q6OY6faiQjhSxCX3VlPb0Es3
         c9iSSyIAbiBJRm5gy/soqW5k8QBFMllrFQnuckuMo8CPagA6Aqe+x5GxLvFDqy5YQBN/
         LREc6BeLug9Mj61NZl3pvy0mrqdozQ+qPdHtigXveOeQX1hId8aX27cNgjLuZjl1sdT1
         c/Mw==
X-Forwarded-Encrypted: i=1; AL+hErGzR2Fm+eMzr0LdNnFsIa4Jdz1fu218HFQ6YavTmE3AG1c2tbjwxa8RG9xqonAgzP2NDIGTxix+gNxqaso=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg9PgKeUwas02nJa6H3okfbs7Sq9ud4WIZbNKn4zOfFllwOFkl
	AjHt599FZNTnQT9CwzquOUbJrC8In23jD1BJwAE3dyLqQs50JEgFSok8t1rvIupxvM1BUaV/FUC
	blaleAZpSVl+VdvekwMwQbc1hbz9BLXU=
X-Gm-Gg: AZFdTZfYStwRxxk5A8mgJhJcxnb5gz4ML0swjv6AOav6jrrj0LJValaYQsA9/6ey+MT
	ERVy07oloM4v3ccUzKM98aHgiHLup3d7RpIj69lB/OLzyjMJ3TMYDkk6tO6ve+3BqLlPoseDHYX
	Cs6oIz2F0WCXs8f9qtByVUPNtxC5q9a+Rz1hafIdSuIV//55+/uUEB4UvUZnIWJiGTY3qf073cW
	zj0TPotCvwMjngnBqXEXDMnfZZVgqJHMPPYpCZ17tjdn+pCsxfZUkdWKqDno3UbDMBen1Gg/UkE
	nZjutsHRoQPZeKZ6tLNdgq6KZ0O+I6twGcc9UWASaRuhQ2tCkurLTuDXnw1ycClqgHzWWbpQ7Fl
	430nnAbhyx/5dPXI9gQX1cCwjYldM0I1MvlCHHZuYftvvY2mAMymJb6AqB0LezooQLdlHozo+9i
	YRzUHX5Vk9XpzxqqHUXGtRWSD0CNAF8q3bcITDya8JXJOm3dIwYl+cFeuBxqkeEifV8W5UUvztv
	WkhxFs8TiH3skbduzur7/cjGVHuW68=
X-Received: by 2002:a05:6102:6cf:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7db48ac8f3cmr61428137.5.1796754697899; Tue, 08 Dec 2026
 10:31:37 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 11:31:26 -0700
X-Gm-Features: Aa3M54pwP_ChFYes77yYFEyJHk8oNUU3pSOo_jtcQSuOnecEE-Cx7FAOnOjtRnQ
Message-ID: <CADvTj4o=rWqqEg4Kn8muLfXRkX4ECsNqRgRczunuG0NvhAUF6g@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>, 
	Christian Brauner <brauner@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it ca=
n
> >> then sleep in io_uring_enter().
> >>
> >> Patches 1-2 are prep. The line discipline read and write ops get the
> >> kiocb rather than the file, and the read op becomes an iov_iter based
> >> one, which gets rid of the 64 byte bounce loop and the cookie
> >> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> >> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> >> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> >> failing a nowait write with -EINTR because io_uring task work is
> >> pending, and patch 6 adds a selftest for the io_uring case.
> >>
> >> One behavior change to note from patch 2: with VMIN above 64, a
> >> non-canonical read no longer returns after the first 64 bytes.
> >
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connection=
s
> > that they care about the overhead of a normal read/write?
> >
> > Ok, as I write this, I guess cell modems would care as that's how cpus
> > are tied to them for network data, but even then, the overall speeds
> > seem quite low to require io_uring.
>
> The goal is not specifically to use io_uring for tty connections, it's
> to ensure that the kernel drivers are sane and predictable and allow the
> use of proper nonblocking IO for any device type, really. We have a long
> history of shitty and unreliable nonblock semantics, and let's not get
> into the historical mistake that is O_NONBLOCK!
>
> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

One rather common issue I've run into is that uart TX doesn't have
a good way to provide frame separation, we can kind of hack around
this issue in userspace but it's not ideal so I had prototyped using
io_uring to allow submission of multiple opaque frames:
https://lore.kernel.org/all/20261208-submit-serial-framed-tx-v1-v1-0-07c775=
4dbdee@gmail.com/T/

>
> I sent out 11 short series for this, with the hopes of closing all of
> these gaps once and for all.
>
> > Anyway, sashiko turned up a few issues, if you want to address them?
>
> For sure, I'll take a look at them.
>
> --
> Jens Axboe
>
