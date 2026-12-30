Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798639431;
	b=yPGTtfa+omtP/9lSbiseD4LM4/z7Hqyk1vWw2I39lU/kHbrIrWXB2AHSaa0OKUpeTOfS
	 OeKLWMsL2CMlk4hGRb7dcWGd+EDJGyV0Qb5k8frEtR1096X7fgGYqNnYmKpRoRO9BgaF1
	 0pk09ve1wE49zQUQbc972yU4K4dXgRFaL8ZOn8WDRhNEUmaOq7xo9GZHx9slVVRzUO4SQ
	 vEAcldQuUExiTMC9pSmVozlRDySjsHcf9CAIQrJaFL8/ZoTQdwoxy/+7Mnnk+cCsL6XY3
	 AJ/vJNcbsf3FeYi5FyyB7AiyHhS8FX5ktNdEgehVEkGKnwUetEm1+WMv56fJ/SboJBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639431;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cuA5kSb0+SFNdfxXHUD3oGMEDtLTR7wHRfU2I9xxKGI=;
	b=D6NGHGdH/1g2JuuJfBihnV0/JMDHMjTJ0unxc6yW9ZnT2f3IwitKq+gjAoHyhN2d4lFF
	 /+OC1uCujBqtNau2qPKqPG7UzKnGh9RbMR6cG/UlXZjVX+LZ77D1C8o8YTVf7tre8z7o4
	 5W/B5bfJIB/ZjdDiVvmJHSc8zIuCRYojshvD6hRYNtumOySGy4u1Tf12wLxNfJDQH/ktd
	 Wu0LYg95DsdEiamFOEP1s8pYrd7aSUuMWB4aj07vuDMhr3up3tY/fJw7INZTa0x9VP9bS
	 JE80uAgyRieW8LVWSH1rEgOq9yZH/wy6L4yWM3Tkm62DhlsCMi72sgirvmDbijWGUFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkaBAZMf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C722F606A31F;
	Wed, 30 Dec 2026 14:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkaBAZMf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798639431;
	b=eEofnGOS6s5BEYw1zDu3TwZFxNxd+LFI2xdqnSFCtU8QugRLHRXowgJDV0vHwuJ6WFsU
	 8JlFZzrnhdMZuLQN53TBu89xAaMfNVM2/qUGqZzKFxA0NWQ4AOneS3ul9EykrsLPXcdBV
	 6CBt0WQboj0X+dglpUNAixVv972RTUPvEiZO1Rj7qZPyuVAFLfy59RlpQ5FFGOTS4p+ZK
	 EM6qU6o2hg9LXcuyUN5anS7AmFD8QEr77DsRaXDctGd1VOZOdH5XFMNTszwK1Qr2OavU6
	 rqP3+vVHPs7Ee7M/P+QZWx0RLkd2gO0rWF5LaJ2hs2pr9p1YHU3lo7egSz/7GY3Kqug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798639431;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cuA5kSb0+SFNdfxXHUD3oGMEDtLTR7wHRfU2I9xxKGI=;
	b=IleaMyF25cEq+VIFCeZ+EEGBQ9zEZI5LqFkyDUt+0BFOsq/XIGapWxJ56wTEndkUnvil
	 f7cFNX7FrRI3WeDd9CtFghwW9VTzj9TbsPVIQLrilDf+/vQYIN3DiLdpbDeKB8EO1h/tq
	 evFmXKt8li3dYXquLyy0hqjjbfplPH2GX2SkOLcVXWd9MZJrFFbwHMO6ym9MKR3Jzbkek
	 Q5qQdMgIAFeXaWH0mb2j///D/pn6Wz/LqmkU7EhpwQ6dx79AvhBvzCYcWYUJPTn0V+YbU
	 Bv4k+P1ZB+sOoVFfKUoOwafnrE0GSwOrTaSOBYwYTNTnmW5gcHYOkb0kp6N8jcIfyFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDCAA1F000DA;
	Wed, 30 Dec 2026 14:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639431;
	bh=cuA5kSb0+SFNdfxXHUD3oGMEDtLTR7wHRfU2I9xxKGI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KkaBAZMfS8wlu99LuYBpBiJaGO5+hA2rAcj1t4Zdt8i5I5PPRopT3Btt16/Xetl8V
	 IlKD2ZrRfqmU6fmOPDBPkzs+PI7nn3ah/mJY19838CVTRv13WoTFWUCanSkcchp8kl
	 XbPrH4IMGTJIoXXCh3LJlgawBOcdrOtwFYp8FnuuiCXnx7lALr06V7tNcab8iKeHom
	 XrH0WGdCcB2o0e3aXryuFjsjqd7ITuwVSDOVWFFMN1wmHU3DDdbpzzVTcpIGzjhXU7
	 ltIZ8bmFj/mLjFdCLxQ5aVaYNKwmPgoeD2HEZqcWltf/3hynf8+9/QDOD3ybKC+HxI
	 KL2+Gq4NByEMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DF1258B57;
	Wed, 30 Dec 2026 14:03:50 +0000 (UTC)
From: zengwenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Wed, 30 Dec 2026 22:03:48 +0800
Subject: [PATCH] tty: pty: Send flow control characters while output is
 stopped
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
Message-Id: <20261230-pty-xchar-v1-1-4204734223e0@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAEMPNWsC/yWM0Q6CMAxFf4X02SasIKK/QnzYZpWaOEmLBkP4d
 zd9PPeenBWMVdjgVK2g/BaTZ8rgdhXE0acbo1wyA9XUOWpqnOYPLvlSbPc9ddS3rjkcIfuT8lW
 WX2s4/9le4c5xLoFiBG+MQX2KY5keXhJs2xdgxibUhAAAAA==
X-Change-ID: 20261230-pty-xchar-458262841379
To: gregkh@linuxfoundation.org, jirislaby@kernel.org
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 teel4res@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798639429; l=3044;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=oNhu3knLlcmwka/JUdI9HgvYhc3p14DmGNlM9mGESeI=;
 b=b+xj953Lkbpnv92k8x7UuqeRlhXKq25rE0kHajql4BDRQL3Do7Tc4lmj2UAN7N2iXXiQQZDvd
 TUdWvdP4odaDSA7NOldOYf73E7u6z1glY5XLxY+WgMT1bMdkWRyWuls
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: zengwenzheng <zengwenzheng@ncti-gba.cn>
Reply-To: zengwenzheng@ncti-gba.cn
Content-Transfer-Encoding: 7bit

From: zengwenzheng <zengwenzheng@ncti-gba.cn>

After tcflow(fd, TCOOFF), TCIOFF and TCION succeed on a PTY but the
peer never receives the STOP or START character, even after TCOON.

Without a send_xchar callback, tty_send_xchar() tries to restart
output before calling pty_write(). TCOOFF prevents start_tty() from
restarting output, so pty_write() returns zero and the character is
lost.

Implement send_xchar for both ends of UNIX98 and legacy PTYs. Push
the character directly into the peer's flip buffer without changing
the flow control state or allowing ordinary writes to proceed.

Developed with assistance from OpenAI Codex.

Reported-by: Cheng Yongkang <teel4res@gmail.com>
Link: https://lore.kernel.org/r/20261115163638.226086-1-teel4res@gmail.com/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
I tested both ends of UNIX98 and legacy PTYs in x86_64 QEMU.
With output stopped, the peer received neither character before
the change and both characters afterwards. Ordinary nonblocking
writes still returned EAGAIN until TCOON.

This addresses the PTY part of the report only.
---
 drivers/tty/pty.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/tty/pty.c b/drivers/tty/pty.c
index cece2efa5868..a230883b51f7 100644
--- a/drivers/tty/pty.c
+++ b/drivers/tty/pty.c
@@ -116,6 +116,12 @@ static ssize_t pty_write(struct tty_struct *tty, const u8 *buf, size_t c)
 	return tty_insert_flip_string_and_push_buffer(to->port, buf, c);
 }
 
+static void pty_send_xchar(struct tty_struct *tty, u8 ch)
+{
+	/* Flow control characters must pass even when output is stopped. */
+	tty_insert_flip_string_and_push_buffer(tty->link->port, &ch, 1);
+}
+
 /**
  *	pty_write_room	-	write space
  *	@tty: tty we are writing from
@@ -493,6 +499,7 @@ static const struct tty_operations master_pty_ops_bsd = {
 	.open = pty_open,
 	.close = pty_close,
 	.write = pty_write,
+	.send_xchar = pty_send_xchar,
 	.write_room = pty_write_room,
 	.flush_buffer = pty_flush_buffer,
 	.unthrottle = pty_unthrottle,
@@ -508,6 +515,7 @@ static const struct tty_operations slave_pty_ops_bsd = {
 	.open = pty_open,
 	.close = pty_close,
 	.write = pty_write,
+	.send_xchar = pty_send_xchar,
 	.write_room = pty_write_room,
 	.flush_buffer = pty_flush_buffer,
 	.unthrottle = pty_unthrottle,
@@ -723,6 +731,7 @@ static const struct tty_operations ptm_unix98_ops = {
 	.open = pty_open,
 	.close = pty_close,
 	.write = pty_write,
+	.send_xchar = pty_send_xchar,
 	.write_room = pty_write_room,
 	.flush_buffer = pty_flush_buffer,
 	.unthrottle = pty_unthrottle,
@@ -740,6 +749,7 @@ static const struct tty_operations pty_unix98_ops = {
 	.open = pty_open,
 	.close = pty_close,
 	.write = pty_write,
+	.send_xchar = pty_send_xchar,
 	.write_room = pty_write_room,
 	.flush_buffer = pty_flush_buffer,
 	.unthrottle = pty_unthrottle,

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-pty-xchar-458262841379

Best regards,
--  
zengwenzheng <zengwenzheng@ncti-gba.cn>


