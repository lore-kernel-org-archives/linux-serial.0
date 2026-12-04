Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350458;
	b=5QRvqa/zgO7dle8mVj8jPxdbEFn3wJiCq3YzVlXgO7trWAQs6DfzDUx37QdrLjbdjqwz
	 QRH1SLITgW5ZcrrI+pXY10558kCtRpndJbK0LDaysOhUtgEEMgE6/GxWCD/axGtjLQY8J
	 tXB0ywybImDigeG4J3wa5VNAJG0akUXHfXdfiN/B9fQd5UlQVbC+1iecNcUXUhqoQ1YRV
	 9FWKQOYz4hYtDkGI+PbA8oLRdDqbKxZMsheroonlkVHinhQ4OlmIEZmUJu2xJ+M6NSnPi
	 xkQSJpFn8StG4MaBg3xtvnLVDy5UlNOBEU6/VyoYL+OUNQhyhx9GSqXqeYAAc/vPPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=diB3cv0WDW58jvXro/Wlz4bHODebUFaNdDVCvt8Wwkc=;
	b=vB0GVpoFq9s17+p+HgYMjQNfWY/aSDIHPA6XM35q0+7DctukEwWXrow1YCcTPXJYvo8B
	 m7Oa5ZposZSLKi7sAkC2xz3x+zANH3K5sOPnlvB4eFu+H9rPhaEk073+giGbCE0LZ6AYK
	 wcPdiaaAVOrxV/dUjlctq3j5e3+AsCB4M/62J28f28agDPgYKDKJ6WAgW/DTJKLA0t0vN
	 LZrwrzM+g/I6VyC3r5IpWlQ2wSp8L6tFPimnaUnf+oO0jL9Fdagd/Tghby0a2UUO0JOjd
	 UKVnfslT9yaznEYfG+cAHF+DxNsUfIChgV2H3kxITIPh/JCeLYenItXMIJxDq0fkPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mULW+9iR;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB539606A32D;
	Fri,  4 Dec 2026 02:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB539606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mULW+9iR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=di
	B3cv0WDW58jvXro/Wlz4bHODebUFaNdDVCvt8Wwkc=; b=mULW+9iRkn1HphXKD1
	y311i+VgayG+35fqrm0Vgj7Cp81h+P+Il7Indm2iagXJhsqCHxvE/1WwSzk4uyzI
	UboSZliYSeskGGefnnj/rPo5kVBS2S1zGSX0ICABr9I/IY9QGqPA604NPA6xJt5Q
	bjpEQwng9kZyu4kkVhJ6QOthY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHdjDbIRJrF+SSJw--.6324S2;
	Fri, 04 Dec 2026 10:13:47 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] hvc_vio: fix CONFIG_HVC_OLD_HVSI ifdef guards
Date: Fri,  4 Dec 2026 10:13:44 +0800
Message-ID: <179635042485.74470.11009210054559560119@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PigvCgDHdjDbIRJrF+SSJw--.6324S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF1kJF18Jw43Cw4DZF4Utwb_yoW8Cr13pa
	9Yga1Yyr4kGFWUAa47Aa18GFW5CanxAFy2k3y8Za43urn5WryqvFsxKryfAwn5XFZ7Kr1a
	vr1v9w1aka10ywUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Rzep2sSIdy3XgAA3l

When the old HVSI driver is selected, HVC VIO should exclude the
overlapping protocol match and stop after its early console setup. Both
tests currently use HVC_OLD_HVSI without its CONFIG_ prefix.

Use the configured symbol at both sites, without changing the other
terminal protocols.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4d2bb3f50036 ("powerpc/pseries: Re-implement HVSI as part of hvc_vio")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built hvc_vio.o for pSeries with Clang 18 and W=1 with HVC_OLD_HVSI=y.
The hvc_driver_table initializer no longer included hvterm-protocol
after the change, while hvterm1 remained. No console I/O was performed.

 drivers/tty/hvc/hvc_vio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvc_vio.c b/drivers/tty/hvc/hvc_vio.c
index 14c6a556461769efca84df643897e4e6bec6f626..7b7373eaaa407ad35239c438172b75f3f6de2883 100644
--- a/drivers/tty/hvc/hvc_vio.c
+++ b/drivers/tty/hvc/hvc_vio.c
@@ -42,7 +42,7 @@ static const char hvc_driver_name[] = "hvc_console";
 
 static const struct vio_device_id hvc_driver_table[] = {
 	{"serial", "hvterm1"},
-#ifndef HVC_OLD_HVSI
+#ifndef CONFIG_HVC_OLD_HVSI
 	{"serial", "hvterm-protocol"},
 #endif
 	{ "", "" }
@@ -417,7 +417,7 @@ void __init hvc_vio_init_early(void)
 	udbg_putc = udbg_hvc_putc;
 	udbg_getc = udbg_hvc_getc;
 	udbg_getc_poll = udbg_hvc_getc_poll;
-#ifdef HVC_OLD_HVSI
+#ifdef CONFIG_HVC_OLD_HVSI
 	/* When using the old HVSI driver don't register the HVC
 	 * backend for HVSI, only do udbg
 	 */

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

