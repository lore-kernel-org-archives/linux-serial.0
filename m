Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679170;
	b=tph9+PrP19x+TKweD6Bzhqx2uLpB0i/5XhpXQNIAtrWqZpR4Q0Z0G4xi3MTfIKUpL4RV
	 SCuG+Cp++FwXRjTHoEJwbVfmoN/y430QH6UbJelZlZgIQsT5wRW2Y2xy6p5elWoj6DKfZ
	 80PshLZWHgNOUcVuxriPaunkYcDd5YwCL3RjprIvOQ1JdIDAgzSZvqWif+6qg+k+HYt1f
	 FZc/jKKEJhWpYenc2w/EfU3yKZ0mdtiDCOd+/fD5c0+9D8Yt2obfaG16DVxuLEf2NdLki
	 xAaEh6b0ULasHmTr7PnO7H7N8QW62ncUILYn6AjFJiflr+Y//GwXn+B3ZFS3EsklTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yVOtEWIF6Z5vNexTJjDq+FOtCsHpjixq1Zj5mmuWqX0=;
	b=kDVo5lXsEGsZdyY3v8R7mgRXojRkiRdYrEvy/JX7HPSN03gVPJxHwl2l6blEiFNB+s4r
	 5GcSeTYawhuel41v/KlqYrFNkln/bb18ZR9i/oR1CmQHqqKz8QlRdc7WrAUH4GfwKsM7p
	 FsshQqmgrOf2o6NZfs6wqY2UwKLwglO1WXJ9Dy8juBSZ3+EzCilCLOusT+AbxCHxuup9p
	 74EtyZOleZO+MagxD1qxvS3FZVrLUxfGB1vK0WcyVDJJ1XR4ElnskQ0sfeQPHTJWBSM3e
	 rtezlVUwlOWDuEk1q48GMrEtSqc1kd+2loeKgxuOZzmasYgyflgKrD2i8r/H/3Dto4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GpWgUJ5O;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB55606A31C
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 21:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB55606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GpWgUJ5O
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so5611726c88.0
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 13:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679169; x=1797283969; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVOtEWIF6Z5vNexTJjDq+FOtCsHpjixq1Zj5mmuWqX0=;
        b=GpWgUJ5OhGIcs1RM4ouRX4kyvF15MBCfvZdTBkbuEXVtB420HrGiz38w9KlOPJe4iT
         ob7Gv+AfX62FCOYWytbEzTtdbCFQ9m0xh+P0MvZYN4e2RnpXubmEMQVEDl+VdtcCtIEI
         29tu3BFWr0V4SvAXEGq12HdeTF2F+iAtb1heDuyzCGJpdPTJrTLUfqPPem2BOGioYpOx
         85Lcw49Qn6M3NidQb3hx+OIhe1BReZm9WnQIn8yxUBeWZATH2DBr4pmSCMtFGZ6U0Hhm
         aIL6v2txMSu0q2bvSXZAdJwruLnq+w5Kuwsx8w42qxC0P4OugdrJk7nzMTGgKR1iBsLJ
         5XrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679169; x=1797283969;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVOtEWIF6Z5vNexTJjDq+FOtCsHpjixq1Zj5mmuWqX0=;
        b=hssQOFMVo9NkHebuQZZKEn4WDgCfLPx5hsnXoCrDme8KSH4pcFl3AGKP7wQV0ro2WT
         5ZgkBvLkTq4YuqEcw5MDkfpfh9SKtc7mEOewt9ZlKyB/iYlFAD2RutrHmgRSKD+to7CF
         CB1+oDFD1/F3kJXYUUc8ys6PoLwJrOm0SuwYHszuKF3E/68NOK14C9krb08Apmq86tSk
         fn95PGLECnScBQcUJBKvo0JJvppdYtETxG1vYKXoVBEj+vpm9DPIUDGha3YBf99IAyVI
         3zYK28AruAmC71XAhKwiEtEce9rGVoARTcvSa3gYNAx2I0t00wN+JTulHR7UL8GnYgVP
         hnIw==
X-Forwarded-Encrypted: i=1; AL+hErEP2TQe5ZR+WYChM0VWcfEledf3x+FiL2crSqyTfUknedz/DOme+dg3WmZQgqJWqE4wUu7QCJ4Bv+qQPxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEkXHr41fnLajx0dT6j8jjnMnSnFPGnNbOIrZDz0GbvjWfxzdU
	G2FYojyapJjCQi+EVjq09Hx6k2w4jRDll344XRLF9taWa9KfoVj6qskxzoCKPgLLM1E=
X-Gm-Gg: AZFdTZeKUmvu/iMLlRA/bOwPV8h+H9KsNW0riWVBcoACV7LwL2GTgROuGNYq3Foplgk
	bF29t+nTiOlyekKoRoddz1XXsk+mVEO+DwaEeqY2k2EEjA4AIInF4H/DoU8y8tnap60uGRQnPCR
	uY7j5nPdECpe1rVVx1PSa2jZOzGyMEHdNqH0Kr16C84qUco0VX7f7ztLRDlIz1XhNiz3UG5Zj5S
	8i1A07yEFgcUxr97cjD8gz+mCWBTonRTMt6719IP4CF2XEj5BTDK1fvtL/gULLsArywN/SF2Jrq
	2m9TuX0J53gzfLDqongz43azfNXLCdQ4rRAO9vjLttAWKRMh5KPtV0M3IN7d9SR8uYxv+yjCg65
	02qK3J/2xzw2mRTPAfjP0RNDHL/X8KDxzBb/cMCbO/03NxVoYFSv4CfVSIT0aJH8rLXNoAje6F3
	NpGtYxDvOK/HFovbnbnaxePCc7yuL0UBGwJzfYHLKWg9CIoXfZfNs9D5xaD/N3BZFxl1XAG1Aa2
	s/zjhi1WgFKy8SJwcq/WVeauopZlldjzOk54DF2G8YVl4sRL8OMQrBTn8zNLUyE1mGWLYGGOKd9
	CyZ3GntbBmdV6ev3MQWXBfwopvTKeUaA8mFmiqNwlCcs48V8vrwgR6JgDrDk788gsNHwjCwoIeN
	Nj83kSjXZ5sfYejHg8iN3DtHOlNUBitqDYNjLYob7Szfr7SKfHZBZJvcjPR2HVqWULRaThw==
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr11686535eec.40.1796679168740;
        Mon, 07 Dec 2026 13:32:48 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:32:43 -0700
Subject: [PATCH 5/6] tty: n_tty: don't fail IOCB_NOWAIT writes on signals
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
Message-Id: <20261207-nowait-tty-v1-5-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
In-Reply-To: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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
index 9dcb95946d28..3a00785f8ca2 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2372,7 +2372,13 @@ static ssize_t n_tty_write(struct tty_struct *tty, struct kiocb *iocb,
 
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

