Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841336;
	b=GRBIat36jPXNx7TZqwX6bQkFiTFSfHg8VHiCyW+tmUNBby9HrywhlSIgWa2ODzbUUcrq
	 +KMhEwnhngp3OzsCHcyyIYoGRYZ89Dyazut6ZJaoYqcpoItpOm7wkWdxn9/BqbBeQfjkj
	 eQIbTzh+RSIM8sBFX8dfPLK/Qnoa56Xuy0j4Z9dosX526eu7wGIx5X831UoTBbvfjHdmY
	 JhhAW2oXVppvMpTsVlh+zHindz6bscC6xpAzyNfguo6BU5N0n9xQALdZatGFhsiqeQ8qh
	 Nd4/JwsTnsB33P+nTpGogxx5DV6jSXalpDD3ebRScnfjUAMOG5zH/AaDA19HwHvoXNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sWFIQGYNYgT8f66TVYS7+cBGmS6CA4ei7N9wv4TI1nw=;
	b=rFXTh/9A6yIINZqZlevJ9vmVBypvZoJyThAfbWL8jl+zlmar5prl+buX2BqXdD2hB7Dl
	 8miL70WUe7QXad6OtXmqsW7OwTqD9QlU4TA6BGEB25I5pDAxyDJRUdu8Q4VJ5/JZTYQx2
	 ie2KyW7H8uL8xNLv3M6nPiGbjNEQh/0STMbe99CyYn886a4S9g/eXfXR2TtQkcRb34EXw
	 Qw8mk8xleb8deNQg94O4n/WWRzTuc9uqz8CqscFedAascCPTMN2k5VHkLI2Mxsp3hrnZI
	 JNt59a2Bd/HD8vAPzskTs48Gw9UgQliAaC9RiLCY+fRCcz+7iWvMF06d9MMI3z6ficw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nm7EHYzo;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5EB606A33C
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 18:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5EB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nm7EHYzo
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71b945cc4a6so820231eaf.2
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 10:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841335; x=1797446135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWFIQGYNYgT8f66TVYS7+cBGmS6CA4ei7N9wv4TI1nw=;
        b=nm7EHYzoATXPDW1FZjoNJlxOhUG7D0OWwMznoIBrKPpdPgpHM2JpXDrKDnsH+444MT
         Y4MvqqMQvY1yn6VomsdqN+nIUyJYuHcP2JYYsBHlzKYOIDBaJ5X9NQAWEu9J+0C232z5
         oE3iLNowrn0HtmtoLFZrrRVx+kplgg1VoL9gncjlWkn/Rgwn1wAnMdwzPV9a8t6GB1WC
         pb49EbfLFl1ABfj5XAhsWKl5RS+PBhXOnrbOFk0zQMIPrsZwSkyTsFVdSe5Ru5Up3uxk
         LWCu+m2mzVzKQXOr+QCv+GozakJFpQqinKGAMfACUciAXcv6GI4e27ZjLB4WwNyOr36U
         7r/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841335; x=1797446135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWFIQGYNYgT8f66TVYS7+cBGmS6CA4ei7N9wv4TI1nw=;
        b=ultCqkdFzvPd8sjeRSJW8sVvba43kwcyvf5AjCvsxoc1JMBSbSDm4O5i/JMpx3OiH2
         1uuAaI4u3ydnP9o3B87VboZkh5iIflxwbr6QhVdMkQe+gKff5UP5B+wk4i1UhCQyTcVQ
         ILJw9gL5W98Jwd5nIitTkciCeJCBKHtH6jHtfccCWkXlbA+uT2+lApCdYEomCy9TRgAW
         ZQQpzd0+W+8QdefhaAIG+5X8YJ6QnOeWiIEEH/nXobOEMaBzQt/e6eIyoMHKcLmifP/Z
         F/isCHHVeMnAtbzfiQyQQTMEoYmlwIy4TN9URxLD1i2HyRaGJLFBLB23GfEcjne+EaCU
         abOA==
X-Forwarded-Encrypted: i=1; AL+hErGt5+W6QvZSb5GcTOEA5I8ecMfthkPSJO+VQFNeqIaBYsq1Fl04O2Wa6A6GvczpYGdbheO/u0TB/IqGHL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BbxGD1mWmnConn/QU3H8vhqXopRRZ7/CHN3ok9CBaEQQfuaPU
	ICd/ScFprlX0b8ppgC6tQ7uRwPsp+uXFcEvb/4eWks6vffWtwKMO8ihJd9kT6eKQCG8=
X-Gm-Gg: AZFdTZfnDlmkoQqR77uhtmJxgUVopGXc9PVfMkhpA5iJygQHdiNJIbjndN75+a1Xwrq
	EuvsCFzAcJ1segk0z6ZQCTuYqyy2A0S71FVglYDebYSYZgE69tMZezkJq8l+6DpuRIbCfGQJNPE
	NISSHXN37NhoGcMvLLIxD8WFtshVsWW1Qmf2MKtMTzPKa+OaZAmHXRu41vxVWxpTLJLKkCE2bQD
	X+liH73V4S+HwOc8iUpkeYzg0Ash2tvzdtFYRaGBlS3JolfPckx/WdNHrf5Rbai7VpkqE3Hthky
	NSBBJyzDmy+8qfRHmUICWXEVryb4g4bjA7h44Hfb6jG/7GUl6ImwOVTwp5wpIlcKFfViB7KRDQ2
	MnTEszGhobamMf9nIxYDkPeZYWY/7PGbFrEsgnuMv1LwaEndr1I7cZ98w+Z/uYzHC61Ohvxy6ye
	aLlB4Pd/Ag7oz7yXDqSAphe9LR9bE7byZ9XiKdLKk4MMHfSFgG3YWW6CUZLHLNdzA1kqXY6f0fB
	IrKtFxSxhlUPc7fKst5GMvVwXN3LVU25t9J2PwYRDNmjyi1Kyo5YyBaTkghet2XSpsYEW1n/LaV
	jm0bidLqRuhS63sEX9G0vASAvZsK8h/rPcHsohhFKTzWMtC4nNrNEj9yAo3yEjfFdAhHSv/wrm1
	wVvBIEGI6AHU1oWeuXe7PXDtt9zo1oo58rdWMuWN68EUg9JI=
X-Received: by 2002:a05:6820:7092:20b0:71a:fcbf:2473 with SMTP id 006d021491bc7-71c29b8badfmr1944132eaf.40.1796841334994;
        Wed, 09 Dec 2026 10:35:34 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac68b6esm2974259eaf.4.2026.12.09.10.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:27 -0700
Subject: [PATCH v2 5/6] tty: n_tty: don't fail IOCB_NOWAIT writes on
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
Message-Id: <20261209-nowait-tty-v2-5-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
In-Reply-To: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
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
index 5e9f2a8cf89d..e2b8ea9f6877 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2407,7 +2407,13 @@ static ssize_t n_tty_write(struct tty_struct *tty, struct kiocb *iocb,
 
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

