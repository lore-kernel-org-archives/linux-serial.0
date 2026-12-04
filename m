Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363688;
	b=n78R0Tuc82G13lzUV4UuSs5ejGNmx0xkf3WsCuQrqkRaT+kEWlkETW1CZih3WdB+q6Cj
	 TyphNN+dj21gG/0yM3ln2PNfokj51Q4Jc9sUmyr99LLLb46uBgv1nycWdfgvV04w/i754
	 FJC0HebbPoAW0vXj8HVpwMiRZI/9EuWDqBCHqZV3dWGKrZ17/5w90SV0VuDCowpSA2PDl
	 0gallpsXYYL42cVbzjo0aF0SvnZzNC6DSRVB9VJ5DyLDC0el4cYWY6BjVCT6EHbuCZ5A/
	 DoFTi5gdW8hkBzgrVq1pWNqhB5KGL0w9H4Vf26GFBiQKI75PGJdTCjRnmzBmMzOCtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CyVZAvVqj0OzGOf+mKkdFVsh9cmdWX4oed0IacasJWs=;
	b=OfJr+qokvaEHXS6O3sPf/vxalAdEOi8ITAI/yhuLHuG/37ciaOkwBZp4B5GEgfzX+zE/
	 Bih8U8mdbwR1QEWSByZaACz/IAZkpGWSg4zKHlfP/qWwZ/rlNbO7kgfvM3roSeYladIEe
	 T7dTjd/8ig/pOWj/0J88AMAwq38yla1O/Ami/+NL6JTAqBXySqK2YpHILHDtzSylSH8vQ
	 vtnQt4dQ8F1Tdv7rVMg7oB+xL//NpWW3LDvsXy1Vrla4u+Qn1FWFSfv5yRaNHzFeUZePZ
	 cZ8bkUxIczeBgOHNJ2pSN2dz5gd2QU4rP0+kGcB937npwfzncXDQ025ZEMx+670YK0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0fSFblI;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7342606A322
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 05:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7342606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0fSFblI
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so84807eec.0
        for <linux-serial@vger.kernel.org>; Thu, 03 Dec 2026 21:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363687; x=1796968487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CyVZAvVqj0OzGOf+mKkdFVsh9cmdWX4oed0IacasJWs=;
        b=z0fSFblIT/FhxAX7iQvtsdwOlVkZwAboXvpalRK3czTZ9YsvIQm6Tq3w8EQD313GKC
         AqvunWO5ucRZVxYCnEqseq+fZgMsciSVpcv0PWOsy0a/SHQN0WpuS4ExmcRcGNime6bH
         xdaKqxk5XZ/KW1gUIzbTVVElWjhOmLY9YPGnsyBiNypTUzv4Ph9IZSffux9reIw+zgSH
         fs/y4oN0xiNhI/Y+ccW/YW8fL6mk2K4PQget8meIRf26qed69WccdlwtOfsr/xr3ayhp
         +vz3pWgr57W52hYXkyX/pHTA8rMtInErRWZpsdu657LnNwmLfIeKnsp0eZJ61twAMTzU
         smQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363687; x=1796968487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyVZAvVqj0OzGOf+mKkdFVsh9cmdWX4oed0IacasJWs=;
        b=gFiDXbKAThHoroO45w/Q8yRGOqGd74iYtbgoaBCgxEShcyQoR4iprotpLM3x3liHXX
         KVhtcAvpik/NVBwOkbKgLJePp2x74IOrlx8ZDEEYUHkoU6/4fcQQlIGL9k1WgyHDrS2/
         eHOi6+f/AA1E4oWkrWwpFTbjo0R4LcZLgxP6iHBHCF9S5JUB62nfKa1C7B2uPv4uDvW6
         xqNBw8/hIy8KkWTHh3EFPcypj7ciSjYfkLwbuy23kQoYCzGef2UXARYyy0Q3jr8ZCe+D
         EeVueE+q7HIwoKMXScADLKS8ssKxL1n7i1Eagx4uD18vvn9I0gXH7pHDPAMua5Hrwemz
         O09A==
X-Forwarded-Encrypted: i=1; AL+hErHtF3AAR5Lw6EqtaqfIStCLKB8hY0B6P9KtOOKtQt8j7C9WvMgVWO5A0nk1MDbTxqvy5J9OhTQ0EF4xRDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AdA6XI6NHgmsJaw8nYxYtfB0ciPD0nUfOBZZhyDxTCzPHjBdS
	NYvd+WJ3cYYTeUTOAbHBVXLuaXPsImmADFCZHlK4AJDesl8YD8++IAR9
X-Gm-Gg: AZFdTZeS3F8x9WGC7MUBv5JqIapKwoyiZphguFpE9E0L3NguemlcZuqet7gyv3kVJYd
	uNCO6bhfozcKzpCi9bgH0mUzUkNH6dXpDR571B0rSO76txpsGcCStw2fxUHkoRqkrufH15fSUfa
	aazx8D63Mw4vB98QDxcyaR1+R0eokriJTVNxdy6JUaQXLlCt32Xl7JuPByV+vm6k7lggJLHhjFO
	RlneQ2iJl2XtisZblzboBj+HGzFKj29PgfVyVNgPu8TZSbzQW1KcqJiiiHWcK8JeDViJi/7WFA8
	2dOMTafa5w/hkGS6FYQjFtBXEdBU+i6kwj9dYq3LFpk3cVOAExiol8PDMyhCz0/sY9fsDe5mkDH
	tyUoDhr4Dqq1bf1ByoJIq5pdt4D/zVnuCgr7ty1PZnIVL+8UWCgjYUD6XznD5khO3KVi2nC6VAr
	kRGIrJ6/+urMPlvjJpsPriJB/9VWqwx7D1DB9WgSxlu5t08cWZTvGMFRubGTr3y6g1dTSjgd9yX
	wUcNO+2nkuutvNwdYobT7alp331CFqyAOukdZoM8DPciawC8TlvmuvkMl6B96SBQ7xnBXpcIoXG
	D6Cr+KBb9+1Qcf97yStbeqyW248b2z54K74HYG1WGl0+2mB4oKjDxatZ
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr954801eec.1.1796363686862;
        Thu, 03 Dec 2026 21:54:46 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm4961960eec.11.2026.12.03.21.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:54:46 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com,
	syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH v2] vt: drop console_lock before calling __do_SAK() in vc_SAK()
Date: Fri,  4 Dec 2026 05:54:37 +0000
Message-ID: <20261204055437.1902380-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

vc_SAK() calls __do_SAK() on the console's tty with console_lock held.
__do_SAK() flushes the tty, and tty_buffer_flush() takes the buffer
lock of the tty. flush_to_ldisc() holds that buffer lock while it
passes input to the line discipline, and n_tty calls con_flush_chars(),
which takes console_lock, after each batch of input:

  vc_SAK()                          flush_to_ldisc()
    console_lock()                    mutex_lock(&buf->lock)
    __do_SAK()                        n_tty_receive_buf_common()
      tty_ldisc_flush()                 con_flush_chars()
        tty_buffer_flush()                console_lock()
          mutex_lock(&buf->lock)

So a SAK on a virtual console that is receiving input can deadlock.
syzbot reports this dependency (console_lock -> &buf->lock) as part of
two cycles, one through termios_rwsem and n_tty's receive path, and one
through the serial port mutex.

Take a reference to the tty with tty_port_tty_get() while holding
console_lock, drop console_lock for __do_SAK(), and take it again for
reset_vc(). Commit 8b6312f4dcc1 ("[PATCH] vt: refactor console SAK
processing") held the lock across __do_SAK() so that nothing else
changes the console during SAK. __do_SAK() does not need it: it
flushes the tty and kills its users, and do_SAK_work() calls it
without the console lock for every other tty. The modes that SAK
resets are reset by reset_vc(), which still runs under the lock after
the processes have been signalled, so a change made in between is
undone. The reference is dropped only after the final console_unlock().
Until then it keeps the tty alive and delays con_cleanup(), which drops
the console port's reference, so vt_in_use() stays true and
vt_disallocate() cannot free and reallocate the console before
reset_vc() runs. It also resolves the old FIXME: vc_SAK() used
vc->port.tty without holding a reference.

Fixes: 42fd552e8647 ("fix serial buffer memory leak")
Reported-by: syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=52cf91760dcb1dac6376
Reported-by: syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d84934b4184d7f9a1aed
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
v2:
- drop the tty reference after the final console_unlock() instead of
  before console_lock() is taken again. In v1 the put could release
  the last reference while the lock was dropped; con_cleanup() then
  dropped the port reference, and the console could be deallocated
  and allocated again (INIT_WORK() on SAK_work) before reset_vc()
  (Sashiko review)
v1: https://lore.kernel.org/all/20261202181217.4160067-1-zhangjiayi1014@gmail.com/

Tested in QEMU with the syzbot C reproducers of both reports and their
kernel configs. Both trigger rarely here, so the numbers are small:

- tty_buffer_flush report: without the patch 1 of 4 instances
  reported the deadlock; with v1 none of 11, with v2 none of 11.
- n_tty_flush_buffer report, with one tcsetattr() on /dev/ttyS0 added
  to the reproducer (a getty on the serial console does this on the
  syzbot machines; it records the serial half of that cycle): without
  the patch 1 of 5; with v1 none of 9, with v2 none of 10.

No other crash in the runs with v2.

An earlier patch for the second report moved the ldisc flush in
tty_buffer_flush() out of buf->lock:
https://lore.kernel.org/all/20260804140251.8197-1-omermetekaya0@gmail.com/
This patch removes the console_lock -> buf->lock dependency in
vc_SAK() instead.

AI tools assisted with the analysis, the code and the changelog.

 drivers/tty/vt/vt_ioctl.c |   20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/vt/vt_ioctl.c b/drivers/tty/vt/vt_ioctl.c
index ecefe4a..ab92b22 100644
--- a/drivers/tty/vt/vt_ioctl.c
+++ b/drivers/tty/vt/vt_ioctl.c
@@ -986,17 +986,25 @@ void vc_SAK(struct work_struct *work)
 	struct vc_data *vc;
 	struct tty_struct *tty;
 
-	guard(console_lock)();
+	console_lock();
 	vc = vc_con->d;
-	if (!vc)
+	if (!vc) {
+		console_unlock();
 		return;
+	}
 
-	/* FIXME: review tty ref counting */
-	tty = vc->port.tty;
+	tty = tty_port_tty_get(&vc->port);
 	/* SAK should also work in all raw modes and reset them properly. */
-	if (tty)
+	if (tty) {
+		console_unlock();
 		__do_SAK(tty);
-	reset_vc(vc);
+		console_lock();
+		vc = vc_con->d;
+	}
+	if (vc)
+		reset_vc(vc);
+	console_unlock();
+	tty_kref_put(tty);
 }
 
 #ifdef CONFIG_COMPAT
-- 
2.53.0

