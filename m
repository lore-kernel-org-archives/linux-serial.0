Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234774;
	b=eYcFBDUZ+g34/E6pRkmPysAW9pv6duEBhM1ZgfXWG522Jndq8QzK409zLXT9zcCdTo89
	 h6DAYAVI4hWMJNy8PTLvScVmbnbKAuhBRqf/QbnCMTLzK1QmKNJHyMvNPNuZuCxPfWGVe
	 cgePAhEN/SCqp3NL0wZn8nrnUpojnq7nkcyF5io30IyHiVjHbkwM/QHzejhiPCT2ob1WP
	 7WiiFPr8EpdiYHhaKiDHw9gctVJej73LENmAw4m8Y6Q3cGkFbhyxnhi2cP9ZFi8AINd92
	 QnYrIjqbxGg6ozPoWrtzYFfyNTOI0mnQwPbA7spygOqZnIIg8DbEcYEzVlRPTkYr8/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fwiL/Xn6WbzU/AXegLqGEXZDEUAYuEYx4KkXb1l3sww=;
	b=XoCotARnKgHet4Y8oLtmkZ36QxjKjeQRLQ4xvSairYYh6XvU1D7ATrC7Jrdy9Wj4BOLE
	 JXMmZPkySfLd84PUXWHKXqry9flt/Rxg/hjrv86d/1Nea29ktBHj1thYz+ov9G7zdGSaz
	 0U/7mU07SXMLvYP2trPr+hXTFyFlHLSui3ue4b6rxSm+AffHxiDqBSHP3308y8rUjb8sC
	 f0XdyalfkL7v9oxqRsnGg+Sr5oqIaLxurfMdKP5b2zpnyp/gFE29n/8sxPacE4vTPY6IV
	 ZRrbo9uISLM60YsYhK3DITDb5FazCewvt9GnIVctken6FCjJbS8i+NXzzo27l+8c8Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1f3SuP5;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92143606A33E
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 18:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92143606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1f3SuP5
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so3422840eec.0
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 10:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234771; x=1796839571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwiL/Xn6WbzU/AXegLqGEXZDEUAYuEYx4KkXb1l3sww=;
        b=k1f3SuP5FPuEvtlkT5N+OXju3i+Nj1rALgUimdb3O1HG2UBz6ONHBqk7OAL8coCafs
         U1IFfZwUKZD+uHVLKpc5DBNdjpJOJVpHskYMQOqVhW9fZ6OznaoOleSq1cy93yvo5tfO
         Tu68/yO7Q+RE4XvOw1T3+heVaL9qzmVXH1FFfPaYkDsyFR7LbGctbBA5fLHdVbKFLVsH
         3U8In/a6wyVlojiUAo+B7VrscTN3JqjmNU64/F0InXKA9NUvi/U5ajzxIc3EGiSRSFTG
         viVwMQTUEmdhR8nUDQRc7hGqJZiCLipdZfBJCuGo4ZyS4lBqmXEB7vBlTCHYblx2cPdb
         uZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234771; x=1796839571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwiL/Xn6WbzU/AXegLqGEXZDEUAYuEYx4KkXb1l3sww=;
        b=RDozkePR2NRAlr7vop8tn6ZTXfzwVGKU/i52cbpEz1w6tBfmtLMr2JZoW4Pezi2m4o
         UXzZMqyk4arLC3ZhNZE5R7+tqCahS4T/fsHmEee5nBdzaS+k4zkeOUZmNm082y+vFo6q
         zxCSHyQyKKPAt9FgTcduPmLEt14fZeTJ20xtliHmU406F8Fvh4bv0TW6pM6fWrZe8Ebu
         l7u9VB93/xrqVHOMyiAvB8xlyjB4icHS5MU6/uogJZ33U2UK6PpCWt/5n9aTt21Vea7k
         WpX4kY7wXF/dnH6cwFVHDHZHGwEyNuL/hUnkppNWC+x9iMDZFXxUU6h/I1I+ldlhUwtZ
         zIAw==
X-Forwarded-Encrypted: i=1; AL+hErFWXtumdeNkzIgrAc7IeuK1w/EugaOL5uZ/G5orXN6uTJ8JF77POUwaIuL0GWXnA5gx+jhb9Ndjo+5KZZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KYaYk4X8mUEFYgW6bhomQSCYApf8rUvZbxjTt7dZuIIOzDWcu
	WyMqcYOjC5qbP6u482csUZzKivMcOMLwMWs0upNAJFYv7a3lJaUl2SqA
X-Gm-Gg: AZFdTZcZuHW0ZVPPaDKi/mN+ZTpBDX71dFdP6NOu9N8dEUQOZcQQx+mtbTDGjuXxad2
	wKvqQIWqV4YIVlp+tYmPY1h4N/Favx9pr6s+DYWAu929nzSJL0d/9VRX9+dBnmRNPfGh1hX1smz
	MAcOHVO09IqrnBphtTwLVQdRicAhr9dt0Jw8vTC63dqQOtlJehYT1wiszH1Q06n++2ZcZzUSe4r
	WZMQahJrntzdxvfHvFSkNrMmuiliVeoZphoenzTHEJ5ihSl35W4uL0wD5W4Pxd2IKdUtaFabas+
	zKZL9p/hjCGT+/yWh2/SAXg8QMoUENClV/jWcHNrmWeLDRoqjTeQlPCfwtPOFroakVgBUotF3TY
	eOCH769GizcKHM+n077vUR8vGc0hAytoDZeAqJG02ofjuh1X/7SZzfjdAbiPJY4rgvzBcZ3X5+E
	mKcl9SjYYnOGMSav7sKcptwm+4Do49isGTvHk/qBp1Ui5KrmI/C4Umr1JSvIBmEB1k56AEo2d2H
	asv5D6D3IsEU5/3RHyWkK7lT90TfrX1541fGK9tJ9gBI61kMJavX4//p0UkKq3rlT9LpdnAECGW
	MfPLLjXfJlPAtRz2rmFINloyFcWPDQqqhoF1x4D+zytI9L3ybNt/o+C6
X-Received: by 2002:a05:7301:6187:10b0:386:a193:7eeb with SMTP id 5a478bee46e88-386a1938b8dmr36585748eec.30.1796234770506;
        Wed, 02 Dec 2026 10:06:10 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm115475415eec.13.2026.12.02.10.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:06:10 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Joshua Rogers <linux@joshua.hu>,
	Wentao Guan <guanwentao@uniontech.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH 2/2] vt: let the console port hold a reference to its tty
Date: Wed,  2 Dec 2026 18:05:56 +0000
Message-ID: <20261202180556.4149260-2-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
References: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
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

The keyboard handler runs in atomic context and cannot take the console
lock, so kbd_keycode() and fn_hold() get the tty of the console with
tty_port_tty_get(), which reads vc->port.tty and takes a reference under
vc->port.lock. con_install() and con_shutdown() set and clear
vc->port.tty directly, under the console lock only, and the port holds
no reference to the tty. A reader can therefore read the pointer before
con_shutdown() clears it and take its reference only after
release_tty() has dropped the last one and the tty has been freed.
kbd_keycode() has had this window since commit e25d47a52693 ("vt:
stabilize tty reference in kbd_keycode with tty_port_tty_get") made it
use tty_port_tty_get(). With only the previous patch applied, the
syzbot reproducer triggers it in fn_hold():

  BUG: KASAN: slab-use-after-free in tty_port_tty_get+0x64/0xf0
  Write of size 4 at addr ff11000030529000 by task syz-executor688/5536
  ...
   tty_port_tty_get+0x64/0xf0 drivers/tty/tty_port.c:323
   fn_hold drivers/tty/vt/keyboard.c:517 [inline]
   fn_hold+0x37/0xc0 drivers/tty/vt/keyboard.c:510
   k_spec+0xf0/0x150 drivers/tty/vt/keyboard.c:654
   kbd_keycode drivers/tty/vt/keyboard.c:1580 [inline]
   kbd_event+0xe0c/0x1a60 drivers/tty/vt/keyboard.c:1598
   ...
   uinput_write+0xb26/0xff0 drivers/input/misc/uinput.c:682

  Freed by task 1270:
   kfree+0x2b9/0x580 mm/slub.c:6801
   process_one_work+0xabf/0x1e00 kernel/workqueue.c:3396

  Last potentially related work creation:
   release_tty+0x4ce/0x5c0 drivers/tty/tty_io.c:1566
   tty_release_struct+0xb7/0xe0 drivers/tty/tty_io.c:1665
   tty_release+0xe3b/0x1480 drivers/tty/tty_io.c:1825

Use tty_port_tty_set() in con_install() and con_shutdown(), as
tty_port_open() does for other drivers. vc->port.tty is then set and
cleared under vc->port.lock, and the port holds a reference to the tty
from install to shutdown. A reader that finds the tty in vc->port.tty
takes its reference while the port's reference still keeps the tty
alive. The reference is dropped in con_shutdown(), which release_tty()
calls before it drops its own reference.

Wentao Guan proposed the same change to con_install() and
con_shutdown() in April; it received no reply.

Fixes: e25d47a52693 ("vt: stabilize tty reference in kbd_keycode with tty_port_tty_get")
Reported-by: syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=098cefc0911c68db5dab
Link: https://lore.kernel.org/all/20260410065546.2106592-1-guanwentao@uniontech.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Both patches are needed for the syzbot report; the test results are
below the --- line of patch 1/2. With both patches applied, none of the
7 VMs that ran the reproducer reported anything.

AI tools assisted with the analysis, the code and the changelog.

 drivers/tty/vt/vt.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index 6a6eb8b..7cfb9d7 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -3875,7 +3875,7 @@ static int con_install(struct tty_driver *driver, struct tty_struct *tty)
 		return ret;
 
 	tty->driver_data = vc;
-	vc->port.tty = tty;
+	tty_port_tty_set(&vc->port, tty);
 	tty_port_get(&vc->port);
 
 	if (!tty->winsize.ws_row && !tty->winsize.ws_col) {
@@ -3908,7 +3908,7 @@ static void con_shutdown(struct tty_struct *tty)
 	BUG_ON(vc == NULL);
 
 	guard(console_lock)();
-	vc->port.tty = NULL;
+	tty_port_tty_set(&vc->port, NULL);
 }
 
 static void con_cleanup(struct tty_struct *tty)
-- 
2.53.0

