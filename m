Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711448;
	b=qG48vy0UXhSYy59awYpUK3bzUH2s/Tvw82buQiobSE+j5w+Zm1Edk0sUsNldqI+baxAd
	 S3SvUJOhughh3KPAZGF9xL3ufVRw6lb0DPUQDlD3FyTBnQmcScmWKi/WhztMD2wfG2Ke0
	 qdjCgI1OcvCLB9ET+IjBxoXiqPaIzxVn9GnkL+16pA4krjwgjror+RZ/tR1/EmsPVER1j
	 KEEofzL8yqR2kZ6Zh2i2ONCnSivr2E5FXYfwnQtbvF7YjFRjMPf2oCUaC1UIbePe77vG0
	 +EYS5u+pvAc/ig1d4ATv7SEKTQiyl1/oZ/ErfEiHYhFeprfHO+lejLgOvfUc5d0bD5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
	b=M4KX9621s5bcMpMyKkw7JcEcQFNligQzl/0UgmF1oDmcWhs+5FLxsmjc/ZaAY/9cCs7P
	 frAoxhqWsP++ZRqh/Em9hROhFE1IbbxFLTJbGcRH8nlA03jKUYRoY1IDUvsi575HR4+1U
	 iJh4X/UyL0W5Vigacj7xZqaWv1cBujLzDCr6hGRoDlvs026mT0ZivVT45kjqrN0WScDjI
	 fIyzxqiOy/bB21prbMoIq0PF2dy3G/mET3jXPeFVs4lUq0tSh07N37+LmAcY6mofKj5LZ
	 MalPaHvVb7gAl7pTwBQDtDqLRb27CUXsMDc13+amr56FH1akqdpJeNqPNRAr6gxzLTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFB5606A32D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 06:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so450462e0c.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 22:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711447; cv=none;
        d=google.com; s=arc-20260327;
        b=ogxM/RVOqMll8H4j/CQqEztoKHkBv8XEJk9Npmg/QrqJ5VGw7Vvn2dPj6glRzXI8f5
         3txqVDw6V3VAkBfnPOZOcCbWDLmJq0wz1+0OFTAnI8S+YwRC7HMCVEoodskYxNXv22/Q
         PF+h6xQkwcfyIuK78CZFT+oUuKjNH9Oc8UckplZzmQBdvbcKrYInUbp3pERgKaIrtLW0
         7S+X4HaJ9KEa9D84w6FvM446pA4kreOU6Ue1EVDg6/g166YdzSa7EX3Rgh2MLZYRdyuY
         IItFLvfOYa85stLrzKUzZfDJF/24+8TE8q1mGZxB/NMdLxr3Z+Xx4Y5BQyYern0qj/L8
         EBGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        fh=MTjA4hXRVVwakK77IaxONA/g68OkPFAqx312L+cxQqA=;
        b=g1iEBaifhjYB2duQilk+vyALeJeCOfYFK2IdGmtl5bNhBVyFDcoJUv+8uU2+hEnXiY
         heGMeqPyAEKAZmDXWALnJScPrn7cwl3B/sgzzflTr/PxDWT8ZMzJqUNMHMvW51NhGBEy
         rBD/exXE+2eqn0AAjz9ZW2Jj6Zp9F5B/Q/h2gI9FVy4YNUwZpak+17M6YvIHVR+U+Blp
         cLBytNN2dM4dkxuN86rx7v06XBJyMmtS7/Mlf12k6K8CiUeBK7n9BOQ6fkEiM8JMJqGV
         u4e2SOJiFb041QjV25MtKheCQlZq7IEvfPvgQjc71HhaLMIJy7pBYTgQN8acTjCY0ajY
         Pmfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711447; x=1797316247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=QuFABrttpbDnmCN0+weQ5KKalgC+jX9n/qT3NZcyRI1fjTtd3uDzEOXSI+zv+6eRlt
         MErv9KczJlCs9PIdmJXb2+aDAsh8XTXA937ncsdnxrZFtxC2FkgQsxbgvFebOBSLTGpv
         aBJS5qBHetiPd4O7YOoa4j4hceg08Ua4Af9XHV/8+M5Mtzzi/BimskiHikUiRfhR1JpO
         U3J1FXIhR2GQBbrI7yHkdXVi2N1Aw0HXiAa/7N4982JO4tboS7MV/Znb4VDAPRetOoks
         W8H4rDB+t0qlmMiZtPa6siT0onRboxqbmgqSi53pGYC7asRPT7SeB9EbFr793VtW58KU
         hukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711447; x=1797316247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=orYNdEDcBaGA8JSj3jAPtLVhgOtGo+rjBj2UB2be9AVDyZ9O96AFFR6G/ZETrZT4ZF
         1BgFQW9+P007Ycn9HO3BbRjvFdXDGPCRkZb/PeOyHf7BwanOwZCE08EzITUdhoy7++13
         /4umwisbEG+2obN2JFs4jz2vMlmm3MjdMfp0hxqkma/H+E8ac4H0NhjiivAIuNAKrfy+
         k8QCK2nfbSn6WCCW0rSoH4Squwnj/cDAhM0VQ81pCnOgote6MFqDFEI1Dqtb0LtCZzmd
         5JLCUUT0ITqMqJ+ryu/kQ9CqHlv7crCnfq+lXDmO/cEDFq6MdjaDJ3+FapnEchxsCpwU
         YM0A==
X-Forwarded-Encrypted: i=1; AL+hErEl3VLJNMSwqWStYkE9uV0OdCcgVE/OX5vA9gVs87252Q7Qo5Rze4I39algsbnBsaRTTOJa9UexmNcsJLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPubfioyn8EHqzE2rVPL2vZdpAwIR8VfTgNMSXUXsVgAnc93cF
	ogDPo7E4drNE9x8gxKwq5xtiUlkv8shUbiOfMX9eqScG/2M6Oax7MjeBFcuxC8Zjj+Yb8Xry2KK
	2anSZTwB7xii3T+r09a6kSdX7DI2rYZE=
X-Gm-Gg: AZFdTZcToChBWEpOY1zQk1IDQ42k5V1k8sFu02Hi8gaQBSxhffTUTVQQxFZpMM2aYYB
	j3+4l+d4tEZfkxThmLhKp+dSoCeFuNMOsRgWZSN+VGJpyvUZv63odNhiuOg0wuZzXbyi//ao0U7
	jQmPAxVZqdNc0xI5ohxV0uhdxVAk4kBN3Su1Bq2kPuEjI3tQ4FZXl52Se+h16aTuYcBA7DhAO7v
	WiYFC//ZF8uGKCsP7QK46ZFm44iO8ItGk7gn1gQUw5vgsUjV8qcCBTn0NspyDrOA7fOxBtnw84k
	Pnl7SxazeFFCznAifoSFzCRvWa/Ky0GhnSgVlqxBIkvlCcvaHRZUqumZUMioxvhTVEZiAxLiiII
	GZxZcaO5sYaWxl30SbbSqCWJd/H+Pw3AyerFjQjxxB+xofU0ghkfxObCEYFkR/USdYCcstllsRt
	f4vcpi6Mou5c9DPs14d/u7LfM5gHNgLnByiFkJ3qqvnyufBDbpVLDtlm9Aco6UK6iQtvQOvNBQ9
	Uhvn3S3+BqTWtg+4Cjnp5ckflwkX8I=
X-Received: by 2002:a05:6122:c9c:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f0452a7ebbmr2426918e0c.14.1796711446432; Mon, 07 Dec 2026
 22:30:46 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk> <2026120809-stubble-disloyal-f8c7@gregkh>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 23:30:35 -0700
X-Gm-Features: Aa3M54ogFNg04RELarvMFds4n8o15eY4qxNSdKRLr5VmeH1q-mSoboPSuLYzlTg
Message-ID: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > Hi,
> >
> > ttys have no way of being told that a single read or write shouldn't
> > block. IOCB_NOWAIT is never looked at, and the files don't set
> > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > io-wq or issues it inline once poll says the tty is ready, where it can
> > then sleep in io_uring_enter().
> >
> > Patches 1-2 are prep. The line discipline read and write ops get the
> > kiocb rather than the file, and the read op becomes an iov_iter based
> > one, which gets rid of the 64 byte bounce loop and the cookie
> > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > failing a nowait write with -EINTR because io_uring task work is
> > pending, and patch 6 adds a selftest for the io_uring case.
> >
> > One behavior change to note from patch 2: with VMIN above 64, a
> > non-canonical read no longer returns after the first 64 bytes.
>
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?

We run systems with configurations such as 3 uarts running at 12M baud.

Would this help with that sort of use case?

> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.
>
> Anyway, sashiko turned up a few issues, if you want to address them?
>
> thanks,
>
> greg k-h
>
