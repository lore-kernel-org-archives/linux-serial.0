Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487503;
	b=NkWv6wikKrocTljZe6OjmjyfLEpIc83zkU/LyjMK0Cye5AsohZuagC2l5AZwoWa/+lj8
	 DBjkCsDIr9St5xf6cfybn9QaAlr57GEPCI0YB/2zzmgLLhPjRM5HNAs6rAFwuV70xwd/z
	 Wb0IBS4y+tC3YmlVo3zwzisS9FXhgO5VaUMM+pWUXp3ozeCRrFta+d02p8nfdthQWu/6x
	 GedVJNglxO/3nHZ3ppDB+QWSV2fow1JyhoRsTWtFj+NG/ynpCc2IcBTmN31mVb5y8t6uF
	 E0uBQwvvw1M6lWaSWvl0VpL2fTLx9OIkVA3XyYLUGpzbq46TsFFuI5tuS4mEpZRgmhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=QGuXZ5gh3qLh7ZRRDNloOvuWwXU6l4xssGLFTSY/dbo=;
	b=4EyTwcmQAjCWjlhVhPIAWJGNmY6XSIL2i3k1uI3mZ8ct/Ot0pjqcF0DYsLRdscQGjAlJ
	 Q2YfBitOl7ZJzAkW0bFFtvxZCjq+KxZZrnSX4CCx1HpME9Pu+q/J0rQtBy97i1W2/SFfU
	 w+JVBHDLvJbW/mvsOTT+SXDXEhmXvfHO2KWDPEcJrXxCbsiofbEItVwrYSIr5RFCfA6JP
	 f8toAzqWRrj9UhtgsF+4LY2vaa+ZxGmLlZgTP02Ggg0th31qzUzgVFqcwgUl9egr5KNo/
	 w8SYOZNTfJcCUrrvHJCBBA02JHQpZiSc4wewdd9X+/8HjGsCPNU9pSbHEj3K/utk6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaTKSHhP;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80518606A322
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 06:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80518606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaTKSHhP
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so1007266eec.0
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 22:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487501; x=1798092301; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGuXZ5gh3qLh7ZRRDNloOvuWwXU6l4xssGLFTSY/dbo=;
        b=EaTKSHhPQZl7OKiZhxABiJsOxyBq5A+J7imkfCNiks6osgCDbH5ylgjzf7nVulIxH4
         pfiR701E+lwy6CtD5ZFnGWwBN+xtqxe7EMxNLxwZQgacZSaJAGQ1gIlh7blgngjZbRgI
         o42dfpmQ/Qp/oJy4ixjNuLDAlERJX8KHOiYKd10epRo8QmO3QA47SpxnPebYg1wjNGnT
         8N7lbNc5C6ot1zFVpO+qfpi+hvQAwaRS0YOsPnv+tXtgjMDDQtPUoKsS+iFhKMh0698E
         JdXlJUWvXxAM0H1DvcU1x3QjQCjox/fz5YrA+n0W4oSxx2aQMTDHJklS/RGgzmLT4uOI
         Ga4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487501; x=1798092301;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QGuXZ5gh3qLh7ZRRDNloOvuWwXU6l4xssGLFTSY/dbo=;
        b=bEglwJeJiO2r+Ezy82slWWw1nIj9IDPDf5EsMELcQSEDmqhU8cD9SBjWvBbAlALibd
         SAFvOUSoQ/GDg1NxjiwdFEyQOoiJWqHAWwrWjnZdcNbvUQJXj5T0aWq2HqVK0lIzdPK5
         XCFmPmAhhA9cwwIAMd2xQfQnQh99r2YU2WrNsLGeT7aIDc4L/5g0nDdtYJpY52DEok5q
         5BWRWVgt1QuoJv7XZqWdqwMPPLoHDQQjZFSDC3urm0WY6Ag4tjfS9VAb+NxzbzM3x09a
         Jz8m6GddBFEpfiGv7vt+sLx1GrdOYU+V/0bs4521nFGRCiVcb47d2kxuHOwdFjYWk0Mw
         Sqtg==
X-Forwarded-Encrypted: i=1; AL+hErFUBORq8HROt+YuxBmmgnUrouM3HpxS+MgcdnHNeYEToGQuWpm7r/8HSZa5FdZK9zsVRhf+kA0iM8lS668=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUAzDPxchDHltNUXz4ORjHhiMqImvnV5nrbG3Rye1Lt8Y47eXG
	xRiIRK43lIlulolbBc/3gCVE6YpTg0mfzUNCGom1aUj8jk1Eg0CUJtcb
X-Gm-Gg: AZFdTZf+F3cNE0CXkdKrIr9kSuQDEAChyCtlmgtQwudrsRiGYhNBhuhnr+cyPcdTGEE
	FFDfra7EgU3pQqZzGkN+MN6HQa4fpPLPXAZfJkVWAKxboRk9rQf0QKNXlFSueK8sFYnLgdP/8tn
	ctgt13gaCUeUI8bynBmgh8P6t9LrycY8NIsmSOWI2LVo0dUrkrxdTkM6SxnS776CIZgj7sKpF2m
	ZRBrSfajJGoa4nVg4I7l847v+fcJ4jxOXFmVtpwpnqrJJTawqvA1KJ7+zcGVpHINoVYoBbJVkIE
	7K9aOrBM6PS72OBcNC/oh/T8N7NgiPECSg3DTUizYTrL5kD/WBJffeQhRNKqj33qiRi/KZza7zn
	Mobsqa0oWdhhTcEhPN8n7gyHFnTicrX9P6z+qPgFx2NlyxX8vjmZF81rlYxKm4/oqzaLu5PS2Q1
	xhHTt0a7rOvsMVCk4jft/IMyzZp+QJgpvYFv8JewbTFvKiiwAJEpy+f7hRlYVInlaPYZU3fci2G
	Wlv5lwEXmvSIHo6SVA3/dn7VP9LZab0HewypgPIIC6w02fsuR82rKGHrjb5EXsXTMk44whGeRao
	rjEiR+VkaX6ttm3Qz0geozPcqgr3BuJ5Bfua1qaYa2ioRQyfy7OcCQlcp0xHjR7l3QPmZ0MbDFX
	Cj1bKryrYh7WEmpE=
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id 5a478bee46e88-38a72632852mr943490eec.28.1797487501318;
        Wed, 16 Dec 2026 22:05:01 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:aebb:3d9a:cefc:f825])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm16864354eec.28.2026.12.16.22.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:05:00 -0800 (PST)
Date: Wed, 16 Dec 2026 22:05:00 -0800
Message-ID: <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
In-Reply-To: <ayLBOfO01IvIcyfv@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com> <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Wed, Dec 16, 2026 at 08:55:31AM -0800, Dmitry Torokhov wrote:
> What we might need however is to suppress setting LED state when in
> K_OFF mode so we do not disturb other parties.

I put together a patch below following this approach instead of scoping
kbd_start() to a single device.

On a regular console the VT owns every ungrabbed keyboard and they are
expected to share one LED state. Once a display server switches the
foreground VT to K_OFF, the VT is no longer driving input and should
not be pushing its stale LED state out when a keyboard connects, is
uninhibited, or has a grab released.

Scoping kbd_start() alone still lets kbd_start() and
kbd_led_trigger_activate() reset the connected or ungrabbed keyboard
back to the stale VT state. Skipping those updates in K_OFF leaves both
the other keyboards and the started one alone, with or without LED
triggers. When the foreground VT leaves K_OFF we schedule a forced
refresh so that the LEDs catch up with the VT state. It also stays
inside drivers/tty/vt/keyboard.c instead of poking at LED trigger
internals or adding a new helper in drivers/leds/.

I kept kbd_bh() active in K_OFF so that explicit KDSETLED/KDSKBLED
ioctls, DECLL, console start/stop, and VT switches keep working as
before. Your standalone test without K_OFF will still reset the
ungrabbed keyboard because the VT owns it there; scoping kbd_start() on
non-K_OFF consoles can be handled separately.

I only compile-tested this with CONFIG_INPUT_LEDS and
CONFIG_LEDS_TRIGGERS enabled. Zixun, could you please give the patch
below a spin under Wayland and Xorg and let me know how it goes?

Thanks.

-- 
Dmitry

-- >8 --
Subject: [PATCH] vt: keyboard: do not update LEDs on start in K_OFF mode

When a display server owns the foreground VT and places it in K_OFF
mode, it drives keyboard LEDs directly through evdev, leaving the VT's
own LED state unchanged. Connecting, uninhibiting, or releasing an
EVIOCGRAB on a keyboard invokes kbd_start(), and
kbd_led_trigger_activate() on connect when triggers are enabled,
pushing the stale VT LED state back out. With triggers enabled,
kbd_start() broadcasts to all VT keyboard triggers and overwrites the
LEDs on every other ungrabbed keyboard.

Skip pushing VT LED state in kbd_start() and kbd_led_trigger_activate()
while the foreground VT is in K_OFF mode, and schedule a forced LED
refresh whenever the foreground VT leaves K_OFF mode so hardware LEDs
are resynchronized with the VT state. Leave kbd_bh() active in K_OFF
mode so explicit KDSETLED/KDSKBLED ioctls, DECLL, console start/stop,
and VT switches continue working. Scoping kbd_start() to a single
keyboard on non-K_OFF consoles, to avoid unnecessary broadcasts and
match the non-trigger path, can be addressed separately.

Serialize updates and clearing of vt_switch under led_lock to eliminate
the unsynchronized data race now that callers without console_lock can
also trigger a forced refresh. Hold the inverted old state in a local
variable in kbd_bh() instead of temporarily writing it into global
ledstate so lockless KDGETLED readers do not observe a transient
inverted value. Because kbd_event_lock cannot be held across LED
updates without inverting lock order, a narrow window remains when
entering K_OFF where an in-flight caller can still push LEDs after
KDSKBMODE returns, matching an already-scheduled keyboard_tasklet.

Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
Reported-by: Zixun LI <admin@hifiphile.com>
Link: https://lore.kernel.org/r/CA+GyqeZdUb0DVrXG5EA_A7kEK49f2jf8emX3tv4oyR6SPF3RPQ@mail.gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/tty/vt/keyboard.c | 71 +++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 17 deletions(-)

diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
index 51d6d42519cf..e95a20443ac3 100644
--- a/drivers/tty/vt/keyboard.c
+++ b/drivers/tty/vt/keyboard.c
@@ -399,6 +399,32 @@ static void set_leds(void)
 	tasklet_schedule(&keyboard_tasklet);
 }
 
+static void kbd_refresh_leds(void)
+{
+	guard(spinlock_irqsave)(&led_lock);
+	vt_switch = true;
+	set_leds();
+}
+
+/*
+ * kbdmode is a bitfield sharing a byte with modeflags, so it is read
+ * under kbd_event_lock. kbd_event_lock cannot be held across the
+ * caller's LED update because kbd_event() acquires kbd_event_lock
+ * under dev->event_lock while LED updates acquire dev->event_lock.
+ *
+ * Callers disable keyboard_tasklet, so a stale "true" result while
+ * leaving K_OFF or switching VTs is followed by a forced kbd_bh()
+ * refresh. A narrow window remains when entering K_OFF where an
+ * in-flight caller that already observed a non-K_OFF mode can still
+ * push LEDs after KDSKBMODE returns, matching the existing behavior
+ * of an already-scheduled keyboard_tasklet.
+ */
+static bool kbd_is_off(void)
+{
+	guard(spinlock_irqsave)(&kbd_event_lock);
+	return kbd_table[fg_console].kbdmode == VC_OFF;
+}
+
 /*
  * Called after returning from RAW mode or when changing consoles - recompute
  * shift_down[] and shift_state from key_down[] maybe called when keymap is
@@ -435,8 +461,7 @@ void vt_set_leds_compute_shiftstate(void)
 	 * Ensure that after the switch is completed, the state of the
 	 * keyboard LED is consistent with the state of the keyboard lock.
 	 */
-	vt_switch = true;
-	set_leds();
+	kbd_refresh_leds();
 
 	guard(spinlock_irqsave)(&kbd_event_lock);
 	do_compute_shiftstate();
@@ -1082,7 +1107,7 @@ static int kbd_led_trigger_activate(struct led_classdev *cdev)
 		container_of(cdev->trigger, struct kbd_led_trigger, trigger);
 
 	tasklet_disable(&keyboard_tasklet);
-	if (ledstate != -1U)
+	if (ledstate != -1U && !kbd_is_off())
 		led_set_brightness(cdev, ledstate & trigger->mask ? LED_FULL : LED_OFF);
 	tasklet_enable(&keyboard_tasklet);
 
@@ -1294,19 +1319,17 @@ void vt_kbd_con_stop(unsigned int console)
 static void kbd_bh(struct tasklet_struct *unused)
 {
 	unsigned int leds;
+	unsigned int old_state;
 
 	scoped_guard(spinlock_irqsave, &led_lock) {
 		leds = getleds();
 		leds |= (unsigned int)kbd->lockstate << 8;
-	}
-
-	if (vt_switch) {
-		ledstate = ~leds;
+		old_state = vt_switch ? ~leds : ledstate;
 		vt_switch = false;
 	}
 
-	if (leds != ledstate) {
-		kbd_propagate_led_state(ledstate, leds);
+	if (leds != old_state) {
+		kbd_propagate_led_state(old_state, leds);
 		ledstate = leds;
 	}
 }
@@ -1671,7 +1694,7 @@ static void kbd_start(struct input_handle *handle)
 {
 	tasklet_disable(&keyboard_tasklet);
 
-	if (ledstate != -1U)
+	if (ledstate != -1U && !kbd_is_off())
 		kbd_update_leds_helper(handle, &ledstate);
 
 	tasklet_enable(&keyboard_tasklet);
@@ -1883,29 +1906,37 @@ int vt_do_diacrit(unsigned int cmd, void __user *udp, int perm)
 int vt_do_kdskbmode(unsigned int console, unsigned int arg)
 {
 	struct kbd_struct *kb = &kbd_table[console];
+	unsigned char old_mode;
 
 	guard(spinlock_irqsave)(&kbd_event_lock);
-	switch(arg) {
+	old_mode = kb->kbdmode;
+
+	switch (arg) {
 	case K_RAW:
 		kb->kbdmode = VC_RAW;
-		return 0;
+		break;
 	case K_MEDIUMRAW:
 		kb->kbdmode = VC_MEDIUMRAW;
-		return 0;
+		break;
 	case K_XLATE:
 		kb->kbdmode = VC_XLATE;
 		do_compute_shiftstate();
-		return 0;
+		break;
 	case K_UNICODE:
 		kb->kbdmode = VC_UNICODE;
 		do_compute_shiftstate();
-		return 0;
+		break;
 	case K_OFF:
 		kb->kbdmode = VC_OFF;
-		return 0;
+		break;
 	default:
 		return -EINVAL;
 	}
+
+	if (old_mode == VC_OFF && arg != K_OFF && console == fg_console)
+		kbd_refresh_leds();
+
+	return 0;
 }
 
 /**
@@ -2207,8 +2238,14 @@ int vt_do_kdgkbmeta(unsigned int console)
  */
 void vt_reset_unicode(unsigned int console)
 {
+	struct kbd_struct *kb = &kbd_table[console];
+
 	guard(spinlock_irqsave)(&kbd_event_lock);
-	kbd_table[console].kbdmode = default_utf8 ? VC_UNICODE : VC_XLATE;
+
+	if (kb->kbdmode == VC_OFF && console == fg_console)
+		kbd_refresh_leds();
+
+	kb->kbdmode = default_utf8 ? VC_UNICODE : VC_XLATE;
 }
 
 /**
