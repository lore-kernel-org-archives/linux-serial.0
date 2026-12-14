Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292596;
	b=GjJ9zNiqnX6YiuAtIZXSGYVJiSYfxvVO5vXfex5XqIwEaDAO51UUaG4UdkePBAR0MUDa
	 rHdRMSRPFPgxXuIscoa1vvQq4bkKYu+38lwY3XaMkaE3xRoYNcFINwEZgK5SgqH2K8aDA
	 nOZuOOXiTEBpOB3X2mgWGiAaaEqvHH1lqo+LIsQ4Hj3zuiu2L4dWYilKZ2KN73tx3V+VQ
	 4NWi1V876kwJiRHHDpOE+BIy7eWyTjdEa3LIz3xYwzQcj5/GDqVOMZkO0oFiWCxriPXOq
	 n+Z7WgF54+RXS/0va+3XEL6oAJGYhZiBeINq+84FDgiOnP83JAAt3b/4WTLRLVyBKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oRCalclYpcm/9UOSh5+LtMCg+LkTaDBGTzC4MAnRbFU=;
	b=bgWUzJmhl87nur/tGyh3d9Y0SGPi9Z7DpcUogpR8oVB5pqbKyoxH4MhVa3lKQUJkBUAC
	 0fuR/H/8GEFxG3QodmCl4SL5rUb4qQQDys0vEwOIVkTCX3aV330oIdTa9bKL2P2N9KcaZ
	 JKGJq7al7+y4shCSSPs6yM7+mt37psANvBStoxp4IqsjEjUJlpzt1yNalTYrEgLN2xvDW
	 1/k7viNYdJHHhlqUQc32BQq8l4o4N7rnCcSc3GIrAYa4gSyCVYPOiWPBsFNx+2imXoZZr
	 aznpy7kGrv4Hdv3R59yS1LmiFWBvcWCg1L8d3M5EhrfxnpDrxYWwQo6zR4iL7s4qesQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Dg4E38Il;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125A8606A32F
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 23:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Dg4E38Il
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0464dd6b6so1024555ad.1
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 15:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292595; x=1797897395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRCalclYpcm/9UOSh5+LtMCg+LkTaDBGTzC4MAnRbFU=;
        b=Dg4E38Ilh/tX4ReOjpL75eefCHIVIVRCdAqkzEtUTVGEpKznYpwcm+/lLXn97/lSts
         QfO+AoKkQXszFhpKpkwCsIaSIUHbXaIhQODy2ZnbLu1KtYx5DrXV8z5b+zVEqo8alrFA
         zpMrtGcgG5vtFyChRo/8V6//5wl/+Edk6yF0t+fd7B3tjL5Fph/oySluFxdHv4aK4d9O
         Wm33u1gf/y3d0RW2tnZjuGC8+GaWBRjWKj9JUlzWwY0jFH3Dp06d2IqlwKhmnaaRS8Ln
         r4QACI36XSkc276KLnznaGFB2wQIYqx/t/dKiVLsVC01AeDs42IHHfBdze4AQUUGSBbR
         s3XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292595; x=1797897395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRCalclYpcm/9UOSh5+LtMCg+LkTaDBGTzC4MAnRbFU=;
        b=V9x48QFdpvJ08xr8ha32EPwo0VH65AcPFbOBMQrCve3L/+bWeuOAxnqSqRN6fYBd4k
         BAFcLv8lqVU+U9rQ/LwYF34gyYx8TjYBQtO8D/ngKLmlsAtRvi69yw+KzXvyeIlbhZOI
         YpXN1fU74USBJAle9wH6QJScHh0hQfD/E9CNeuzLD/g0f383KqtNVGJJ4+LZ02xOEWFe
         tnrQJM9xVsAj+78ehRkUM5i01cyDrc5R0Ss7NhV/UTSg4EvlmqQiccxfUq0wSBgWnw32
         s3ppXJPBTzIqDwU8dzvLopUeWCM1oXb0TfwpIR9k1u4WgKVG3UBQthsKZ0UDRWyRw/x8
         vhfg==
X-Forwarded-Encrypted: i=1; AL+hErEXIiWECqWBHJWa6jGxedbXklsSKGKHF2OZNP3+2aSrRF8WfXbAOmBmROS4t9cGqVaT0tseT9LRn2wt0RQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+v8Z7CoSCKda0nIE9wyJvy4R7F8Ibu5S4c/AqIxLGEb6Abr7w
	id187wfQXHZzbh4tn7+bkCxguvmF96E7MHLTihat+3XLbRqaXDAiBegumiaO+LU21hc=
X-Gm-Gg: AZFdTZf9BecheCtQ8EBhpbhYLazutxSL36tNFg8UK8jrkJecwjeCZR/jaRfWLFXoOGZ
	HQ129Av8WOLQGsU66gnCfiXlgI4KrkwWl6XueiP2rkfJf89s2A9EAXUKk2EU7Z45Op5jLeK6qrL
	fQi4qfbt8qPnAXziSrgxeMJFrBNdi59+QjPTZLyBDMxyV8lKIL5WDZ5y6fkyc08PLSBCp9FwJe0
	BACWGcEL8ZDEdlWzdzqUH2PSbuNDQpExuEXWurbAkVya2h2HrrZvN3oQOy9K2ct6IgQbRtmTXQ7
	mvkS9K9TvIlERQIahvBD6ftCPPWz37ALC62LR7NFd9kz5V0oqwB/AJ2g/9KND3L920neazJcQjc
	RRWGwXvHs+l6+yRdBrTYFBOHSr9fg5dMOvlbrRdhiPUl2z3fvjmxh9DyXJjLKk4G4nRPtofX966
	Q4BQlokl1GklNiUIKn/NLLDbN/0ctX0Rj41IXtexxK1SzcXmDzEC/7pXSeTo1xpAy18FMLgad0T
	6f1l7gsTFIa7/AZVrAm7Zzur33c8D5Kx/3QIRSkTX0EngPdgqhsmB9T0vu+brfw6Lng+EQAxXy7
	AKIJt2MZqcN5hyLmuYP2PPrAqmiCrhR1xk7nOmqapf5AenZsDeOJssWLJUV24J33K7I4ZIec9h3
	wTNsRsvMj5RBZkElg6BL973TiL+EWboyaxcivAAfaVUUCEQBb
X-Received: by 2002:a17:903:38c3:b0:2e8:6ae2:75db with SMTP id d9443c01a7336-2f4a92d005bmr67670515ad.41.1797292595469;
        Mon, 14 Dec 2026 15:56:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9d12sm380935ad.63.2026.12.14.15.56.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:56:29 -0700
Subject: [PATCH v3 5/6] tty: n_tty: don't fail IOCB_NOWAIT writes on
 signals
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nowait-tty-v3-5-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
In-Reply-To: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-serial@vger.kernel.org
X-Mailer: b4 0.15.2

From: Daan De Meyer <daan@amutable.com>

n_tty_write() checks signal_pending() before it writes anything.
io_uring issues IOCB_NOWAIT writes from the submitting task, and that
task often has io_uring task work queued, for example for a poll request
on another file that just fired. The queued task work sets
TIF_NOTIFY_SIGNAL, and signal_pending() returns true for that. The write
then fails with -ERESTARTSYS without writing anything, and io_uring
completes it with -EINTR.

A test that keeps a multishot poll firing from a helper thread while the
main thread writes 16 bytes at a time to a pty with free room gets:

    writes 20000: ok 17534, EINTR 2466, other 0

Before commit f7c913438533 ("io_uring/rw: allow pollable non-blocking
attempts for !FMODE_NOWAIT"), io-wq workers issued these writes, and the
same test gets no EINTR.

Let's skip the signal check for IOCB_NOWAIT writes. They never sleep in
n_tty_write(), so there is no sleep for a signal to interrupt. The read
side and n_hdlc already check for signals only right before they sleep,
after the nonblocking check.

Fixes: f7c913438533 ("io_uring/rw: allow pollable non-blocking attempts for !FMODE_NOWAIT")
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Daan De Meyer <daan@amutable.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/tty/n_tty.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index 9873b8402b3b..1f691e2d24eb 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2425,7 +2425,13 @@ static ssize_t n_tty_write(struct tty_struct *tty, struct kiocb *iocb,
 
 	add_wait_queue(&tty->write_wait, &wait);
 	while (1) {
-		if (signal_pending(current)) {
+		/*
+		 * io_uring issues IOCB_NOWAIT writes while it has task work
+		 * queued for the task, and signal_pending() returns true for
+		 * that. An IOCB_NOWAIT write never sleeps here, so a pending
+		 * signal is no reason to fail it.
+		 */
+		if (!(iocb->ki_flags & IOCB_NOWAIT) && signal_pending(current)) {
 			retval = -ERESTARTSYS;
 			break;
 		}

-- 
2.55.0

