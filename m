Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234770;
	b=KNx8yYHnUOK5AZCyvIlarSWcWC+G4Cy87klN6PjK1xqeSV1Xk2EaQsc1ZJ/HWc8dXEGX
	 MgVnyxm6bz7EiDSzmZF6ozWgEfRPnwBBtCmH72QN9oeHjnlEaqzg6Q05uDhrh/cJnqNOZ
	 kYfHYwZb7HBPefPM0fHI/Vj6vKTA0dr3rfA45JOohIHl5ZyqhqUF2RLahRf+OMM0LkMGX
	 I3v6qvPvnFqyLdXhjPK5osYGAYRb3YjyId8XRm2J8WCOwrlYiCkdEFHgWjz4l7lXJZuhk
	 XpXpYPj/WooVg0jlIgZoFGYicDouxq6BmxJ3ulufQFte+V8tvfvDLRDtxW9O2j2aNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L0oH+PwZfvo5rQNN+YJJF7CDnkzF+ir4oGHp5DKtiXc=;
	b=e1BxK8Q3tF3IyBzd4OVJYucDlhrwLVYolMpME6oAV9EeioE/1AoaC2JJDqDo22DxmhOy
	 UvmiH0tElimwatuBjB2pk/qV63zPCtB+VNss+AYMnFsULsFXeSx4/aAkAQ/hrjGdVAHnJ
	 qMSiaq5JyOWP+DJdKEiAiGMNrOWEDm0/C2mgh1lRWNx1nIo0KXNtuftQDZZlOfF/ak4eE
	 nZTl3TVGpnHDvjTAZxWr0udwoOjGkRYcON6gs8ue2DlElG4mVuEoJNkG96xjfep9cQBsx
	 Ch05cHpyS3kxu4TTCDdP2KjZQJ7TFEiFvJdpkKRDk82tDx9rM1svkl2Thh+CgZsoxDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmDqQHgm;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC09606A682
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 18:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC09606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmDqQHgm
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so2861286eec.1
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 10:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234766; x=1796839566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0oH+PwZfvo5rQNN+YJJF7CDnkzF+ir4oGHp5DKtiXc=;
        b=NmDqQHgmuxlG9jeBYALd1Ur75Qs5NzILPDaNu3nT66NsvBSCz1m5U+2IGL/sxw3dap
         jk9uqFPiOQLP0dq3waaVMSCU2UgUZK2r4yGGdEvbLASio1p7mxCRxqQ9AJT25fMcNZWi
         TyIFhOi0WzoQ7n0APTIr7NhrCgbU83UNNn2k8tIl3Onj74Ztp39hw++orErRRiPtVnus
         /SZpZZ2Hqteya5jUbP7yvaw1lduVqn32ymqVooOaCPgkcSn78gbv31MLCXxMhMA/gHrS
         RQY7G7onO4VsfwQMxfw0vqslhnR0ff0IGB+3XylgnwSQNF6SkRCNU9eleD+bBQUHDyr5
         i3hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234766; x=1796839566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0oH+PwZfvo5rQNN+YJJF7CDnkzF+ir4oGHp5DKtiXc=;
        b=F6Co4Xkl7lLsI4w9t8DSdyDa6lBRZtyjRX+/BjjQEitKaAV7cBcoAIJxUnN0rf6W2H
         wnW48RXkjV5dmF4ziMeZKLGUEy+XJ9x9CYCyoWB9QP55KywkKAjsecXV/C/NsbrcDmtQ
         KAXTUrEQDSzo3/GN9W3Yper195+wRtX8j4e51ybS7tJQT9jf8IUnjs9SfRHqqHhAM201
         XHcjIcTjLZxKiIksrJoTAe3/5FAupx6wuBUegvLhkMIDLm/NUtM3hRhpECnQ4+4QLlJE
         QF7V6+UIPrFwzPyQpk2EesKofuUqGH9YSuqHPoGEtP7y/sjtOO996ZnDQ5ed+enTrrnN
         PFNw==
X-Forwarded-Encrypted: i=1; AL+hErFuM330uobNxmIY+oDDKYJVJnWI3eeH0RBEIDr7qAVTraJGc2wJprkcVYN5NUhqXc7HGp1TH+1hBywthPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/e4MDNxBgGXltUgdTU6aWJTJyI6xy0YoxObuR6/uV/9Ta7QQg5
	Wq9tcqHuqbJqI92S5fVfI3h7d1GfJFjqxT7WF2Li4jDI8PwxQOAga7m7
X-Gm-Gg: AZFdTZeR3Wbp1zRCjRqyLEL08pge2bUrmfw/X9VCdpWi5+4ojuV3mlbSvONjlv2XRIU
	LXaZRpAIgfgauTZLu0Y2jyKXkbT+Wh9+MOxplZVSQN/lhZF+CI/AemMm7GxKgYoCt9FNmsS8bln
	VNtJKK1g3Xcc0nZpzVixrJPzfAtzWNXYjILUHeIPyIvqb4xwSxCqNi37kT081PLAXKOeqznDgU/
	yTb6TNE2nb+IapnQg5/J30E0yvL3v+hfAp16Iw/yqC7OXvZSfXfvFbRxsdZgZ5drCtobbNcXahb
	WtOE6FcdeJ/YdHY7NMY3y+BvGbdtA58h1hrVw1IcozMq4aExjk3U3K+p3+x2sfQecK+EIn7Mnjr
	2WjdwlPhzMEW01gdjKebr1kgdhxbnPzzD59HTlywG+7hpWNrDkA6dQwsBhvRgPFaKcVabUKvBE4
	aJdm3AjjdoRq4Lx/nGJ/BPEzbB4ZOaEUvyOB1+U3r0SBsuQyOnhGLludy6thKRTkQIn42SqIqks
	VmXboxgnm3MXB8MWYU3y7yEt8yoRLljVCDdzFQSastZ1WCIAsvejV4/WA9BlT9GHizAR/+a9fLB
	9ZRfvUtYd6ZQUUVCr6RyxJfZoEvjC6ObEVVi6NsXsb2kdFNP8IDMKuf0
X-Received: by 2002:a05:7301:140b:b0:386:ca0e:430a with SMTP id 5a478bee46e88-386ca0e44c5mr26436043eec.24.1796234766340;
        Wed, 02 Dec 2026 10:06:06 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm115475415eec.13.2026.12.02.10.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:06:06 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Joshua Rogers <linux@joshua.hu>,
	Wentao Guan <guanwentao@uniontech.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH 1/2] vt: keyboard: take a tty reference in fn_hold()
Date: Wed,  2 Dec 2026 18:05:55 +0000
Message-ID: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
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

fn_hold(), the handler of the Hold key, reads vc->port.tty without
taking a reference and then calls start_tty() or stop_tty(), which take
tty->flow.lock. When the last file of that console is closed at the
same time, con_shutdown() clears vc->port.tty, the last reference is
dropped and the tty_struct is freed from a work item, so fn_hold() can
use a freed tty_struct.

syzbot reports this on mainline. Its C reproducer binds Scroll Lock to
K_HOLD, makes VT 63 the foreground console and presses Scroll Lock
through uinput while other threads open and close /dev/tty63. On
v7.3-rc4 with the syzbot config it triggered the report in 4 of 4 runs:

  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3a/0x60
  Read of size 1 at addr ff110000295cc418 by task syz-executor175/5550
  ...
   rt_spin_unlock+0x71/0x200 kernel/locking/spinlock_rt.c:84
   fn_hold+0xaf/0xd0 drivers/tty/vt/keyboard.c:525
   k_spec+0xf0/0x150 drivers/tty/vt/keyboard.c:648
   kbd_keycode drivers/tty/vt/keyboard.c:1574 [inline]
   kbd_event+0xe0c/0x1a60 drivers/tty/vt/keyboard.c:1592
   input_handle_events_default+0x119/0x1b0 drivers/input/input.c:2614
   input_pass_values+0x74e/0x880 drivers/input/input.c:128
   ...
   uinput_write+0xb26/0xff0 drivers/input/misc/uinput.c:682

  Allocated by task 5549:
   alloc_tty_struct+0x96/0x8e0 drivers/tty/tty_io.c:3075
   tty_init_dev.part.0+0x1e/0x500 drivers/tty/tty_io.c:1373
   tty_open+0x963/0xe40 drivers/tty/tty_io.c:2093

  Freed by task 3452:
   kfree+0x2b9/0x580 mm/slub.c:6801
   process_one_work+0xabf/0x1e00 kernel/workqueue.c:3396

  Last potentially related work creation:
   tty_kref_put+0x7e/0x90 drivers/tty/tty_io.c:1527
   tty_open+0x94b/0xe40 drivers/tty/tty_io.c:2093

Commit e25d47a52693 ("vt: stabilize tty reference in kbd_keycode with
tty_port_tty_get") made kbd_keycode() take a reference, but it drops the
reference before the key handler runs, and fn_hold() reads
vc->port.tty again. Take a reference in fn_hold() with
tty_port_tty_get() as well.

This patch alone does not close the report: the next patch is needed
too.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=098cefc0911c68db5dab
Cc: stable@vger.kernel.org
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested in QEMU with the C reproducer and the kernel config of the syzbot
report (PREEMPT_RT, KASAN), on commit efb44d93a620 (the commit of the
report), 5 VMs per job, each running the reproducer for several minutes
or until the first report:
- without the series: 4 of 4 VMs report the use-after-free in
  fn_hold() (one VM did not boot)
- with patch 1 only:  1 of 3 VMs reports the use-after-free in
  tty_port_tty_get() that patch 2 describes
- with both patches:  two jobs; none of the 7 VMs that ran the
  reproducer reports anything (3 VMs did not boot: a drm vblank
  timeout WARNING during boot, with panic_on_warn set)

AI tools assisted with the analysis, the code and the changelog.

 drivers/tty/vt/keyboard.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
index 51d6d42..b0dc224 100644
--- a/drivers/tty/vt/keyboard.c
+++ b/drivers/tty/vt/keyboard.c
@@ -514,9 +514,13 @@ static void fn_show_ptregs(struct vc_data *vc)
 
 static void fn_hold(struct vc_data *vc)
 {
-	struct tty_struct *tty = vc->port.tty;
+	struct tty_struct *tty;
 
-	if (rep || !tty)
+	if (rep)
+		return;
+
+	tty = tty_port_tty_get(&vc->port);
+	if (!tty)
 		return;
 
 	/*
@@ -528,6 +532,8 @@ static void fn_hold(struct vc_data *vc)
 		start_tty(tty);
 	else
 		stop_tty(tty);
+
+	tty_kref_put(tty);
 }
 
 static void fn_num(struct vc_data *vc)
-- 
2.53.0

