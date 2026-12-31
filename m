Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748997;
	b=w1zs6jdCLmWQkZPDPqJy7BCQ1Wslgc0+ntNkdwwmfoKxUZ/WIvjGaXTzpPtYbm3GO2Tm
	 SuCQgNYYD03UQxVaKeTjSqVl0jeObmkoQv4Kl2s7KGJ2U2CWdu5OCHMBee/k0KhQDD/sB
	 mueb5QrClh5uxM/hcMM5X6r8/w29YY5UVWK6oKva0Os4AAo+N9WfAIEkPKrEYNMr4kztp
	 V/EfmolpTesNwTr3FqhzY2dkcZkChLSpYIkLfDfdR8JcFpF//FVJwoscHx6M0TBKWoxvZ
	 1qQCk1a6+D9fnMZQZnshLOShXeV+t+HGRqdM/WtretVaePCf+JawH6MYRJreOlfgiOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
	b=5s11yCPMHtb1fxbLq6eNKCxfLFy2vKh9ngmEYwvDpn34L4eU0DYgb+PlQNHPwi41C2td
	 807d5y7hf7WY9upHD7LxLHTHS55Acto+Cj8Zk2dUpITupQbpAfOsyRid7t6+b8NC57kH4
	 dQn+tAHtb7eZaYDshx46nHoQtdbAPx7AzGGFnqfeI+4KlmFo9A9rMrCNe+kVA4UkbzcsX
	 icbelgwYMn1cEXOriYvjQx702rOCvRFOMKmPfYlpOHEdkiuoOzxBNnna8LcLxA5Z7ky9b
	 DSZ9PQwJoWUIWF07JAX90ZWjxmn9x1+E+6wt2H3yuiLrh8ZoVwM/7/RxnJdCnBersXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iI/cdQEN";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAC9606A683
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 20:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAC9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iI/cdQEN
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so4171729c88.1
        for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 12:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748996; x=1799353796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
        b=iI/cdQENuuyShBX+h7fvvPVViyfkErACf4PPgbK0MAB1niETw5yfsQTRG3/ERdK/Ue
         vBADG1FhgjC+/qTeogkUaz2d67YtTYSM6UoZzxTgbR6M8aXSDS0759ZCtPLzJQrgoyH3
         tVOaVF+xy+DejJMPQhsSGj0FIqDaLpFqcwkPJQYEZpkJvU6mSjK3Vwm1KaEcByDd6pjA
         jw+/hom5YPtUaxrvHjn6jNpwGrmlt8WXp2ZxsRYTuCHpZwVjixEH67f1zMKOPIrb5PWe
         czyzVAJt/0CQnPVcr/qnUJZLOHpEd1PjwQdXjJ4E+TkON+CrEFDhrvHPXgQM9A/celpG
         ALUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748996; x=1799353796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
        b=h4KBXXSghiKBt0ZC2HonHDAFL3in9OBcvFbxeqdTmI7GOWp1W0yp2iD9tebJxM1L87
         IxY5fuFb/xpNCKg/4xw/0tmoQ5669LnK4LBs+tl2REPDWBRFuBS7PXFtE4BH6iMay699
         ngjAhVFfYHP30nAFp9dodBmnoShROh2WYlB6KlS+CGUUxo73XZbdh0OBIpWkX4ReOe5L
         8o0C35AA6DW+GpFEGU0cnRfnv+Lr3DlDWYjtpJrnEq/qBWMoqFyphA85we3eNmPlQoC0
         yMp30CXQcj41cyd+EJKYIQBOF2CXV01L0SeSN567GSW8mt3EJeNtJIZd809NYk7jK+B9
         1jPw==
X-Forwarded-Encrypted: i=1; AL+hErG/TgroqE68i/NRzLLpI+QSBfUMFZuOo0yixb1yLHMahmjpF005I6Cyg5/Yv1Sc0B2VsitgpMsFpW2nVTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1iuHUBA/Ss3FI9E0DMGwmal98gTgrjg72b8R+xS35lcPAmBh1
	K93UZiWnaqx2neiaOFCzER7HZbCb6VIQBZHCacYKiVwe2Ex6KXMe45vQ
X-Gm-Gg: AZFdTZevXmlTU98+PmtuuC/bAE8PTHDKWjf4dysqLjg8eUvWs95ZSTKYdzu1CCiEhX1
	yappMANN8s/JeY+UJCgaOYH690teBwiORaQh7QYwmXXw7MpAGB5i1wcBSFAvmlDVJCutfstyDzf
	GProoZHcoTv7owJZ4LlzGmmNqqwziUPPXjBoNvsdePLQAV4ZoHHTv6CeF/i0GuO3scXpYMMh2IP
	siu0/wNiH1lFiqObA5pi6NQNxsxQu3z5BTgdawOh0odPPIhg6XUwhw7O2KJM2+9jc4hgrjwqLeV
	/UvZH02LgspQYJZMPQEF7GDJT+La06QnV9oH+T9pZtw6gHvr80wyvpm/DL1WoFTh327mXR8UmFg
	OOSUOM4dbOUXHPSyhydDXFePm29mUWzfVeI5GDrjA1ZpLnTmEHD82Bfxwjsuu1+d6xWwVxclCmk
	2jgNUJXBTaF8nsi5ZWpCDJ4RrcEyataHU2Np5pC/q+EjtzHGsZDIogYCiyR0W586Pw++5j651CT
	r9sUW3xL7BzDYyVTzlUSXun1yGZxuDS5Q1fmcrP2xeKe1N2TWGnzMi6Aw6biHcl4Mtx/hH4Trd+
	qlSbZu2Tu2s9zgyD2XlugklTeyXIXyYdvl8=
X-Received: by 2002:a05:7022:ea32:b0:1b6:2693:9d05 with SMTP id a92af1059eb24-1c9b7db2b2fmr40345966c88.16.1798748995681;
        Thu, 31 Dec 2026 12:29:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109952354c88.1.2026.12.31.12.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vt: initialize SAK_work once instead of in vc_allocate
Date: Fri,  1 Jan 2027 04:29:51 +0800
Message-ID: <20261231202951.3226637-1-0xbeac@gmail.com>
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

vc_allocate() reinitializes vc_cons[currcons].SAK_work every time a
virtual console is allocated, but vc_deallocate() never cancels the work.
If SAK_work is still queued when the console is deallocated and
reallocated, INIT_WORK() overwrites the active work_struct while it is on
the workqueue list.

Initialize SAK_work for all consoles once during console initialization
and stop reinitializing it in vc_allocate().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/tty/vt/vt.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index e949c84..fe1a270 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -1223,7 +1223,6 @@ int vc_allocate(unsigned int currcons)	/* return 0 on success */
 	vc_cons[currcons].d = vc;
 	tty_port_init(&vc->port);
 	vc->port.ops = &vc_port_ops;
-	INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
 
 	visual_init(vc, currcons, true);
 
@@ -4114,10 +4113,12 @@ static int __init con_init(void)
 		mod_timer(&console_timer, jiffies + (blankinterval * HZ));
 	}
 
+	for (currcons = 0; currcons < MAX_NR_CONSOLES; currcons++)
+		INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
+
 	for (currcons = 0; currcons < MIN_NR_CONSOLES; currcons++) {
 		vc_cons[currcons].d = vc = kzalloc_obj(struct vc_data,
 						       GFP_NOWAIT);
-		INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
 		tty_port_init(&vc->port);
 		visual_init(vc, currcons, true);
 		/* Assuming vc->vc_{cols,rows,screenbuf_size} are sane here. */
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

