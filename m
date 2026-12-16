Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437755;
	b=yxV54EiIeSwJEF/UWiSBWFf558s3+OBbN88ZL6sRAnaWLm2lPK+yKH57BW+BkjEHebpX
	 SJfH9FkWe+dcSKSgab+L/dipekWnYHIgrBdunepTupPPAo1gl2NcVMJ7PuHkPonii9Xwt
	 NTGbM1Ly9okvFTBOK9XF41Y3+WtVVZyMyTa9uqF5ag+kP8S3uWVt+o6KpAc/gp1QrBZ/N
	 GoOp8BsXrjL4fguWZWCl9BSx/BSb0iKuNyhp/WXkwwXP/GI2diMCHLwBvx/vOMls9BsKI
	 +K8Dk6FWuX5A3QnprcebcelAf0Gk2dRLRwpR3suaTeM0ZvSc8q1OL9lFezAXQ9zyB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
	b=kKnQlf0vqyqCRUB+BzsNdGxa1N5dFM1F5khLyNWoX66nybRwR0pAaMvXE5Ts0v7ykeuf
	 JqAXoUOGIzwo4+nNRyBLkaWbBPerlwP5FAC4Dz9Rehqd+bda7t9Fc5NzX4J5yGi1ZdDLO
	 jUf+OqP7z2Vg4suILble2sOxxkOZ9Lw6/3AwiEjSrFf4+Cjnu/YsKBLYzfBNS8d5FlKP+
	 ZNVFC5CUtJSVEc06dCVGMIZJXb3ZTaAsV4GCg2WcTzNUVdGbVSdS3eDKuHpp6qrFUnqej
	 8M8Pur9sjTVbQfv0Xva/NWFP8gLLmFU8yb0VieW+fogFxvJdoeHRgiwfUybUOJarwOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE4E606A32D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 16:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE4E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1850695e9.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797437754; x=1798042554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=gVsuxMZoTUMGsYmbj245WB6z/xg9BDDxjWTrluMSoF6KqKVMv72VFxQ+0Nkt4NHYGF
         poMgQXyMX9UdMSPnTVm+ZbkQ0dX+PP2dxfBgrSuxVJs1UPcS9KkoZvlzl8wUxC8SmtMg
         WFGuw1BweOeqZJ8kCSff6RhrUojINRZXev70t2xRRdgl8tfvCYXk8Dm6xdtWXjHa13LL
         4fSlEe492FdRiaKDDFb4DVeGi+CuLdJpVfrdSSaGr+JmIGJ8TF1YcQmsNLtIoXXQJtqQ
         LY+tCzeTkNxgtr6TPNkFE9YQEIdfjMb7heLOHnwadPbhIMwsQdH9TLhPfMkCqdrBKVK9
         1H1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437754; x=1798042554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=q/piWmb4JLEmntFjSFiKJ8zSsNTfbMmVraPJCxYyqjMBy5QymPyY8/X7esjKi5St8b
         p0DK9AWQlioqfeJYpHBSRVksJ4LPfy0fds9GLwXW2XypF92c6GDtVP5zTrZa/WqPYZZA
         6pcFFkgKruFVQDWRRjBNcmaH6NoVoGZeWyPKgE1vkxNnEjLJAzV7WxquZxyl8cx5cBHf
         0JxCqD354hV1rCdjlWVEmm0mUY0Q5wIk/rwXQkdzTCTfm9S2Psulub8lkunlE4nFHdxt
         5Cmqpyt9nVyJHA9kVF886npOgQJWrp5E+45/qLHKb3rXeiLv3vK4UZ1kN8b9i6Owibqk
         8Lhw==
X-Forwarded-Encrypted: i=1; AL+hErGobX5YPm1rIX5B8KQMAaVtGyFzefjUtYUNYdP1tj1FCy3OSaxfD+Q2iai445b13OZXF8fwZBNE57xcWEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG84C1UUyAZW8RKdQgvJ5oWbO6/uQLLBNCQfLKMiewXRB3paI8e
	cnNJet3vsru7L0YQt5NKLYxhOGMggcPnIMYARjLSrlWSr1CFHpq1rgI7b8rkx7B+tcCpz0A4GgO
	TjZ4nk+bpfv19
X-Gm-Gg: AZFdTZfErXGp/jbm6EJ4pCwi2HVnjnENMS3QLTneBKRwcGDpKMrNZcl4V7ClyGYK1hg
	FSpWQvPxYX0NRofIrfV+7gu0MPSUV4KHLP6n4i4yqFjU1Z5y0eZAAgZb2onfkKiPnZ38LvkRsDU
	JiP28dXnnOUjlehxPvYn1N9o2L87jy9t3pG+hS+IlipfpaA+wKv0/n9o53vaHZvSjFHmlQi1tJW
	HEXMg9muvtG+p9QU2zzSrC+dRHF9g1zgLMOE28e6OYSebhhjKRssn2F2km+QY15efjulBUttWxH
	FopEGXhuE9bNHA6u3+PM7b73y9c5L19kmLAXRiR8PV49LeSDCJeIgRJNNHzVVDqZcgaMVaH6303
	nHIrKrj9dx2mV3spsieIhRFDuyJaUbbVuNfYCqzCCV3EwaeZobIX7cZn8KdBYRfctIFEPRYIsDA
	WHX8tSGKheUSU0EfQIROd3sVffDHcZoajYaBJZdXjUYRaQbMnezVhDcQBcQHntExQ1vezovwXbJ
	yLKVVgBfSy8Jkur9fOYR4UDnNL9TE/6unwvYvpzmfYHbhXDtU3hl8RVZs3POgb8XFGWFQ0KU1+I
	x4sm+lqpEu5TfwdZ7Pu7lHX5QM7BChHQoR0HapdrWo6thjSuIfXYn+orNl+bODS5vA1ozVkjUA=
	=
X-Received: by 2002:a05:600c:848c:b0:4bd:9905:f065 with SMTP id 5b1f17b1804b1-4bd9905f0b6mr9627775e9.0.1797437753663;
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
Received: from box-zli (78-199-60-143.subs.proxad.net. [78.199.60.143])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm1466995e9.1.2026.12.16.08.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
From: Zixun LI <admin@hifiphile.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
Date: Wed, 16 Dec 2026 17:15:51 +0100
Message-ID: <20261216161551.1120431-2-admin@hifiphile.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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

kbd_start() is called by the input core when a keyboard is connected,
uninhibited, or released by a process that grabbed it, to set that
keyboard's LEDs to the VT state. Before commit 5235552273e6
("tty/vt/keyboard: define LED triggers for VT LED states") it did so for
that keyboard only. Since that commit, with CONFIG_INPUT_LEDS and
CONFIG_LEDS_TRIGGERS, kbd_update_leds_helper() ignores its handle and
fires the kbd-* LED triggers, so the LEDs of every keyboard are set to
the VT state.

This breaks the LEDs under a display server (X.org or a Wayland
compositor), which drives the LEDs itself. When its lock state differs
from the VT's, typically NumLock on in the session and off on the VT,
connecting a keyboard or ending a grab on one turns the NumLock LED of
every other keyboard off while NumLock stays on. The display server does
not write the LEDs again until its own state changes.

Set only the LEDs whose class device belongs to the started input
device, walking the triggers' LED lists as led_trigger_event() does.
kbd_led_trigger_activate() still sets a keyboard's LEDs when they attach
to a trigger, and kbd_propagate_led_state() still updates every keyboard
when the VT state changes.

Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
Cc: stable@vger.kernel.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>
Signed-off-by: Zixun LI <admin@hifiphile.com>
---
Tested on the base commit below in QEMU, with uinput keyboards A, B and
C, the VT NumLock off and on, and A's NumLock LED set to the opposite of
the VT's (test program in the reply to the bug report):

                          before          after
  grab release on B       A rewritten     A kept, B = VT
  keyboard C connected    A rewritten     A kept, C = VT
  VT NumLock toggled      A, C follow     A, C follow

Also tested with Xorg 21.1.26 (xf86-input-libinput) driving A.

 drivers/tty/vt/keyboard.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
index 51d6d4251..d3a847d22 100644
--- a/drivers/tty/vt/keyboard.c
+++ b/drivers/tty/vt/keyboard.c
@@ -1133,12 +1133,36 @@ static void kbd_propagate_led_state(unsigned int old_state,
 	}
 }
 
+/*
+ * Set the LEDs of the keyboard behind @handle, and only those: the LEDs of
+ * the other keyboards may be driven by someone else (a display server) and
+ * must not be reset to the VT state when this one is started.
+ */
 static int kbd_update_leds_helper(struct input_handle *handle, void *data)
 {
 	unsigned int led_state = *(unsigned int *)data;
+	struct kbd_led_trigger *trigger;
+	struct led_classdev *led_cdev;
+	int i;
 
-	if (test_bit(EV_LED, handle->dev->evbit))
-		kbd_propagate_led_state(~led_state, led_state);
+	if (!test_bit(EV_LED, handle->dev->evbit))
+		return 0;
+
+	rcu_read_lock();
+	for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
+		trigger = &kbd_led_triggers[i];
+
+		list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
+					trig_list) {
+			if (led_cdev->dev->parent != &handle->dev->dev)
+				continue;
+
+			led_set_brightness(led_cdev,
+					   led_state & trigger->mask ?
+						LED_FULL : LED_OFF);
+		}
+	}
+	rcu_read_unlock();
 
 	return 0;
 }

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1

