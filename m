Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234945;
	b=tcAOl6KQSwdcpwnrboGdXPBj0AEKekYlFChkklswAHPURI7gq7TunvrJplUD+T9pt/UT
	 993f2onLBSMLF3Sw1dShY921v/0je+gzZ/JvJUDu3XeexU/0ig4c7QBeyUIkEVsG7pv+x
	 QUR8h81aH9TFaO+3+E6YcmjWumHucztZF9omL5p6sWMG26SKvx0+d6cMDl6aQJ6xWhViZ
	 OQa5Awy/5TyDAr7dApw/y3bZMBcBt+Qy+GuWg19VOokBB+B1rLPPPBd3CFfjRnrDoTSDb
	 zJifUWdvgEYxxoVJ2zakVi4Gx5OD33ExxEOUmhWJPkIFsUcXB6ttHgKlBTU+d+XDOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8JEbNjWk/mZq++fnVT7X6mdJBxI+cVQ3QCkVkpLq3aY=;
	b=iHcMuiFQ0I3dBHhe1rfxGEWjkgJSCv5gQww/Kpc+BvPUGY6e/YNP++5d5VI/aFCNygS2
	 vlnipBbAah/7QZPxSCt/P9pALEShTHlQeeXxrLT8PwN2S4QC6WPmW4Sb3ZCZL7ElQPO3E
	 +xkMtg7MRGlLp0icau0qNRXH9z/nocnd81i7jhCJomyBU4fm/P/a+f7UzsXCBRO4iXcMF
	 5mQBPtcctL7a/TmxGjuXqii0oe4NKA58HN8QNW4lwEP9dMRvqDLXTU5IgyEJHJMn8RabJ
	 C6dr+26XzGc33xEl2b7lzqGWBA4Jqg8m6RbmVqOJ28XlxxdyYR+Y9pHprN3wA7hsjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6N++gl6;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A56606A681
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 18:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A56606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6N++gl6
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so212255eec.0
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 10:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234943; x=1796839743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8JEbNjWk/mZq++fnVT7X6mdJBxI+cVQ3QCkVkpLq3aY=;
        b=G6N++gl6pxhtNg5ZDsud9B51aUNDFuPUP52FkbHIcUxwmH1dkbSnFDjW+TtFaZB0W4
         /WwyCKNaGPgtNIp2XWZb6VQnMzOt0h/0/UxBaFuXwdVX7WFTM8MjbFV9PWYP22sahXms
         1bJR6vCB/aDco26RfIgJhLesl3IniWSONYaN34/vcUC/ij1CD6Ymm4aQwP2QwElbIZsf
         Zq9BvhIrE/89mqBhmxltPZOJWa/NkAWYK1Snhgj7moEYIHQoBXoAOI7H8i1Cb+ksWiPb
         czW0BldvjbMdBBP9rkm84ff4QaVnQggtdc1Iv5lnsEkIg4te5XPceBptKEgHqg+LUKiI
         lReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234943; x=1796839743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JEbNjWk/mZq++fnVT7X6mdJBxI+cVQ3QCkVkpLq3aY=;
        b=mo7rf83Nj7bdc71uJXMSnyf/k8OUkvcc3QIxcYSN+fEA5U4l9dZNBCU/GvRJb2iU65
         tTXni7wsjawNgZCLzSN+a4bzrOEGnnxxhr301yCYBrn7Wp63QPi3bNJWZ+SgTpSNt1V/
         r1zTXbVSv8lEVZDG4GFUXx/depccvaADSPxXXav8I8FN39HSHvZLtCli/3BhJHSm0AEa
         eIWbO/ZttATtoG1IXHYkPVu+r6goV74H5TeXc+1UlHJHqFrNFmK2wl0Z1eOCOH1IeRtr
         prKfZ4mHXY7wlZEFCcoAbBqEuE5kv8B0iVoqUYin7nPsaYlJcOC43uHeR3mIw+S/UXns
         cpVQ==
X-Forwarded-Encrypted: i=1; AL+hErGXf2IemvE+2hEb9YeB17b0E/WB+EwWxo9vYpWDiN6Z/k108cv4S+epdfBsP9ZjhJ9GbZqb8YAQg2nHRUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gz5a57HeeFWQDqXOsYxD/VzD/+h2AONY1XhIHs52UdfqQ6zt/
	duczsBlC+rQWcoHfKOZbjg5JT2aJer6JfrbgjoFKzoGjC4IJJws1tZdH
X-Gm-Gg: AZFdTZdWU8UW7Nf9xg6lQEIzkDiB4Zcg1K7rshJJJ5a3ErYjBjLvtr5lcwjDBev1w9Q
	HbgN8C+bKGMcSwXwkCl+tZ9z04/nS63mfpe7SYfiCbLn2LyyY/YFm+eWUYlyNGhN9Gf7j/9ikwy
	1vROjDGrp5B8GPgo0D5I3WpHljPn4CpE+NcTLzQ3UCGFPVJqfKNXWnagIfZxJQDr819hCSs9xRH
	JaZKX4zBYl/1OvtqcvNEF4nT7YlJtyfFVoE5DOIxatjY+S2xmv9bzFG4IOZISzgPxNrND5/JqU8
	fFxpsuWFLOpII+zsx6jDWPhPGWCtmQz+KfROtcM3ntq2N9G/gJx2Umynnm4pR6C4G/GFK6NylTl
	p/3kCFOw77bX/3i9C6LiOhL0SXpMLRKWozXY2A3SbSPKHeq4Rto5fcQDlKTswXzCl7yZmkDxkbU
	xotEgl3E0WRXTPGGV5xfbVeaP51s+AbE1N4KIQGlXLnj+G38ImHcG310WyXZ+gS9X9pSJPbJfuL
	Y+V2p5DrgvBEY/pWwk76s2qCJf5tM/1Qh8885z0FfBF2oR5+lf+yopB1jP4BtGhXmckilesxkas
	Sd2bWyRo9Wn2a4CIC9HMgKSL59GhTk89cwKvyCFdaRb3dqzaFDawtZth
X-Received: by 2002:a05:7300:a506:b0:386:c960:278 with SMTP id 5a478bee46e88-386c9600557mr33809103eec.17.1796234943080;
        Wed, 02 Dec 2026 10:09:03 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm7972804eec.24.2026.12.02.10.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:09:02 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+0479f67e520e4910d370@syzkaller.appspotmail.com,
	syzbot+2430ce6b487fe0119d03@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] tty: n_tty: hold termios_rwsem in n_tty_lookahead_flow_ctrl()
Date: Wed,  2 Dec 2026 18:08:54 +0000
Message-ID: <20261202180854.4154340-1-zhangjiayi1014@gmail.com>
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

syzbot reports a data race between the XON/XOFF lookahead and TCSETS:

  BUG: KCSAN: data-race in n_tty_lookahead_flow_ctrl / tty_set_termios

  write to 0xffff88811a4798e0 of 44 bytes by task 9666 on cpu 1:
   tty_set_termios+0xc0/0x900 drivers/tty/tty_ioctl.c:335
   set_termios+0x36e/0x4b0 drivers/tty/tty_ioctl.c:516
   ...
  read to 0xffff88811a4798fa of 1 bytes by task 9026 on cpu 0:
   n_tty_is_char_flow_ctrl drivers/tty/n_tty.c:1196 [inline]
   n_tty_receive_char_flow_ctrl drivers/tty/n_tty.c:1217 [inline]
   n_tty_lookahead_flow_ctrl+0x1b0/0x2d0 drivers/tty/n_tty.c:1492
   tty_port_default_lookahead_buf+0x91/0xc0 drivers/tty/tty_port.c:59
   lookahead_bufs drivers/tty/tty_buffer.c:435 [inline]
   flush_to_ldisc+0x28b/0x350 drivers/tty/tty_buffer.c:505

and a second one between the lookahead and a hangup:

  BUG: KCSAN: data-race in n_tty_flush_buffer / n_tty_lookahead_flow_ctrl

  read-write to 0xffffc90002eed270 of 8 bytes by task 368 on cpu 1:
   n_tty_lookahead_flow_ctrl+0x52/0x2d0 drivers/tty/n_tty.c:1483
   tty_port_default_lookahead_buf+0x91/0xc0 drivers/tty/tty_port.c:59
   ...
  write to 0xffffc90002eed270 of 8 bytes by task 19255 on cpu 0:
   reset_buffer_flags drivers/tty/n_tty.c:322 [inline]
   n_tty_flush_buffer+0xa8/0x180 drivers/tty/n_tty.c:350
   tty_ldisc_hangup+0x77/0x480 drivers/tty/tty_ldisc.c:699
   ...

n_tty protects the termios and its buffer state with tty->termios_rwsem.
tty_set_termios() replaces tty->termios and n_tty_flush_buffer() resets
ldata->lookahead_count with the semaphore held for writing, and
n_tty_receive_buf_common() holds it for reading while it processes
received characters. n_tty_lookahead_flow_ctrl() reads the termios
(I_IXON(), START_CHAR(), STOP_CHAR()) and updates lookahead_count
without the semaphore. So the lookahead can see a TCSETS half done and
start or stop the tty on a character that is no longer a flow control
character. Its update of lookahead_count can also undo the reset done
by a concurrent n_tty_flush_buffer(). For tcflush(TCIFLUSH), tty_ioctl()
first empties the flip buffer, and the ldisc flush then resets the
count, so a lost reset keeps counting characters that were discarded.
The receive path then treats that many new characters as already
handled by the lookahead and skips their flow control action.

Take termios_rwsem for reading in n_tty_lookahead_flow_ctrl(), as
n_tty_receive_buf_common() does. Both are called from flush_to_ldisc()
with port->buf.lock held, so this adds no new lock order.

Fixes: 6bb6fa6908eb ("tty: Implement lookahead to process XON/XOFF timely")
Reported-by: syzbot+0479f67e520e4910d370@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0479f67e520e4910d370
Reported-by: syzbot+2430ce6b487fe0119d03@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2430ce6b487fe0119d03
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Both syzbot reports are still in moderation and were not sent to the
list; the Closes: links show them.

Tested in QEMU on 946d9ed1aa02 with the syzbot C reproducer and the
kernel config of the first report. The second report has no reproducer
and was not tested. The reproducer runs for 5 seconds and does not
turn KCSAN on (the config does not set CONFIG_KCSAN_EARLY_ENABLE), so
for the test it ran for 9 minutes, wrote "on" to
/sys/kernel/debug/kcsan, and filtered four unrelated races
(move_linked_works, queue_work_on, process_one_work, ksys_read).
Without the patch 5 of 5 instances reported this race within seconds;
with the patch none of 5 did. Three of the patched instances later
reported a race between copy_from_read_buf() and
n_tty_receive_buf_common(), which this patch does not touch.

AI tools assisted with the analysis, the code and the changelog.

 drivers/tty/n_tty.c |    2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index e6a0f5b..725d6ed 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -1480,6 +1480,8 @@ static void n_tty_lookahead_flow_ctrl(struct tty_struct *tty, const u8 *cp,
 	struct n_tty_data *ldata = tty->disc_data;
 	u8 flag = TTY_NORMAL;
 
+	guard(rwsem_read)(&tty->termios_rwsem);
+
 	ldata->lookahead_count += count;
 
 	if (!I_IXON(tty))
-- 
2.53.0

