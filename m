Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874206;
	b=YZRYNDMrlA7g+si1qLpnGM3of8TyWVSLK24qwXQ16X9Hu8yWTVTIKGeN0hDLxofeLjut
	 8TxCas7Dc5WuWrqo7Wj6InIVDvmlbjaNbn4PMXN7xjoNmEfJxwZgMm4Od4tZuQkFWIH0Y
	 Pz0C4oMR09LVixZ+Obdjs10dsTI5oRAYB3M/8cnzt74hrdDrnd7z+q0emg7SGYTXKQ6M4
	 U4U1bXmELg/8KKTjcMtS5k/kfynmsvsu+Ez9AQaoau2No3Q49eovyjVoSmNy7INWv6r3i
	 6OmVYYGl1MkGJiH2mWemcYV7h2d7b3D0tepyICc6HbER0EEAyfrnAF1J0S2wVewheUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874206;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=W9cYHZ+HChUDLHT+y5GSw5oIR7gsFLcURQKIc1T3JGo=;
	b=Q9YsVfbjVY301cyZsNs5svJJXRIpwV3lY48OIlVE7FHlCwotIrK+1kKm6m2n0UBnbozp
	 YyTqBDkplVU3W39OGKMuN/oYH5i7gL3Ol7AHKsG4uDbkIB8TqXdooQYBL3MWe0HbVEzUL
	 w2KStOu8Y3d6+2qEd63W/Yz8SqvCi9TKiDjCcB06X8oM4Dn6Z4ygKhCLCZqtrMYRC466P
	 WS5VOPbxfs3EF8+yfcZ8EMWnj5FHNUwZM6Ks/aCoBSSQotoC0HhbIrtwqSY0VmyedIk+r
	 wgAGkVjFQ7azGT/mUR/QrZNCKe++fAKF9w4/MKq74RGY8UxL8sx7+crs34AVdAwMhTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B99606A683
	for <linux-serial@vger.kernel.org>; Sat,  2 Jan 2027 07:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B99606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-51972b23235so5636008fac.1
        for <linux-serial@vger.kernel.org>; Fri, 01 Jan 2027 23:16:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874205; x=1799479005;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9cYHZ+HChUDLHT+y5GSw5oIR7gsFLcURQKIc1T3JGo=;
        b=m/W7P2okfA9ZMtFB1HgJlsiHN0ye6n6o5tdw1I3++db2f682r08zHYAOedtVT2TC7t
         15aheUxKrGJsXw1vGpFXiGtx2bpZJvtWrl6u+X1EBGysNMCJbGVRGzNTLtQvrCrZoTAk
         CznpmMC6U+xHUfL+IM8m9ZDOjlwZppo8ew+Ti6mPnhXwteYPhC112p/ElyfrXjqDtey7
         auZld/KkR/vdgCgGUNLkKDv2JatEt2VBTtAkltCjW7kGxBfhHrLvO2fbg9eE29FpryTc
         /OJoAlfaT17pk3oO8EJUPjIje1STkNfWUi2a4g99yYARbS4Fc+h2S1gxywpnZU8h7qFo
         2Szg==
X-Forwarded-Encrypted: i=1; AL+hErF0OtUL5S01MeeHjgTN/pQt8PEH4j1arq/wFR/OTYwarhEJXgEs7ZEci3KsJ6Bh3dSmzmfCWVh1OWODld0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlGZMFWzeUxitOj/7zWQftWR5Tes86yXXOGmdLflVCDOUDGjcI
	1fXTc6+9dD+Jmu39P1xugJItVpWudiQAxaDeFn4Om2rx9TGWBIiUaqIyP7mKcCrCmxxmt+8dl2U
	lZet2HPQGiV96ewidiQ0S0pnscj1wHlDMwYo8OQLnLqUYD/64E6aFXWmVNSM=
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:91:20b0:58d:829:c232 with SMTP id
 5614622812f47-58d0829c807mr14727583b6e.7.1798874204945; Fri, 01 Jan 2027
 23:16:44 -0800 (PST)
Date: Fri, 01 Jan 2027 23:16:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b38a45c.2d87765f.1a89df.002d.GAE@google.com>
Subject: [syzbot] [kasan?] [mm?] KMSAN: uninit-value in gsmld_receive_buf (3)
From: syzbot <syzbot+8f0eb7aef2f8c7fbd983@syzkaller.appspotmail.com>
To: andriy.shevchenko@linux.intel.com, gregkh@linuxfoundation.org, 
	hugo@hugovil.com, ilpo.jarvinen@linux.intel.com, jirislaby@kernel.org, 
	john.ogness@linutronix.de, kasan-dev@googlegroups.com, kees@kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-serial@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    f69035c81d74 Merge tag 'kgdb-7.5-rc1' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=178f585b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c06bae6d9b981ade
dashboard link: https://syzkaller.appspot.com/bug?extid=8f0eb7aef2f8c7fbd983
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/50891d3d7887/disk-f69035c8.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e2500f6fc826/vmlinux-f69035c8.xz
kernel image: https://storage.googleapis.com/syzbot-assets/0233757a9096/bzImage-f69035c8.xz

AI-generated root cause summary:
KMSAN reports an uninitialized byte read for `*cp` in `gsmld_receive_buf()`
(`drivers/tty/n_gsm.c:3615`) whose origin still points to the slab allocation in
`tty_buffer_alloc()` (`drivers/tty/tty_buffer.c:187`), with no intervening store
origin chain. The underlying defect is in KMSAN's context tracking:
`kmsan_get_context()` (`mm/kmsan/kmsan.h:81-84`) shares a single per-CPU
`kmsan_percpu_ctx` between softirq and hardirq contexts (both have `in_task() ==
false`), while `kmsan_enter_runtime()` does not disable hardirqs and
`kmsan_in_runtime()` (`mm/kmsan/kmsan.h:100-107`) only special-cases nested
hardirqs (`> 1`) and NMIs. When `serial8250_interrupt()` preempts a softirq
currently inside `kmsan_enter_runtime()..kmsan_leave_runtime()`,
`__tty_insert_flip_string_flags()` (`drivers/tty/tty_buffer.c:321`) calls
`__msan_memcpy()` (`mm/kmsan/instrumentation.c:183-205`), which performs the
real `__memcpy()` but returns early at line 195 without calling
`kmsan_internal_memmove_metadata()`, leaving `tb->data[idx]`'s shadow poisoned.
Later, `flush_to_ldisc()` reads that byte in task context and triggers a KMSAN
false positive. (No producer mutual-exclusion bug or `port->lock`
reinitialization was found in the inspected `serial_core.c`/`8250` paths, though
without a reproducer trace the exact preemption timing cannot be definitively
proven.)

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=8f0eb7aef2f8c7fbd983

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+8f0eb7aef2f8c7fbd983@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: uninit-value in gsmld_receive_buf+0x56a/0x5f0 drivers/tty/n_gsm.c:3615
 gsmld_receive_buf+0x56a/0x5f0 drivers/tty/n_gsm.c:3615
 tty_ldisc_receive_buf+0x1f7/0x2c0 drivers/tty/tty_buffer.c:397
 tty_port_default_receive_buf+0xd7/0x1a0 drivers/tty/tty_port.c:37
 receive_buf drivers/tty/tty_buffer.c:451 [inline]
 flush_to_ldisc+0x499/0xec0 drivers/tty/tty_buffer.c:501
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
 __tty_buffer_request_room+0x3d7/0x7a0 drivers/tty/tty_buffer.c:279
 __tty_insert_flip_string_flags+0x14d/0x7a0 drivers/tty/tty_buffer.c:315
 tty_insert_flip_char include/linux/tty_flip.h:77 [inline]
 uart_insert_char+0x2fe/0x920 drivers/tty/serial/serial_core.c:3612
 serial8250_read_char+0x1af/0x670 drivers/tty/serial/8250/8250_port.c:1657
 serial8250_rx_chars drivers/tty/serial/8250/8250_port.c:1674 [inline]
 serial8250_handle_irq_locked+0x8d0/0xc30 drivers/tty/serial/8250/8250_port.c:1851
 serial8250_handle_irq+0x409/0x730 drivers/tty/serial/8250/8250_port.c:1872
 serial8250_default_handle_irq+0xfe/0x2a0 drivers/tty/serial/8250/8250_port.c:1890
 serial8250_interrupt+0xcb/0x3e0 drivers/tty/serial/8250/8250_core.c:88
 __handle_irq_event_percpu+0x11e/0xf10 kernel/irq/handle.c:209
 handle_irq_event_percpu kernel/irq/handle.c:246 [inline]
 handle_irq_event+0xe0/0x2a0 kernel/irq/handle.c:263
 handle_edge_irq+0x2aa/0xaf0 kernel/irq/chip.c:892
 generic_handle_irq_desc include/linux/irqdesc.h:188 [inline]
 handle_irq arch/x86/kernel/irq.c:209 [inline]
 call_irq_handler arch/x86/kernel/irq.c:-1 [inline]
 __common_interrupt+0x9d/0x180 arch/x86/kernel/irq.c:280
 common_interrupt+0x94/0xb0 arch/x86/kernel/irq.c:273
 asm_common_interrupt+0x2b/0x40 arch/x86/include/asm/idtentry.h:665

CPU: 0 UID: 0 PID: 48 Comm: kworker/u8:2 Tainted: G             L       syzkaller #0 PREEMPT(lazy) 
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
