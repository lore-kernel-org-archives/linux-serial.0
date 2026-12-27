Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363062;
	b=uKmoOCLlZIkuSjBZEyPuiwtdeiS6/n6AAi1qd/MvO2ZjkzRQNlueWGKTjAshiNXIsVvO
	 GXxsFMgEevguh0yelUT2ysU/57D4c7JlaKacwCUac2KxcfVGgubXXRY06dMeRlXrHGbe/
	 9rqG73pMAfIe1X9Bt7YEdq/W8jYbrZRxWhA4q0UYqMI3QgjKS2oCoZ5ZDAUAVjog6FpnQ
	 VOxyTbTya6IxXlyEeXH5xNqfrGKT2rLJTfaX/qe8HgfAsrAvO+DukB64ygyTosyRA1QFp
	 yaAo4Ty/duJ+7xjvrPymoAh1wwbrP1DsYyPSMJH2GMMieFx7KAI5ANteSan3I1/W3JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363062;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2/5P4iLevGerS/2AVe5sLQ5ftF+yIV0KDEnRLw66NbA=;
	b=QFnYmwCoGYStP4triR53cjGXO5SPHAqa/V4Z3xnrkKvsVN3u1W7VbVQpKGgLDZIwaU3A
	 te7xno3Gws6O+wp6ymx1+a/vR15nprIP0+kDyN1dZKMtTu7PFPqR5TAcz2w+h0N4TLeLf
	 8WxHlPjaGoXr+oWw9Vp170zqKcV4bFYLzedcTnWutIOv7mit0buKSCZYhnscMp4r/zeda
	 thXDB13lt/iYjL4mDDNozVFQNc02HiOBqrwyo2P2pztMP/ya5bC1fT1BUBBttYGY3OJ2q
	 K9EXmoFOrLnZZZ6uwCjdL7kgVsf5LPWnsLRBoRGlMTYzuiEP5FFfbeITqvCsYBy6tmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.129
Received: from mail-oo2-f1.google.com (mail-oo2-f1.google.com [74.125.231.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F487606A31F
	for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 09:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F487606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f1.google.com with SMTP id 46e09a7af769-865f364f920so2125997a34.0
        for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 01:17:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363061; x=1798967861;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/5P4iLevGerS/2AVe5sLQ5ftF+yIV0KDEnRLw66NbA=;
        b=KmDy5Nae2SeCSwAY+4Fc9TlL3VMKzkNQb1LMAUshPK/xU5OgiNatFgCw//+oWFLYmp
         1GAMLGil1f5idmyz0Y8Mm8Y6b5TMmAxXx8BgiQeejYhxYyKTQGP3xUeJSaLCrLe/0cqM
         tZM0Xav2XH99jlR9vlJGdyuTyQYdJmSY7RdvBHGTvjuVQo+/B598LCDCAAgs3D8oSKKh
         6LJ1q0CIHHuDu/obXSy3W7f7Y4DXN4r8QfWSrCH6En+K37nDUM4Wh/VUKxraWtLVIS7a
         FcUVCCrSSQtWv9d4ViF/3uGCWhBPGPZ8zNwBuNqf5CoMaRU47Q+tTcCjBAl/meDlSQzE
         YqJg==
X-Forwarded-Encrypted: i=1; AL+hErHuW4yihxxkKmNQBufufGvscVyEaxJWczGxU3X8ijBIZQnzbTEI4HGwMX1vx4upcAz7oYdrSvtWi1WPs04=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6GKjk7TCnyKV3N+lYy3q+9HCX/6SMHRwWm2WP53V4NVuk7sA0
	ATSzjGl+VhyLulx4nIU+Y6NH7Q+Y1qJz3EB9+xStQFTxnXNtpe6N3L8SjVAvrSrAPQV67GEL5GQ
	/fA0GRjiNYJaEMJcPN2mZQzPzRawVHtmrcq7otQOCdfq/vaARGhcMJ/51Lvg=
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:159f:b0:589:6b54:fa89 with SMTP id
 5614622812f47-5899cabde2dmr13897079b6e.37.1798363061409; Sun, 27 Dec 2026
 01:17:41 -0800 (PST)
Date: Sun, 27 Dec 2026 01:17:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b30d7b5.c835f8c0.2fdb71.001f.GAE@google.com>
Subject: [syzbot] [serial?] KMSAN: uninit-value in n_tty_lookahead_flow_ctrl (3)
From: syzbot <syzbot+a580c604e6bcb6ca4001@syzkaller.appspotmail.com>
To: andriy.shevchenko@linux.intel.com, gregkh@linuxfoundation.org, 
	hugo@hugovil.com, ilpo.jarvinen@linux.intel.com, jirislaby@kernel.org, 
	john.ogness@linutronix.de, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=1319fe4b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=a580c604e6bcb6ca4001
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/8ab3b45173a6/disk-204d9a62.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e76b1142288d/vmlinux-204d9a62.xz
kernel image: https://storage.googleapis.com/syzbot-assets/1520606c3d42/bzImage-204d9a62.xz

AI-generated root cause summary:
KMSAN detected an uninitialized-value read of `*cp` in
`n_tty_is_char_flow_ctrl()` (`drivers/tty/n_tty.c:1196`), called via
`n_tty_receive_char_flow_ctrl()` and `n_tty_lookahead_flow_ctrl()`
(`drivers/tty/n_tty.c:1492`) from `lookahead_bufs()`
(`drivers/tty/tty_buffer.c:435`) on the `ttyS-serial_8250` workqueue. The
uninitialized byte originates from the unzeroed `kmalloc_flex()` allocation of
`struct tty_buffer` in `tty_buffer_alloc()` (`drivers/tty/tty_buffer.c:187`),
meaning an unwritten byte inside `tty_buffer::data[]` was exposed within the
committed unread range `[head->lookahead, head->commit)`. Static inspection of
`tty_buffer.c`, `tty_port.c`, `n_tty.c`, `serial_core.c`, `8250_core.c`, and
`8250_port.c` verified proper acquire/release ordering on `commit`/`next`,
bounded `rcvd <= count` in `n_tty_receive_buf2()`, initialized `ch`/`flag`
values in `serial8250_read_char()`, and `port->lock` locking on the inspected
`serial8250` RX paths, leaving the exact trigger that produced the unwritten
hole inconclusive. Notably, `MIN_TTYB_SIZE` (256-byte) buffers are recycled via
`port->buf.free` while retaining their initial `kmalloc` KMSAN origin, and
`tty_insert_flip_char()` (`include/linux/tty_flip.h:74`) performs an unlocked
`tb->used++` before storing `ch`, which relies strictly on caller-side
serialization.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a580c604e6bcb6ca4001

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a580c604e6bcb6ca4001@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: uninit-value in n_tty_is_char_flow_ctrl drivers/tty/n_tty.c:1196 [inline]
BUG: KMSAN: uninit-value in n_tty_receive_char_flow_ctrl drivers/tty/n_tty.c:1217 [inline]
BUG: KMSAN: uninit-value in n_tty_lookahead_flow_ctrl+0x36a/0x6a0 drivers/tty/n_tty.c:1492
 n_tty_is_char_flow_ctrl drivers/tty/n_tty.c:1196 [inline]
 n_tty_receive_char_flow_ctrl drivers/tty/n_tty.c:1217 [inline]
 n_tty_lookahead_flow_ctrl+0x36a/0x6a0 drivers/tty/n_tty.c:1492
 tty_port_default_lookahead_buf+0x146/0x200 drivers/tty/tty_port.c:59
 lookahead_bufs drivers/tty/tty_buffer.c:435 [inline]
 flush_to_ldisc+0x8b7/0xec0 drivers/tty/tty_buffer.c:505
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kmalloc_noprof+0x71f/0x1510 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 tty_buffer_alloc drivers/tty/tty_buffer.c:187 [inline]
 __tty_buffer_request_room+0x3d7/0x7a0 drivers/tty/tty_buffer.c:280
 __tty_insert_flip_string_flags+0x14d/0x7a0 drivers/tty/tty_buffer.c:316
 tty_insert_flip_char include/linux/tty_flip.h:77 [inline]
 uart_insert_char+0x2fe/0x920 drivers/tty/serial/serial_core.c:3508
 serial8250_read_char+0x1af/0x670 drivers/tty/serial/8250/8250_port.c:1681
 serial8250_rx_chars drivers/tty/serial/8250/8250_port.c:1698 [inline]
 serial8250_handle_irq_locked+0x87d/0xbe0 drivers/tty/serial/8250/8250_port.c:1868
 serial8250_handle_irq+0x187/0x6f0 drivers/tty/serial/8250/8250_port.c:1889
 serial8250_default_handle_irq+0xfe/0x2a0 drivers/tty/serial/8250/8250_port.c:1907
 serial8250_interrupt+0xcb/0x3e0 drivers/tty/serial/8250/8250_core.c:87
 __handle_irq_event_percpu+0x11e/0xf10 kernel/irq/handle.c:209
 handle_irq_event_percpu kernel/irq/handle.c:246 [inline]
 handle_irq_event+0xe0/0x2a0 kernel/irq/handle.c:263
 handle_edge_irq+0x2aa/0xaf0 kernel/irq/chip.c:859
 generic_handle_irq_desc include/linux/irqdesc.h:188 [inline]
 handle_irq arch/x86/kernel/irq.c:209 [inline]
 call_irq_handler arch/x86/kernel/irq.c:-1 [inline]
 __common_interrupt+0x9d/0x180 arch/x86/kernel/irq.c:280
 common_interrupt+0x4c/0xb0 arch/x86/kernel/irq.c:273
 asm_common_interrupt+0x2b/0x40 arch/x86/include/asm/idtentry.h:665

CPU: 1 UID: 0 PID: 12152 Comm: kworker/u8:24 Tainted: G             L       syzkaller #0 PREEMPT(lazy) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: ttyS-serial_8250 flush_to_ldisc
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
