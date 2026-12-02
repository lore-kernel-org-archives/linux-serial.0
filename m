Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235147;
	b=F9dgr/it3CKTw0aCnYnayEx7EAR9CXB3fR3rPZkG1vHl2FRacCoGfqtYhjaLiwwyhDBT
	 vQmv4IuUPumbrmiomPnQnoWUM4U9/TRE0F+m8ngKeu8tPQPXF73M9vb7qrNchDIhcvGJj
	 IgvdwXN476Ta3BBkWE5raiOmEARhhw2sQKX1+YPY6B9qXeRM6GzVySdrU6+RsMU8vrKTS
	 NNIi+J3luzV/MYh+59Do5f67tW0Falx4sU/G9W8IgRwLpRTfANyROiYI684PomdEPiPFP
	 opBxQcVObW7PW6jY/Hrwkt+U7nRO263MqI/8IV11Qwmsc9Bq2o6iP4fGl+RxNOlwMdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eopaXQF8fVyzrdOdctAogkPd1I11vXS6LivJiREjjWM=;
	b=qOPqHZQmRVfRbomS2NUyNCaVF4rMah4Hrol8QjQKxICHtzOlKDTZJZ/3IPg/B9X+Yrge
	 /rZEKhQsap9Hno64FuJjCKciTIYGjCxF1duxmRPMRTujzNwv9F/XU0ePwBFosbuaeHaMA
	 9RHpYt+swRTqs8+EahMV53rS+l8BY4CJZ1Y/8fpy9AQqfw/ue0L+GmsbEI+c8OepKBMeH
	 51VlILYVTle62U47BUJ92KRIATAejM/KSqEAAlEwhmvFVcuFEmrwiLm0A4jFdPGRm3XgI
	 q+j5DTc8n9H4YGTtZYSUs1fcpYu7XLeK9xDyE3IXYBvUcHcuURM2ZIbsZ4I112UPRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7kh55oo;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E034606A32C
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 18:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E034606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7kh55oo
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so2465292c88.0
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 10:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235146; x=1796839946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eopaXQF8fVyzrdOdctAogkPd1I11vXS6LivJiREjjWM=;
        b=N7kh55ooSQ8a704yfSGEZX1oXziTO675LKTFl5NSM0FwwDwCuE2u1lt6/WDf3aBE68
         1mXo1H9/dWEwd0fE5sGwrBPRzc1K9dWM4+mCAHbAZOjO9ZYYhKk9cNK3MVxphuFCYpSm
         2vAGP7ZYLK776EnZp6upARZgpwsbyueqdiRxKdBrA7wsXCyE5gSgb88hml/IzHz+YqG4
         yNnTQdczZNv8ZgM8jlgEUqSClcmP++VqQwVJbneSYeLR5DZSD+qB0GKMvYieJe3OQ1ac
         IfXAemDeEyuWeMGert7izJjVkz7HvvQhsbOIcRanHX8WUR8krjOOWvZNxpN8wSZq2vIR
         GcBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235146; x=1796839946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eopaXQF8fVyzrdOdctAogkPd1I11vXS6LivJiREjjWM=;
        b=RJI45w+EuXsBK2o3n9CaZlGZ8YNKU3b0aY78u7/gHqA3SwC4T8z2Ouw2QYkotjhvNX
         4y8aDkAf31yjdK3A9phhdNuULbyM7p0OzB0zyut56wwjAS00rnv4i1JGTIb8HY8x8Btw
         plTO2JmSczets9I/qzjjGr1eg2A5amBgbLxwegnBQZ4uLji0PjEOS4EE4eTY+JRTHp69
         Ns4TxXxEuabrLe/4jXfgjP0DtpoPn40cjVDrwuTpaXuguzA+0v9V3ip/uaJ5R+DmV3A4
         x+VAGDGaOELzI3styGXTUwlsLfRXtmq4dm8s7GVnzM4fYYsHqTsNVsZ5NsI1DRvygJVD
         7Kdg==
X-Forwarded-Encrypted: i=1; AL+hErG6/VxsrSBedKeyyhqs91BEmqe9UxdiUhKNZRDGhQyOsoW9rZtw1Oi7vZqLFzX8Q84F+rtdxPOvH36y0t0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LYBz03PabSr8Q5+QPY7hEf7o2fSO0Ri4awnccsi6Lh+fGVZ8y
	9/L2bdTx4z7J/AAt8xkKrL5LltlBTasdiPKNoT2BAYMq7iLpQyurJXv1ITuEa4cXIVQ=
X-Gm-Gg: AZFdTZfom6XpaPoHC+Q0gKz0339AQ4wjmRsvFCe6wqhSL8URIPMXIrq53rrY4OLlgrw
	e/B/epXlyIUapQNYi9D0cVW0V1kQjddtbIWFetxv94WPLbKWaxedzp3T1LdUweWpbCR7RWOHHp9
	75dSLwqKnauwvcqnq9gqMJQjBeC/TD8pAW8imQ7G8gxwi5pxphqDBtu3utM2F19UY1kDpIAPnJd
	z5csEfBADA2aeJFvr1jOE42KtcxXpU+0F6CytQXdry7Fp7cZc1YeQdeTwbELxYSza+lBaDke+C1
	zQP+HapXTgYzBl6LfMznNBP35WpWgSJwy6TgKnGJpnDPpb+FUaT7Cuzx+EpJ8s/vRfnil3pZdSB
	fgR959jLuq8/xLhXnBtlLzY6qGJh533tTLcO2j0YpWrZPx6Y2GnvZh8HK/6UjD/IoAMLM67hmSG
	9NcLAy26h1xOglhvHwDyborb6S5fhy5yNdBjMLmF8ZuQNgwsmOSj3SCfsJioSOqnf1XyxHn3kbw
	g09QseWS75KgbuJ3H/mjI9EiwqUAvDKOj5E668WlYQzCjun4KmJbcue1jXv4+P1MmZXQf3bfdsu
	tvIZohuFBINnrBEZuo8ciae9PEqR/VFauEeAgU1k75dpAzFvq7I1BkPd
X-Received: by 2002:a05:7300:ce0f:b0:386:b827:de97 with SMTP id 5a478bee46e88-386b827e2ffmr32164785eec.34.1796235146086;
        Wed, 02 Dec 2026 10:12:26 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm207336873eec.3.2026.12.02.10.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:25 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com,
	syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] vt: drop console_lock before calling __do_SAK() in vc_SAK()
Date: Wed,  2 Dec 2026 18:12:17 +0000
Message-ID: <20261202181217.4160067-1-zhangjiayi1014@gmail.com>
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
undone. The reference keeps the tty alive and delays con_cleanup(), so
vt_disallocate() cannot free the console meanwhile. It also resolves
the old FIXME: vc_SAK() used vc->port.tty without holding a reference.

Fixes: 42fd552e8647 ("fix serial buffer memory leak")
Reported-by: syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=52cf91760dcb1dac6376
Reported-by: syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d84934b4184d7f9a1aed
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested in QEMU with the syzbot C reproducers of both reports and their
kernel configs. Both trigger rarely here, so the numbers are small:

- tty_buffer_flush report: without the patch 1 of 4 instances
  reported the deadlock; with the patch none of 11 did.
- n_tty_flush_buffer report, with one tcsetattr() on /dev/ttyS0 added
  to the reproducer (a getty on the serial console does this on the
  syzbot machines; it records the serial half of that cycle): without
  the patch 1 of 5; with the patch none of 9.

An earlier patch for the second report moved the ldisc flush in
tty_buffer_flush() out of buf->lock:
https://lore.kernel.org/all/20260804140251.8197-1-omermetekaya0@gmail.com/
This patch removes the console_lock -> buf->lock dependency in
vc_SAK() instead.

AI tools assisted with the analysis, the code and the changelog.

 drivers/tty/vt/vt_ioctl.c |   20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/vt/vt_ioctl.c b/drivers/tty/vt/vt_ioctl.c
index ecefe4a..62a52df 100644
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
+		tty_kref_put(tty);
+		console_lock();
+		vc = vc_con->d;
+	}
+	if (vc)
+		reset_vc(vc);
+	console_unlock();
 }
 
 #ifdef CONFIG_COMPAT
-- 
2.53.0

