Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055141;
	b=RirHIOwn5ANS6SIBdUe81dH6ye9SHBGwrzvDkcDrWQkOly5V1NNSKLt6nSnwpKBFBqjR
	 IQ19khJZa3ocxZgM2GYvID8PbFaDewUfJq8vl4dvdtKMy1F6rbqCEEvgXQXo5bL82/V8c
	 UJHvd+ETw6WJHQelkup3yX92doNNmvoWPMaBVG7ZXHe9mvapGY8JShR0dDxqDGg6wqVlt
	 SK6kmsUHdraDDx8Rk9VkhUarYyf6fVea5rNbcsyaBoNuP2XdPZ9euA0LLX9E6Y4sjnaTr
	 ndzwQnaULSNFPevLOltWq/qsSOZJAIVy3fl6DFSZqAjr3ZokRLQ58vqVGc27laB3UmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055141;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fZQ66PC0AOx7Tq9cDl5qsd/Duekz2r7TnxVxFw4o/zI=;
	b=Ul9+nt1Iv77y7ErEOOi1d4kZQizlwvftF4a1IQBhQHQGmHDXDTL2J+NWw7GCA0KJwG9m
	 MnxtSpcLcIZ4UhhwXlK2Rt2wCPXjKGQ9Sufn2Cx33kFUTATe7b8Pp8JIVjpdktNyhgQEs
	 9Sw30J8ClrELWWGmO3kxJdx2fQYpvu9J0h8EYlT56/SD31ZdTGUz+6mbKTVRT39hYYB7p
	 H0c4f2r5EV0varR2rsdIWEGs6tNUpkqJO1J21VwkYHl1vTrW4jxiQRsBOwatWOxnP9f05
	 ucD5H75G/pYsOGb43FaJF3Kl3DS2b7dhcLr1WveoVPQdZmbeYydh4qfHuoV4EVql7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71317606A320;
	Mon, 30 Nov 2026 16:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71317606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=fZQ66PC0AO
	x7Tq9cDl5qsd/Duekz2r7TnxVxFw4o/zI=; b=ncGVL1qrxoXfN+GLuxFoFXY4Kb
	eP4w8xgJQUKqK/giDFc1cbqHhyGMYdiUWN6Q4sSmp/S3NzxooLGfKtc6IH7sGBHF
	5mHqCl7PoUTQlGehGNp7IPkBB1LXW36Dz9tkpLhHD26sQ8wAf6s/tE+/9HqOuLfx
	gfp/sQJauMctmdflQ=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.11])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkCmygBUoA1r1JpqAg--.53298S2;
	Tue, 01 Dec 2026 00:12:05 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Peter Hurley <peter@hurleysoftware.com>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] tty: do not drop hangups during reopen
Date: Tue,  1 Dec 2026 00:12:04 +0800
Message-Id: <20261130161204.5003-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BrQMCkCmygBUoA1r1JpqAg--.53298S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KFy5ArW3ZFWfWw1DtrWUurg_yoW8KF4xpa
	y3GryjyFZ8Gr42kFsrAw4fuay5ua93ta43Cr1vk3srZFn8Aas29ryFqr9Igr1YkrWxAr15
	Jr15AFWUuFy3Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU92b7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
	BIdaVFxhVjvjDU0xZFpf9x07j373kUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUND2sNk8wJQQAAs0

TTY_HUPPED is only cleared after ->open() has returned.  A tty that is
reopened while still being referenced by another process therefore
remains marked as hung up for the duration of the new open, including
while a blocking open sleeps in tty_port_block_til_ready().

__tty_hangup() ignores hangup requests while TTY_HUPPED is set, so a
hangup (e.g. from USB disconnect) that races with such an open is
dropped: the line discipline and the new file reference are not hung up,
and the port remains initialised while the driver tears down its port
data.  The blocked open then calls into the driver with the port data
already gone.

Clear TTY_HUPPED when reopening the tty, while holding the tty lock, so
that a hangup racing with the open is not ignored and the line
discipline and file references are hung up in one go.

This was found while analysing a NULL-pointer dereference in
pl2303_dtr_rts() on USB disconnect.  Only compile-tested on x86_64.

Fixes: d4855e1fc03c ("tty: Reset hupped state on open")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v2:
- Clear TTY_HUPPED in tty_reopen() instead of forcing a port hangup from
  tty_port_tty_vhangup().  The latter left the reopening file reference
  and line discipline un-hung-up and could desynchronise port->count for
  console ports.
Link: https://lore.kernel.org/r/20261130141413.10581-1-25031212351@stu.xidian.edu.cn

 drivers/tty/tty_io.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 150052f6d9db..c5bd7f965532 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -1327,8 +1327,16 @@ static int tty_reopen(struct tty_struct *tty)
 		tty_ldisc_unlock(tty);
 	}
 
-	if (retval == 0)
+	if (retval == 0) {
 		tty->count++;
+		/*
+		 * The tty is being reopened and TTY_HUPPED is only cleared
+		 * after the driver's open() has returned.  Clear it here so
+		 * that a hangup racing with a (blocking) open is not dropped
+		 * by __tty_hangup().
+		 */
+		clear_bit(TTY_HUPPED, &tty->flags);
+	}
 
 	return retval;
 }
-- 
2.34.1

