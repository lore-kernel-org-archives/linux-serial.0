Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679167;
	b=i2l9ikOEjQYcxV/KKLrooNVRHyZ25XLi1cBMVu38HQb2IJETjtKHXqcCPpIfO1Tbb5LP
	 CPzx+jroSWGnLlRMd5Zfj3F6J3P3HD0icbtnQjir59TBvvr328ZWnj5zTCIvDjF8jjVkn
	 Y7dp5ao75yUJHcYUAbn87BdivgciGxtQKU5lBHar6qLgksFamiyWlsrb1iuo3vb9bQWRK
	 Lk2WsxOVHdFB5rHGiHdxvyOrN+IhKmz2+defmRIYLs0WjYy3ODq01vicPQWNlW6Lvb7VC
	 RdrD6+8+mJNbC86CiQ0fCdj2aVfRVzVyPmLhvc99Hk3Zjbnukh9sZ/wOfGqVHjmImaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VvVbbK5wUOC/hlcOkBaVIm0BrkocSozt91Djby4EWTE=;
	b=3qV5aqebFUQU9lQ3umU3+L4FajSZN2M37muFfhPShxCEw+p8v14BYV2Y6cdf1MaKkf12
	 E54rZASPeG9wSCSCWHHS4bVBPWQh/COJyw5ApS9BkcMvxTA/nOspSBz1gXDhc4T3H2l26
	 2kigtA4OM5FJeZJ4yOcYi7wIuyJKBZNof3N4yneGpkJ55IuAJ9ugZcZgdtnSoH792odqN
	 osl1zP4UtomTKU/5d735dzBKY4aPzSc4Ky4op6IPPJHZtAbB/nveUNqlg4IVZzxXVy7yM
	 1bhfoFcDroCmTvQljPLDkxlUgN6rvo9VvdDdw+3KBHkVQQkTPwsHJxNRdI3/uibYRNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RUkgqJdj;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B893606A680
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 21:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B893606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RUkgqJdj
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4432701c88.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 13:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679166; x=1797283966; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvVbbK5wUOC/hlcOkBaVIm0BrkocSozt91Djby4EWTE=;
        b=RUkgqJdjxyB/0E+yRGKk671g3D/HDgrH134yUr/yGzvN25K/pbAyZtyiNVVrkhAMGv
         OAkoCMRm2ecohhdDIIBUZk0wN7VXHDi8NwS7pIU3pjOYdA60I+/kCXQJiu2uF1CQ0vK6
         BZjo4pg7UNJOMPB6H1zMgvUUAREb40y3tN+hMQxRsmpmfFLxGKjIqY01Vl0Nw1kl/mQh
         S8AL7MW4NbVpp6wTMJJ1xLs+IoNxYyqrNZp0+n1LPteRA4R1b8cXhdJ3tnyodV1qKWCw
         MChWrt93CukP0c8HMrvLWB6gPln76gcVtNlFhAsHNFZN0rbJIDdLzJzMuhvJPF4lkT+K
         LvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679166; x=1797283966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvVbbK5wUOC/hlcOkBaVIm0BrkocSozt91Djby4EWTE=;
        b=yEl/9E8k7ZCNn0mbuow/yVUODOFJZjQqMPExpBXZJOFzFQJ5ZSuLQT2FABEbGEkUa2
         sx9x92jt1OnsdgCDQaOCZ1Wp+Rs0VPS38Wdc+jJjJb1pjipBvQMSi5M6Gh/Mm4MdZqxK
         oSqUcfVGWztbiygprZPO3tbBbWGvBcBuJWeE/5lO5gYFVFF0QUtIAx8oyRPHbNVc28w0
         kJDTUVl447q/zgzIepC/NTDnOgaE0jPbA9v2PGqp3S9jfDA+xlaqluaJYOGap/1Y+IgY
         HShfRCvQ8xekHBUuLpUqZVb+PJHu8k2KvuhkflnhpD9qO69Ha28/aZ8U41lC29AviOxS
         vqkg==
X-Forwarded-Encrypted: i=1; AL+hErHivktTXSJBt1SRgR6MO26zay+yt1kMDQu1xyNiLC/n52p0ITOYmmSIUQhP5y53hIL38VKPPB2awvcouxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtrMZH5GKNDsi3CzPKqfIxJss8m/e0+4UbnXJFkSCIAIiTAFiM
	5IQO5g+5Fss+kzLDFwn0ZrC3GDOfhlAapyHZArdtrmp93OxRVDyKluEFoiu4bF0A5i8=
X-Gm-Gg: AZFdTZfAa2LCvF8U38QTx2+jNcT9rwKqpgA7YD4RaW2IV8dcn2bCtTPZC/J8remubAb
	iiFJ6ApAXZvF56diLzltvPQIPr/HkSt+8jsF+yor7++Mqab+YE2fUFcbMo/E3xu+4Qhwl/925R8
	O3SyZW1+OqIihGu+GykwLY2SJicnkSkuu26Rj8TGEGX5KYuumKcUXAGeuwdv9S6PjP9E9/MZmE1
	jSQfJKUZybl4Y2mJ3o45ALOYGLRUvGJi/fC0jHfIrr8VkDb0OzXvrzIOjUkqRCvP2gtaUsTp6wY
	E6nND8qnRg5+Muef1/I3U/anNeE80lF7mf1YsA3/Wfti5lmHepLU2kdcwM+xSErCOHfjWUA7xpG
	XloRB61LecKc/N2H6idn6nlUqHxrWf+Lup4DieCN5OkT9K8lIbU8ZuuRADbbqVWoUiBj0vCAtlo
	B2IVhrAPn+mDdbvcohcONPlXb4BZxH5ECK3SUt0ywEwcdQP+s76XVaS/u59g10lc3FusFGXLlWQ
	IVvt0+w8JXONIg2rUPEK1cKBCvJ/UmCcOkr/t9K5/zKvbOJqckXUpnPfoYXsJZTCeWXljuFchK4
	7ZnZ7YZcFFTl8u9jrdz0Pvdo/vxOhR9CAkIOYa+Z+LccPIXl/NS3ocTm1ma8rLUaFhyDIOMGhOs
	8WNRnbKUxYUsKnyQeCjG7h9m4JKJ0fs57zgyEHDwessfrPpyP
X-Received: by 2002:a05:693c:8085:b0:382:c1cf:163b with SMTP id 5a478bee46e88-387521f7e84mr12164827eec.32.1796679166195;
        Mon, 07 Dec 2026 13:32:46 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:32:41 -0700
Subject: [PATCH 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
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
Message-Id: <20261207-nowait-tty-v1-3-ecbf614149f9@kernel.dk>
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
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.15.2

IOCB_NOWAIT is the per-call form of O_NONBLOCK, set by RWF_NOWAIT and
by io_uring. Make tty_io_nonblock() cover it, which takes care of n_tty
and n_hdlc.

Getting the ldisc reference waited out a line discipline change, even
for O_NONBLOCK. Fail with -EAGAIN there for O_NONBLOCK and IOCB_NOWAIT,
a blocking read or write still waits.

The write side only looked at O_NDELAY for the write lock, and n_tty
only at O_NONBLOCK for atomic_read_lock. Both use tty_io_nonblock() now.
That also means a blocking read or write that finds either lock
contended while a line discipline change is pending gets -EAGAIN, like
it already does once it's inside the ldisc.

n_tty flushes pending input work before deciding there's nothing to
read. That's a wait on the flip worker, skip it for IOCB_NOWAIT. The
reader gets a wakeup once the input has been pushed through. That
doesn't hold once the other end of a pty has closed, the read fails
with -EIO instead and the rest of the output would be lost. Flush in
that case too.

serport's read waits until the serio port is closed, return -EAGAIN
for IOCB_NOWAIT instead.

IOCB_NOWAIT can still sleep on short held locks like termios_rwsem, as
O_NONBLOCK does.

Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/input/serio/serport.c |  5 ++++-
 drivers/tty/n_tty.c           | 29 +++++++++++++++++++++++------
 drivers/tty/tty_io.c          | 43 ++++++++++++++++++++++++++++++++++---------
 include/linux/tty.h           |  4 +++-
 4 files changed, 64 insertions(+), 17 deletions(-)

diff --git a/drivers/input/serio/serport.c b/drivers/input/serio/serport.c
index 4a82dbc27444..afa126e28066 100644
--- a/drivers/input/serio/serport.c
+++ b/drivers/input/serio/serport.c
@@ -146,7 +146,7 @@ static void serport_ldisc_receive(struct tty_struct *tty, const u8 *cp,
 /*
  * serport_ldisc_read() just waits indefinitely if everything goes well.
  * However, when the serio driver closes the serio port, it finishes,
- * returning 0 characters.
+ * returning 0 characters. IOCB_NOWAIT can't wait for that.
  */
 
 static ssize_t serport_ldisc_read(struct tty_struct *tty, struct kiocb *iocb,
@@ -155,6 +155,9 @@ static ssize_t serport_ldisc_read(struct tty_struct *tty, struct kiocb *iocb,
 	struct serport *serport = tty->disc_data;
 	struct serio *serio;
 
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return -EAGAIN;
+
 	if (test_and_set_bit(SERPORT_BUSY, &serport->flags))
 		return -EBUSY;
 
diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index dadce16e16b5..9dcb95946d28 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2173,7 +2173,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 	/*
 	 *	Internal serialization of reads.
 	 */
-	if (iocb->ki_filp->f_flags & O_NONBLOCK) {
+	if (tty_io_nonblock(tty, iocb)) {
 		if (!mutex_trylock(&ldata->atomic_read_lock))
 			return -EAGAIN;
 	} else {
@@ -2238,12 +2238,29 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 		}
 
 		if (!input_available_p(tty, 0)) {
-			up_read(&tty->termios_rwsem);
-			tty_buffer_flush_work(tty->port);
-			down_read(&tty->termios_rwsem);
+			/*
+			 * Push any pending input through first. IOCB_NOWAIT
+			 * skips that and relies on the wakeup once the input
+			 * is there. Once the other end of a pty has closed
+			 * the read fails with -EIO instead, flush then too.
+			 */
+			bool skip_flush = (iocb->ki_flags & IOCB_NOWAIT) &&
+				!test_bit(TTY_OTHER_CLOSED, &tty->flags);
+
+			if (!skip_flush) {
+				up_read(&tty->termios_rwsem);
+				tty_buffer_flush_work(tty->port);
+				down_read(&tty->termios_rwsem);
+			}
 			if (!input_available_p(tty, 0)) {
-				int ret = n_tty_wait_for_input(tty, iocb, &wait,
-							       &timeout);
+				int ret;
+
+				/* the other end closed after the check above */
+				if (skip_flush &&
+				    test_bit(TTY_OTHER_CLOSED, &tty->flags))
+					continue;
+				ret = n_tty_wait_for_input(tty, iocb, &wait,
+							   &timeout);
 				if (ret <= 0) {
 					retval = ret;
 					break;
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 68786aad537e..76ecc1a44177 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -823,6 +823,33 @@ static void tty_update_time(struct tty_struct *tty, bool mtime)
 	}
 }
 
+/*
+ * Get the ldisc for a read or write. Waits for an ldisc change to finish,
+ * unless the I/O is O_NONBLOCK or IOCB_NOWAIT, then it fails with -EAGAIN.
+ * Returns NULL with @ret untouched if the tty is hung up.
+ *
+ * Not tty_io_nonblock(), a pending ldisc change is no reason to fail blocking
+ * I/O that doesn't hold the ldisc yet, and so isn't holding up the change.
+ */
+static struct tty_ldisc *tty_ldisc_ref_io(struct tty_struct *tty,
+					  struct kiocb *iocb, ssize_t *ret)
+{
+	struct tty_ldisc *ld;
+
+	if (!(iocb->ki_filp->f_flags & O_NONBLOCK) &&
+	    !(iocb->ki_flags & IOCB_NOWAIT))
+		return tty_ldisc_ref_wait(tty);
+
+	if (!ldsem_down_read_trylock(&tty->ldisc_sem)) {
+		*ret = -EAGAIN;
+		return NULL;
+	}
+	ld = tty->ldisc;
+	if (!ld)
+		ldsem_up_read(&tty->ldisc_sem);
+	return ld;
+}
+
 /**
  * tty_read - read method for tty device files
  * @iocb: kernel I/O control block
@@ -841,19 +868,16 @@ static ssize_t tty_read(struct kiocb *iocb, struct iov_iter *to)
 	struct inode *inode = file_inode(file);
 	struct tty_struct *tty = file_tty(file);
 	struct tty_ldisc *ld;
-	ssize_t ret;
+	ssize_t ret = 0;
 
 	if (tty_paranoia_check(tty, inode, "tty_read"))
 		return -EIO;
 	if (!tty || tty_io_error(tty))
 		return -EIO;
 
-	/* We want to wait for the line discipline to sort out in this
-	 * situation.
-	 */
-	ld = tty_ldisc_ref_wait(tty);
+	ld = tty_ldisc_ref_io(tty, iocb, &ret);
 	if (!ld)
-		return hung_up_tty_read(iocb, to);
+		return ret ? ret : hung_up_tty_read(iocb, to);
 	ret = -EIO;
 	if (ld->ops->read)
 		ret = ld->ops->read(tty, iocb, to);
@@ -892,7 +916,7 @@ static ssize_t iterate_tty_write(struct tty_ldisc *ld, struct tty_struct *tty,
 	size_t chunk, count = iov_iter_count(from);
 	ssize_t ret, written = 0;
 
-	ret = tty_write_lock(tty, iocb->ki_filp->f_flags & O_NDELAY);
+	ret = tty_write_lock(tty, tty_io_nonblock(tty, iocb));
 	if (ret < 0)
 		return ret;
 
@@ -983,9 +1007,10 @@ static ssize_t file_tty_write(struct kiocb *iocb, struct iov_iter *from)
 	/* Short term debug to catch buggy drivers */
 	if (tty->ops->write_room == NULL)
 		tty_err(tty, "missing write_room method\n");
-	ld = tty_ldisc_ref_wait(tty);
+	ret = 0;
+	ld = tty_ldisc_ref_io(tty, iocb, &ret);
 	if (!ld)
-		return hung_up_tty_write(iocb, from);
+		return ret ? ret : hung_up_tty_write(iocb, from);
 	if (!ld->ops->write)
 		ret = -EIO;
 	else
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 3f95238aa0c4..11cabee2650f 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -299,7 +299,8 @@ struct tty_file_private {
  *
  * @TTY_LDISC_CHANGING:
  *	Line discipline for this TTY is being changed. I/O should not block
- *	when this is set. Use tty_io_nonblock() to check.
+ *	when this is set. Use tty_io_nonblock() to check, it also covers
+ *	O_NONBLOCK and IOCB_NOWAIT.
  *
  * @TTY_LDISC_HALTED:
  *	Line discipline for this TTY was stopped. No work should be queued to
@@ -323,6 +324,7 @@ enum tty_struct_flags {
 static inline bool tty_io_nonblock(struct tty_struct *tty, struct kiocb *iocb)
 {
 	return iocb->ki_filp->f_flags & O_NONBLOCK ||
+		iocb->ki_flags & IOCB_NOWAIT ||
 		test_bit(TTY_LDISC_CHANGING, &tty->flags);
 }
 

-- 
2.55.0

