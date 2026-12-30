Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652975;
	b=rJSkJpXBrYGDGoQaFkUXXusLLTmye7cz9dNVTOtzKcxn6+Nfmbpsi3Ujk+8Y8uy9wnjo
	 NuzfD4EqLhO0GGzAIQuc6h6uhXip4O1rUkX6GsDk+Z1CEP/MIUI2YJtXrIEJWjrtELSAr
	 I7NBdb5GDlWosh+C0ofL3Esw0zuE+2m8iN9lIFqLv7aLoNiQu1JMBUTxy3hIZldsA/L96
	 1Q3ApDo8UpJLxbIKWwwkNnflWwWV+lNoWLWt2+VU8cDMz4kUNyLuO0bo5IQ27n5BobCJk
	 VvyTwXzXrf6KWJi00rXIPyK2jK2Tu1woh4xly//QpzvLB/cXkcvg8A90pUiEnH+//Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652975;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=FyVs4dqHkwfZ81lD02hFTBrSmhY/yNlBzgIKGfPQLI4=;
	b=PxLRdoCxrRfobPlIGQFy+pdravoUr56VP/Z8tWvLwQI2bhaqemsq2t7+gvrcXVelJzBg
	 +x7diSB4C6BIq8dpRYIMq7m2XFL1JeioeKVxpJCjJ/nOQ2jvInj1jBQKE/+VcbsiE2trW
	 kzGrL1HwQLpY6bMdPUI12eer6HVFB4m7pQkXCSD77a3YMUniQ5HedHvpX8Pwi/c+weVCJ
	 6ViPxZ7a6RQutL8+mVupQFrcLtMSH91ZWRfVRJg3XteF2rvFkKqvzJHgG5f0n2+8DSjzy
	 85acOv8sD+QEKkbDM1G6bwr724UXxTIFbwNAdrJ9ZvKTIGqOWWqdDVaIlKmr2c8LlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA31F606A31F
	for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 17:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA31F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862b2e1885cso7650057a34.3
        for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 09:49:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652974; x=1799257774;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FyVs4dqHkwfZ81lD02hFTBrSmhY/yNlBzgIKGfPQLI4=;
        b=20P2orJz5cmJCxbsiOT35a0cI9KKzvncILVCjSAUlHpR/UaokYeaQxmfbX2oGZJc8V
         7KXiLAXhJ6CLUGCCXZq+OMmX7pgKLGWin8llgkUSkP+CM2ejw2BvK0OUqlUXeywq/Xjr
         fMKr8Yv1oYvD+4AjC0JRmBXf1ytUSzOcpCDj1MIPm6cj7mybTlUymYNAA9DLRxzfkhuL
         x17MsclrGW2ptp9meAq4wgzuT98w5fRTWJtlzXBbmwhvp+ibikW0bj9qcwaK7IEqI5PE
         n7mWSTmEn6P/HCk52SL6VNxlEvim0Y/xA2ntImOSgAXEKfCKsz1vorC/u6EXTANY7HoJ
         0FIQ==
X-Forwarded-Encrypted: i=1; AL+hErE2qlOxDByMsJ4iWWsAETLU3Ldq0DSfqds8bk5KepugzqrqzgVMvQ111NyK7RxiZSH45V5KwdViMpcwHU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxbHFD+xq8u/lyByfy2rXp++zOHlXrYhlzSaZJ6KYD4Dmbj3mJ
	lqUlAjCS3GKTlN1Dvy2Q+Fsegcu7dnXzVpmCY0KfYQuks1ZPaUzoWBAJR678mQ8yCR0u/VTONCq
	xvLNk5KeGxCQ0nncmSGCqRgUQK5lP8QBVO+xhq7eH0QW/xxvVVyfWs+JRIkg=
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c211:b0:595:53df:d323 with SMTP id
 5614622812f47-59553e00f4emr6660122b6e.66.1798652973860; Wed, 30 Dec 2026
 09:49:33 -0800 (PST)
Date: Wed, 30 Dec 2026 09:49:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35442d.be6d0952.1f44bd.002d.GAE@google.com>
Subject: [syzbot] [usb?] KASAN: slab-use-after-free Write in tty_init_dev (2)
From: syzbot <syzbot+022f9501ae8715043399@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, jirislaby@kernel.org, johan@kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    ec4bfec84a86 Merge tag 'scsi-misc' of git://git.kernel.org..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1332516b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=9cb4693efd23dfe1
dashboard link: https://syzkaller.appspot.com/bug?extid=022f9501ae8715043399
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=172e68a3580000

The issue was bisected by AI to:

commit 79ef51894a8dfbd7c4db1d2a820c235b42499e2e
Author: Johan Hovold <johan@kernel.org>
Date:   Wed May 16 09:42:07 2018 +0000

    USB: serial: use tty_port_register_device()

reasoning:      https://syzkaller.appspot.com/ai_job?id=c3dabcbd-2294-4a62-916f-a3dda0b92a6c

AI-generated root cause summary:
When a USB serial port is probed, `usb_serial_device_probe()` calls
`tty_port_register_device()`, which stores `&port->port` in
`usb_serial_tty_driver->ports[minor]`, but `usb_serial_device_remove()` calls
`tty_unregister_device()`, which never clears that slot. On disconnect
(`usb_serial_disconnect()` -> `destroy_serial()`), `release_minors()` frees the
minor and `put_device(&port->dev)` frees `struct usb_serial_port`, leaving
`usb_serial_tty_driver->ports[minor]` dangling. Meanwhile, `usb_serial_probe()`
publishes a newly probed device's port into `serial_minors` via
`allocate_minors()` before `device_add()`/`usb_serial_device_probe()` overwrites
`driver->ports[minor]` (and ignores `device_add()`/`port_probe()` failures).
Because `serial_install()` calls `tty_standard_install()` instead of
`tty_port_install()`, it leaves `tty->port` NULL after looking up the new port
in `serial_minors`, causing `tty_init_dev()` to fall back to the dangling
`driver->ports[minor]` and perform a use-after-free write to `tty->port->itty`
at offset 304 of the freed `struct usb_serial_port`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=022f9501ae8715043399

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+022f9501ae8715043399@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")

==================================================================
BUG: KASAN: slab-use-after-free in tty_init_dev+0x244/0x4d0 drivers/tty/tty_io.c:1354
Write of size 8 at addr ffff88804e014130 by task syz-executor298/5681

CPU: 0 UID: 0 PID: 5681 Comm: syz-executor298 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 tty_init_dev+0x244/0x4d0 drivers/tty/tty_io.c:1354
 tty_open_by_driver drivers/tty/tty_io.c:2054 [inline]
 tty_open+0x807/0xde0 drivers/tty/tty_io.c:2103
 chrdev_open+0x4d9/0x600 fs/char_dev.c:413
 do_dentry_open+0x80e/0x1360 fs/open.c:1010
 vfs_open_consume+0x4a/0x350 fs/open.c:1141
 do_open fs/namei.c:4973 [inline]
 path_openat+0x1755/0x20e0 fs/namei.c:5138
 do_file_open+0x23e/0x4a0 fs/namei.c:5167
 do_sys_openat2+0x115/0x200 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_openat fs/open.c:1523 [inline]
 __se_sys_openat fs/open.c:1518 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1518
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fae4654ad2e
Code: 08 0f 85 a5 7a 04 00 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 80 00 00 00 00 48 83 ec 08
RSP: 002b:00007fae455190c8 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007fae455196c0 RCX: 00007fae4654ad2e
RDX: 0000000000000902 RSI: 00007fae465d405b RDI: ffffffffffffff9c
RBP: 00007fae465d405b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fae465d4056
R13: 0000000000000016 R14: 00007ffd097faa40 R15: 00007ffd097fab28
 </TASK>

Allocated by task 5680:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:268 [inline]
 __kmalloc_cache_noprof+0x31c/0x610 mm/slub.c:5750
 _kmalloc_noprof include/linux/slab.h:984 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 usb_serial_probe+0xad6/0x2e50 drivers/usb/serial/usb-serial.c:1113
 usb_probe_interface+0x751/0xe00 drivers/usb/core/driver.c:400
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 proc_ioctl+0x452/0x6d0 drivers/usb/core/devio.c:2381
 proc_ioctl_default+0xc4/0x110 drivers/usb/core/devio.c:2414
 usbdev_do_ioctl drivers/usb/core/devio.c:2778 [inline]
 usbdev_ioctl+0x139d/0x21a0 drivers/usb/core/devio.c:2838
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 5680:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:240 [inline]
 slab_free_hook mm/slub.c:2807 [inline]
 slab_free mm/slub.c:6704 [inline]
 kfree+0x1c7/0x650 mm/slub.c:7014
 device_release+0xc4/0x1f0 drivers/base/core.c:-1
 kobject_cleanup lib/kobject.c:689 [inline]
 kobject_release lib/kobject.c:720 [inline]
 kref_put include/linux/kref.h:65 [inline]
 kobject_put+0x222/0x550 lib/kobject.c:737
 destroy_serial drivers/usb/serial/usb-serial.c:179 [inline]
 kref_put include/linux/kref.h:65 [inline]
 usb_serial_put+0x339/0x4a0 drivers/usb/serial/usb-serial.c:190
 usb_serial_disconnect+0x50c/0x580 drivers/usb/serial/usb-serial.c:1262
 usb_unbind_interface+0x295/0x9c0 drivers/usb/core/driver.c:461
 device_remove drivers/base/dd.c:627 [inline]
 __device_release_driver drivers/base/dd.c:1368 [inline]
 device_release_driver_internal+0x507/0x6b0 drivers/base/dd.c:1391
 usb_driver_release_interface+0x129/0x280 drivers/usb/core/driver.c:679
 proc_ioctl+0x30e/0x6d0 drivers/usb/core/devio.c:2369
 proc_ioctl_default+0xc4/0x110 drivers/usb/core/devio.c:2414
 usbdev_do_ioctl drivers/usb/core/devio.c:2778 [inline]
 usbdev_ioctl+0x139d/0x21a0 drivers/usb/core/devio.c:2838
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff88804e014000
 which belongs to the cache kmalloc-4k of size 4096
The buggy address is located 304 bytes inside of
 freed 4096-byte region [ffff88804e014000, ffff88804e015000)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x4e010
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x4fff00000000040(head|node=1|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 04fff00000000040 ffff88801c842140 dead000000000100 dead000000000122
raw: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
head: 04fff00000000040 ffff88801c842140 dead000000000100 dead000000000122
head: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
head: 04fff00000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd20c0(__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5429, tgid 5429 (syz-executor), ts 123816053219
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1893
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1901
 get_page_from_freelist+0x2529/0x2570 mm/page_alloc.c:4030
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5577
 alloc_slab_page mm/slub.c:3432 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3547
 new_slab mm/slub.c:3598 [inline]
 refill_objects+0x339/0x3e0 mm/slub.c:7632
 refill_sheaf mm/slub.c:2962 [inline]
 __pcs_replace_empty_main+0x2d2/0x6c0 mm/slub.c:4871
 alloc_from_pcs mm/slub.c:4947 [inline]
 slab_alloc_node mm/slub.c:5081 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kmalloc_noprof+0x47e/0x720 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 ops_init+0x7b/0x5d0 net/core/net_namespace.c:127
 setup_net+0x112/0x350 net/core/net_namespace.c:448
 copy_net_ns+0x543/0x780 net/core/net_namespace.c:589
 create_new_namespaces+0x3f0/0x6b0 kernel/nsproxy.c:132
 unshare_nsproxy_namespaces+0x144/0x190 kernel/nsproxy.c:234
 ksys_unshare+0x532/0x890 kernel/fork.c:3345
 __do_sys_unshare kernel/fork.c:3411 [inline]
 __se_sys_unshare kernel/fork.c:3409 [inline]
 __x64_sys_unshare+0x38/0x50 kernel/fork.c:3409
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
page last free pid 5455 tgid 5455 ts 123698686353 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1435 [inline]
 __free_frozen_pages+0xd1a/0xe10 mm/page_alloc.c:2991
 __slab_free+0x269/0x2c0 mm/slub.c:5996
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x99/0x100 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x148/0x160 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x22/0x80 mm/kasan/common.c:364
 kasan_slab_alloc include/linux/kasan.h:258 [inline]
 slab_post_alloc_hook mm/slub.c:4769 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kmalloc_noprof+0x302/0x720 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 tomoyo_encode2 security/tomoyo/realpath.c:45 [inline]
 tomoyo_encode+0x2ad/0x570 security/tomoyo/realpath.c:80
 tomoyo_path_perm+0x318/0x560 security/tomoyo/file.c:836
 tomoyo_path_symlink+0xab/0xf0 security/tomoyo/tomoyo.c:212
 security_path_symlink+0x16f/0x360 security/security.c:1542
 filename_symlinkat+0x119/0x430 fs/namei.c:5937
 __do_sys_symlinkat fs/namei.c:5959 [inline]
 __se_sys_symlinkat+0x4e/0x2b0 fs/namei.c:5954
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff88804e014000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff88804e014080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff88804e014100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                     ^
 ffff88804e014180: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff88804e014200: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
