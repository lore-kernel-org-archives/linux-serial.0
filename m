Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346423;
	b=UfLxFRnSbZOmPbS4MxT54N1LGddO/zKnE/CHWG04P3P0bCmylL9c3oXgGHKQZ/s867s8
	 RuBIdVrphMy91DTLVlAB7XRcP72PVwDngCMyfdKSCBmLTSjKb+j3rmH1VJeSNvy5LBHVZ
	 nncppGLDuZKPY2dZMhV2ivdwcB4DTCqdnsWV3+HIbffb/mmFatZ7VRNigJ8DWwJR+P+Du
	 KwP8TFVPeSice+37BN1qOkwh/5AnyeYEhuokqcOkg1rzwuyqyhLr2ujNUzVePVYBllRjS
	 GgznS/3zcJxwT3C9KcLKhjk30uMpoHC9vXpLoao/3yy5E1UB7/WTjAYSv9dwEhkaopg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
	b=mOEQWRdKOa/ackgV5EwxDcaBzHXDB/iqR0dYEgOkn3A4RvWSbvBptsF8UlKSJZbuhKtJ
	 MckGXBoAbIVg6DLx36pPWEmcup4vwUhRKnWAHfcU8qt8UDhYCd4AO3lQY8U7m9bvNlgtd
	 XTYI1rwim3VsXbvBnq8PZgKqSsPN1mrpVEXSGiC13s8WyXz+lyo9nR63syll1Au085EID
	 4wmMQr/zUWcA3uBNvWdsByhCrUart7STsT3BkGyxR43BEMU15pUB/QC9fpXSCYNxvBvyn
	 WPNK3NGLGqCjbBCWcON+k5nPvVO76pNF+jtgnDx8NgXisarlu8Kj7/WhWsjinxHSlCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=O8sEwUbp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6A1606A68A
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6A1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=O8sEwUbp
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff917a861so7792761fa.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 06:53:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346421; cv=none;
        d=google.com; s=arc-20260327;
        b=Cvu6RmRDzPjeWyafnOJ1t1MI/+cJeGYFZJd4QrJzTxSKP30LMSrNPcxbkUABm3vAlQ
         wuS5aljqDXQcAlh695m/vwRPgL7vSaQg94kpiRGt7M0Lwf2QXIQBKZU/oVBVP7AeHOp5
         0wcDfSNC1aiW6xCkws8Ig7AFIPHPEIDu1nVmh4ttLGBRa/BLzGhsQa6GFOY9Qg9fxmUx
         8HZnT1Kk2ReaCt2kNmzRbg2SGZVXa3F4eXQxGgJ7gBOmdvDO05CkXjsUnDdbx40yDlxm
         78srITiRN4AcCMpgB30pFC6gchIw3lT/GZKglLnMM+QyQx7s3sYgsRZT4hmWWoMz1o+F
         isUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        fh=TqB94R1khBsitoDCsGXdHMbD3rvPyztfh0KX2vqlfqg=;
        b=Ap8BTxziWruJvybxzrQh3c14QQol2Vwht6ViDpxfvxzCx7366flMCbez3rlow3I2Ft
         friOiwo3RqwiNUSF4rljWSVo8kNeDdf5IvRGJZspT8+zChbIRqeoezV7t2rhldf+0zqo
         6R4f9kJuWwxrbvcTRyhZRlAmT/mctYHTwvnMC/uetDfW68TqDCVQdQP2gh2tVbDTOyhd
         PXCZK/Nq664ifKURhAX4/oJaZb8Y5RM1qsfuSzs59pRC7dH667JFY/SVgJAkmdoidCN0
         jlARYg3C3Dmgx2Vv4jtZIYH/rrIkgECo7roL7klRu//m0KiuFqrSgt7J2uLyJMmtllDq
         pz8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797346421; x=1797951221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        b=O8sEwUbphvk4/2OIz2V3m3JQXdD4wWlSUzo+LUqRhTuZeOeo6HxeIZj111byYttelo
         FI/N0i5zlYoD96fPNEUAo7xsVgo5BRUSo1dHRpynz+384ARSZDGmF7nphjjy0FCMFz+U
         e2Tpa7Xe+1IzNSXMFGHesYw95PRe1x50Sv7SN9tN9IXAUXM3Z+Eq4PH6qZvLmpz/3dAp
         /z48SivXryPhJ78j9pVzlgqlrOmaRBcSu81w8M4rP29DnuVORbdlSSd+JT5h9QD+K8KK
         UYT4RUNC0E/Cydf+qXrIGQrQ8VotyXFj+lxVwHj0CFpr5VcFRby/dfbPCLcjC4kqojrn
         bxLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346421; x=1797951221;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        b=biggMSWPbvaSSRu+3KYUaA+c3CkrKWgXRrBfP8gyn/ybLn1vsttSv2+G5EiHXJrO0N
         4rptJ71oF9Y4ndJjx+Lk/81QreTXA1bya64LQt8qIWvKkvm9/FTOUfcaKph3+tZmhSNT
         7CR1JaFSzy42SxfRhZsUx0+9ukAiz/G/V2aPdPR3Y08Hyy+TFb1JqF84g+bBwPXYtqsx
         MhF/VJKWwthNuBgsQ2cwdrhIdw4ccwiWTtgMNnChPOhL+Lhc0/xSQ5f/QtWwfAK1rAKP
         zee1nqc7ScYMVecGcwZHISg8rYgoFIOswtNHlMxTRkSMNs6c5k6WK3wC+zhMehDGyvl3
         T91A==
X-Forwarded-Encrypted: i=1; AL+hErGegitvvnQlx+7dKfhyhcXhBZKjUGXTrVzlyn2IK1es1N0YjswkSuqwXwuIXSAucgtN0c4Q+kUuC8dWSFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfXKSMbGsrlgqmGcGN61Hki5gNIWNL7LddAscGWIddg9g3Qtsy
	9bfZtS6M8VMQDpqZdijxw3StdKTZGFM/Qr5PRLl5vkfvRNO3mZICvwvmdj/6zEUHrMZ2+X7BACM
	26fpTQq/u6edKoVWhZ0DhfsIIeSWdcHP2YLCSY7RRuw==
X-Gm-Gg: AZFdTZfz2kruezY5ptcWuqAe2UnBCuPdd8I+z+/DnIYxE9hDG7607FZTvFFcBw+akFn
	F5TW+fPJR3fZkRtHeH5V+hd1BWO0HLeAc/JJHzK9ilccI0dx/ogel+rtOtI2dc7ndWatO68XDga
	DI199SPX6ctDeRPWrl+Oe4BUs4+POZG6EDzXsqbaaqcTfvfYegBZB27QVGCFHPNqIEVmVtlIcqT
	99L4rzeQKXo72A4Qqn/2nfBAYiboMwQ2CC+BRfDSPinFHetEtxKVT8HHSiW4J9hWGCeO0BPAQ+T
	NLA12UZPpelR/pIw+VL0SeRZVPoqpf5kH1/SVPs+KAeydabY8ltw0L+cTBfh7jDvNK4YWi40qmX
	oIlNGKRi3jcbWsc9DuTa/yloL0e2Pmpu26LvXIaVBySmvtsNocRC3BYZumEGkFFjbR5z1cPeBce
	b4S3c=
X-Received: by 2002:a05:651c:1594:b0:3ac:fe79:5a6f with SMTP id
 38308e7fff4ca-3b871de8f8fmr9365591fa.3.1797346420427; Tue, 15 Dec 2026
 06:53:40 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zixun LI <admin@hifiphile.com>
Date: Tue, 15 Dec 2026 15:53:29 +0100
X-Gm-Features: Aa3M54qvjaFDBknjeAnRlWGu0iAmoIdY90I_Oi6Dvvndwj1eKR_VfCmjTTkpxzU
Message-ID: <CA+GyqeZdUb0DVrXG5EA_A7kEK49f2jf8emX3tv4oyR6SPF3RPQ@mail.gmail.com>
Subject: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

With CONFIG_INPUT_LEDS and CONFIG_LEDS_TRIGGERS enabled, kbd_start()
sets the lock LEDs of every keyboard to the lock state of the
foreground VT, not only the LEDs of the keyboard it is called for. The
input core calls it when a keyboard is opened, when it is uninhibited,
and when a process that grabbed it (EVIOCGRAB) releases it. So
connecting any keyboard, or ending a grab on any keyboard, rewrites the
LEDs of all the others.

This breaks the LEDs under a Wayland compositor. The compositor owns
the VT and drives the LEDs itself from its own keyboard state, which
usually differs from the VT's: NumLock is OFF on the VT by default but
often ON in the session. When kbd_start() runs, the other keyboards'
LEDs switch to the VT state, and the compositor does not write them
again because its own state has not changed. Those keyboards then show
NumLock OFF while NumLock is ON. Users press NumLock to "fix" the LED,
and that turns NumLock OFF. This happens often in practice: remote desktop
tools create a uinput keyboard per connection, and barcode scanner
applications grab and release their scanner.

Reproduced on Debian 13, kernel 6.12.121+deb13-amd64
(CONFIG_INPUT_LEDS=y, CONFIG_LEDS_TRIGGERS=y; every input*::numlock LED
has [kbd-numlock] as its active trigger), with KDE Plasma 6.3 (KWin,
Wayland). I have not run mainline; I read the code involved in
mainline 741be8d29b7e (after v7.4-rc7), and it is unchanged.

Reproduction 1: grab release, no compositor needed
--------------------------------------------------

Needs read/write access to two keyboards' event nodes (root or the
input group), python3-evdev, and the VT holding NumLock on:

  import evdev, fcntl, os, struct
  EVIOCGRAB = 0x40044590
  a, b = "/dev/input/eventA", "/dev/input/eventB"   # two keyboards
  def numl(p):
      return evdev.ecodes.LED_NUML in evdev.InputDevice(p).leds()
  def ev(t, c, v):
      return struct.pack("llHHi", 0, 0, t, c, v)
  fd = os.open(a, os.O_WRONLY)       # switch A's NumLock LED off
  os.write(fd, ev(17, 0, 0) + ev(0, 0, 0))   # EV_LED/LED_NUML, SYN
  print("A after writing off:", numl(a))
  d = evdev.InputDevice(b)           # grab and release B
  fcntl.ioctl(d.fd, EVIOCGRAB, 1)
  fcntl.ioctl(d.fd, EVIOCGRAB, 0)
  print("A after a grab release on B:", numl(a))

Output, with A a USB keyboard and B a uinput keyboard: A's LED stays
off (it stayed off for a second in another run) until B's grab is
released, and then follows the VT state:

  A after writing off: False
  A after a grab release on B: True

Same result with B a USB barcode scanner (HID keyboard), the case that
applications grabbing a scanner hit. Taking the grab leaves A's LED
alone; releasing it resets A's LED.

Reproduction 2: connecting a keyboard, under Wayland
----------------------------------------------------

1. Log in to a Wayland session whose compositor sets the keyboard LEDs
   (KWin here), with NumLock on in the session. The session's VT keeps
   the default NumLock off.

2. Connect another keyboard, or re-authorize one:

     # echo 0 > /sys/bus/usb/devices/<port>/authorized
     # echo 1 > /sys/bus/usb/devices/<port>/authorized

3. Read the LEDs:

     # grep . /sys/class/leds/input*::numlock/brightness

   The keyboard that appeared has NumLock lit (the compositor sets it).
   Every other keyboard's NumLock LED is off, while NumLock is on.

4. Switch NumLock on in the VTs (setleds -D +num < /dev/ttyN) and
   repeat step 2: every LED stays lit.

Output. The scanner is a USB HID keyboard and the RustDesk keyboard a
uinput device. The Logitech LED was already off from an earlier event:

  VT NumLock off, before:
    Newland Auto-ID DM13 USB KBW: 0
    Logitech USB Keyboard: 0
    RustDesk UInput Keyboard: 1
  after re-authorizing the scanner:
    Logitech USB Keyboard: 0
    RustDesk UInput Keyboard: 0
    Newland Auto-ID DM13 USB KBW: 1
  VT NumLock on (setleds -D +num), after re-authorizing the scanner:
    Logitech USB Keyboard: 1
    RustDesk UInput Keyboard: 1
    Newland Auto-ID DM13 USB KBW: 1

Analysis
--------

kbd_start() is the kbd handler's ->start(), which include/linux/input.h
describes as called "when device is open and ready to process events,
and also when device is uninhibited or when a process that "grabbed" a
device releases it". Its own comment speaks of one keyboard:

  /*
   * Start keyboard handler on the new keyboard by refreshing LED state to
   * match the rest of the system.
   */
  static void kbd_start(struct input_handle *handle)
  {
          tasklet_disable(&keyboard_tasklet);

          if (ledstate != -1U)
                  kbd_update_leds_helper(handle, &ledstate);

          tasklet_enable(&keyboard_tasklet);
  }

Without LED triggers, kbd_update_leds_helper() injects EV_LED into that
one handle. With CONFIG_INPUT_LEDS and CONFIG_LEDS_TRIGGERS, since
commit 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED
states"), it ignores the handle and fires the triggers:

  static int kbd_update_leds_helper(struct input_handle *handle, void *data)
  {
          unsigned int led_state = *(unsigned int *)data;

          if (test_bit(EV_LED, handle->dev->evbit))
                  kbd_propagate_led_state(~led_state, led_state);

          return 0;
  }

kbd_propagate_led_state(~state, state) treats every LED as changed and
calls led_trigger_event() on each kbd-* trigger. input-leds binds those
triggers to the LEDs of every keyboard by default, so the refresh meant
for one keyboard reaches all of them.

The compositor cannot easily correct it either: KWin, for one, writes
the LED state to a keyboard that appears and leaves the others alone,
since its own state has not changed.

Possible directions
-------------------

The refresh is still needed for the one keyboard: after a grab is
released, its LEDs may have missed trigger updates made during the
grab. Two ways to keep it to that keyboard:

- Inject EV_LED into the handle only, as the build without triggers
  does. Simple, but it also overrides an LED that the user has moved to
  another trigger, or to none, through sysfs.

- Refresh only those LEDs of the handle's device that are still
  attached to a kbd-* trigger. This respects sysfs choices, but
  kbd_start() would need to reach the device's LED class devices.

Workarounds until then:

- Give the VTs the session's lock state: setleds -D +num < /dev/ttyN
  for each VT. Tested here; every LED stays in step.

- Detach the triggers: echo none > /sys/class/leds/inputN::numlock/trigger.
  Not tested. From led-triggers.c, removing a trigger also switches the
  LED off, so it stays off until the compositor next writes it.

Thanks,
Zixun LI
