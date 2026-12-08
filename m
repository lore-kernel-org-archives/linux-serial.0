Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773654;
	b=nL4xIth1+/VWCp6Hq2YoCFGe91CmXW9Au+9AYBUiZKGs9MoBh7QjACJ/GaBIOemp+NmB
	 dfbBpA0V6dKLi7dfvQsy4sYAzirRtGYeTA1Z1azBu7kVBy3PyzMg4yrBPPMt6KYwQz5c9
	 jCtV+tnea9tsHwYVdEQx/MawfHpXSYzBhJzDVxmSOBWtPt26heycTasQK52KPBzePfEDj
	 FpKOr+wlb69GuNvBpQ1U4Qiq7zj7Zhsi7zRzJtAo8xNhnrWmb+KYSIJJvrh/adR5xKTdz
	 6fO6W/wajI49ssqXeTHXNgYOlVBTBPC571wS/+lDMMPSlYcP4v4HUr/YB600PdPh1QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
	b=0xw+eSgPGQalGQ3X6VWAn13Ne41xXjiG0ukTKhE/C7K/3TryjVXaA098HVaftE0FgLj4
	 IdLXNeSp/R1wZiVViekHTnxnsVNhVhnkGyppltPcq2t//LkvZ1oMlZOdB/igsTC9VvdSh
	 WnR47d3//I0v6rVPq2gH+r22I/tN2+tf6TH4UDiOlNDf0ZAluJImMaKYAKY1IzODrgkjP
	 7RrbUJLd1p4aAF1biok/VcM8cqJRyl/x3TPHD2+d1SzKb0E8KDW2IMn2hmo/YEGYXm3lL
	 7tm9AJdldov89Wl6di79JSxgdghKAblnIl/qeqJLS4Gy6Aojcz62j6mxwZxMPJmD8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mcta/nFF";
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64B4606A32D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 23:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mcta/nFF
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so784800c88.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 15:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773653; x=1797378453; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
        b=mcta/nFFSaB2fJWOBMB4pblUk6WbzjaeB896PyLUHkILpiYkYVHbTYPHfmARlx7Pva
         oNCB7Iywqy8U41BBs94/sLoVFwBO65Q9upukN1iW3wWSIZV0LESNOAFczJ5+nUZ3gV3y
         q6psYhCp8/rXkKgC0nwB3fyvVsMqCgDX7vaM/2DajuUek22N603jlMylkJW60/yIpTjC
         7QKBIe3E9Gz0l6dvOCmH7bQaq3lmu8xQakV4fg4ZG0ZTc35BlObu7p6Osh5yThJHnNn4
         11pyEDBBHR9sMlyDdjOQtgZcCR06+nignm3JUxPtn3symMABwSxiGOYJDZ0GjrvtCcGP
         btqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773653; x=1797378453;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
        b=F+TIRKSwyFlv/oR31inyUN9QMniVpJ7UJAlqYps891HhYGpvOj1rftE2Rz6higyRVa
         fxeaGP+DpzeeZwTiIRC18QmAcEfNRhtu+wUeMVANZdHWEqXe8vkR/WBtnKsRBBaMfIWa
         OfZXO7rqR0X/+8RqNQR+H6fr6TRVM1f/+zR2abNwTF5UOA/9zg2ZwicO5AjJV2rhT+Tf
         3FFdkeB9NO5ZULREs8ta8QLX9UEIrI1aRysvxC0NvPXY3kAeFaeyxJDX2DCznHSgIp6S
         xtQK1FR0oVdpzNAY6AkgSIht2JHuIUXNoMWfaA4T7FOSuGxHxhKmsFteQbCe9A2Z+u50
         BeMQ==
X-Forwarded-Encrypted: i=1; AL+hErH1OdnPL52twpUzChkIVg+QpZkfCUSQvRpB53i3dykRLTAs+/flFP6pv5An1Cdfh/9AnWAvJWaYl4DK02I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D1PvcZcRwYMHb6qeubS2GBWyQb4zvFNcnZU5U5WwPe5YWTpsi
	90RYEIWPIS+46KgXcbq8t088TGC7WCDkdYqvZ9MZcXAC5uGH7TY0B5BtOzT+GvKQtzjd2521Q9h
	G+Q==
X-Received: from dleb3-n2.prod.google.com ([2002:a05:701b:4243:20b0:1b2:3edb:a716])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9dd:10b0:1b5:ed25:1252
 with SMTP id a92af1059eb24-1b5fe8139admr588645c88.8.1796773652511; Tue, 08
 Dec 2026 15:47:32 -0800 (PST)
Date: Tue,  8 Dec 2026 23:47:31 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234731.1916602-1-elkin@google.com>
Subject: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL hvc_task
From: Elkin Cruz <elkin@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hvc_alloc() uses atomic_inc_not_zero(&hvc_needs_init) so only the first
caller invokes hvc_init(), without serializing concurrent or subsequent
callers. This exposes two crashes in hvc_kick():

1. hvc_init() assigns the return value of kthread_run() directly to the
   global hvc_task before checking IS_ERR(), leaving an ERR_PTR() in
   hvc_task on failure (or briefly publishing a task that is then
   stopped if tty_register_driver() fails). A concurrent hvc_alloc()
   (or a later caller after hvc_init() fails, or an interrupt calling
   hvc_kick() from virtio_console) then passes an ERR_PTR() or NULL
   hvc_task to wake_up_process().
2. While the first hvc_alloc() is still inside hvc_init(), a concurrent
   hvc_alloc() skips hvc_init(), registers its console, and can reach
   hvc_kick() while hvc_task is still NULL.

Create the kthread unstarted via kthread_create() into a local variable
in hvc_init(), publish it with smp_store_release(&hvc_task, task) only
after tty_register_driver() succeeds, and then wake it with
wake_up_process(task) so khvcd cannot miss a concurrent hvc_kick()
wakeup while hvc_task is still NULL (if tty_register_driver() fails,
kthread_stop() cleanly terminates the unstarted kthread). In hvc_kick(),
order WRITE_ONCE(hvc_kicked, 1) with smp_mb() before loading hvc_task
via smp_load_acquire() and checking for NULL so Store-Load reordering
cannot stall a wakeup.

Fixes: 3e6c6f630a52 ("Delay creation of khcvd thread")
Fixes: f76a1cbed18c ("hvc: ensure hvc_init is only ever called once in hvc_console.c")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/tty/hvc/hvc_console.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/hvc/hvc_console.c b/drivers/tty/hvc/hvc_console.c
index 45d090bf090e..cdacfc29b5d8 100644
--- a/drivers/tty/hvc/hvc_console.c
+++ b/drivers/tty/hvc/hvc_console.c
@@ -312,8 +312,19 @@ EXPORT_SYMBOL_GPL(hvc_instantiate);
 /* Wake the sleeping khvcd */
 void hvc_kick(void)
 {
-	hvc_kicked = 1;
-	wake_up_process(hvc_task);
+	struct task_struct *task;
+
+	WRITE_ONCE(hvc_kicked, 1);
+	/*
+	 * Order hvc_kicked = 1 before reading hvc_task so a concurrent
+	 * hvc_init() startup cannot miss the kick; pairs with
+	 * smp_store_release() / wake_up_process() in hvc_init().
+	 */
+	smp_mb();
+	/* Pairs with smp_store_release() in hvc_init(). */
+	task = smp_load_acquire(&hvc_task);
+	if (task)
+		wake_up_process(task);
 }
 EXPORT_SYMBOL_GPL(hvc_kick);
 
@@ -1014,6 +1025,7 @@ EXPORT_SYMBOL_GPL(hvc_remove);
 /* Driver initialization: called as soon as someone uses hvc_alloc(). */
 static int hvc_init(void)
 {
+	struct task_struct *task;
 	struct tty_driver *drv;
 	int err;
 
@@ -1035,10 +1047,10 @@ static int hvc_init(void)
 
 	/* Always start the kthread because there can be hotplug vty adapters
 	 * added later. */
-	hvc_task = kthread_run(khvcd, NULL, "khvcd");
-	if (IS_ERR(hvc_task)) {
+	task = kthread_create(khvcd, NULL, "khvcd");
+	if (IS_ERR(task)) {
 		printk(KERN_ERR "Couldn't create kthread for console.\n");
-		err = PTR_ERR(hvc_task);
+		err = PTR_ERR(task);
 		goto put_tty;
 	}
 
@@ -1048,6 +1060,10 @@ static int hvc_init(void)
 		goto stop_thread;
 	}
 
+	/* Pairs with smp_load_acquire() in hvc_kick(). */
+	smp_store_release(&hvc_task, task);
+	wake_up_process(task);
+
 	/*
 	 * Make sure tty is fully registered before allowing it to be
 	 * found by hvc_console_device.
@@ -1057,8 +1073,7 @@ static int hvc_init(void)
 	return 0;
 
 stop_thread:
-	kthread_stop(hvc_task);
-	hvc_task = NULL;
+	kthread_stop(task);
 put_tty:
 	tty_driver_kref_put(drv);
 out:
-- 
2.56.1.987.g2ec0ab4260-goog

