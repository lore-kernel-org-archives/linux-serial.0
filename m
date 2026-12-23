Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996741;
	b=1O0CUvjpz+l189ON7affK26nfJ990fHTW6GM5WzFsWjLDKqb2DukEOWMGyyF1ZVgVXf+
	 IBawB+ElWpZd57Wg43yGwI/5KCajyTDBiL3+ImFTQNUZFbKP6HgVT+xRjOakOogEYF9ay
	 OusWAc6tLEobqxhBCey1V5HeRJg+khPK3bRt51kx8Miz7zpNTMxewcM2cJ2XE9s8F3Did
	 FdMXsL5LYy31gib12KqKfUNyDYpZ/mhMFNu21f0+EwnpQBuK469OUgGhW8O6Wps5N39s3
	 y57tnPq3Ef9chWZ9brBKBldaB6odwx1cOnqsz7wLnSo5WyE63ljgo45T8DzP+aODzqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OCcfl+ucjNubNBBg3mPnWAzvbFjq8TO40nd+L2W8N1M=;
	b=BIP+z0df8+CQppQvUrVvImqIxStjZmxI+BBRBmudkZw7PKLoADjdQLn6yAVESt0P/DPh
	 vO3IFjdRdQuLCEXwLyTe5iDpCvFruZpsQ1L9gJ+nJJHMkNUsReWEwdzHduwn3D5Ciyo8R
	 Sc/AT4NobHUB/YM+pbfFsE44JMbGTvlf8b+VfXtqtpBPUSByrz8PT0+BrQUANr43OynNP
	 x76+V6Ks6APqAKEnJK/UWUNwk5bhTkh3v8heWBRtp7x8NU/znfC+CW+hh8VXKFMOrV1lw
	 A9PAchTVOEYxVhnQeHJybKBI9XDJRNKZYsVT6Ygh3kRvI7Na5ZGLtZ1OyVnXFcRu4Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N98hAmUS;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8A060A3816
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8A060A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N98hAmUS
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-865be8e64d5so915076a34.0
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996740; x=1798601540; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCcfl+ucjNubNBBg3mPnWAzvbFjq8TO40nd+L2W8N1M=;
        b=N98hAmUSah0MOnH2rS4O7WetvEgx4OlcImcCB7fDOj7y8hOZtUxWw+V8ZpsRlkyCfs
         7zVv23mY2qM8OaJmJlw4EPxrP1MvrqJcQgpUad/9P5HXw8ByxoRXd4Pe+dJiKHrtnEJA
         LRMY/Hcf0B4n95gojxXdRrq4ye9MaQMYEITgJQ0fYN1RhPeFjBF1yZpzbjXpF6TFTl+j
         zs0/oZZBFYQgto/vcQSP7tZYBYd8hQ7QsFIg5nWfG0ko3STVmakaeWDdVz94kcKRq3/9
         GVJMijRBwm9R2x06chxPRAMAMcZQC4LtbmkGW8hfUBiFlCCC0QLferszPPiwbZuCN46i
         MtxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996740; x=1798601540;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCcfl+ucjNubNBBg3mPnWAzvbFjq8TO40nd+L2W8N1M=;
        b=BI3KkTb6FA6TyzbtUrasuLXM1oy65WMEoEkAguHo47l5dLOfkEo8GDfxU9gHQ3M1Y4
         Vo+gDz0auiGs1KGZUXA0calvEBOFOnJvYvResnvaMGMGM+H2FsYavV5lCgU6KK7BEpCo
         f9oxBGZR6RXO+m9ZBSMZIqvCj3X3LJ2UYsuvu+v9lKBwvXqKdgIgGtKtTv7s037FrVXR
         G/DByMBUJu1I9mJKWKVTFkJM0zV7g2T02WysQlz/49a4mzCInanxizQidwXE0jCXzoSe
         VLK+wNb+SKS3dXj2YWI1mdZ98DIOQ6AVVL84GEmTmuDXyYRQYzkIeIX0TT4qr11+ldpa
         mowQ==
X-Gm-Message-State: AB4q+uFDmwLG7YIGjWgl+q3MHfD1xXV3C9miHtE5n6YZlkMi8M+xOvg/
	/cK3/Ua1+mO0gj6FOmrLslny14oLo9mjTFOZeZZ4/QT84qXZEA196fwo
X-Gm-Gg: AZFdTZc//vzRy19NCStPuB414/eMcJTqjggnC8jQROK998ebcCxSHoBSDA/yOQIntr0
	so6rOM5fVRtcFOU7NJfPpAElUUfpivUW8ddMwSdZ6rKqFPBAhkeeFLwCiet8OdStki6WwklnvfL
	cg5/KJ2DD0oTEu5+3avSmKLSMJOXa4YW3hmmUGwD4AMWrUt2Y4ZrWfMsLaSpAXL9PHo+9ckm5vX
	7mqmqco8zDAIzI6SQcv9qMvuyPgK1V8jZHwxPMguiojlgWiE7vn/Lz0hhgW4UqhVTQaD5nzdI/q
	jUXauQxnqqLAEqN8atvZa/SAPB/WdS5ectybLm7oMR+0KQhRzDU2QbqUT8lRddp412GlgexyMBP
	Uwuf3aaImg+7HtSbs+b5SBmgXyKTgyZAmBNBpuAwmotKhYFRdO9ZyuZ867cHfM/CnVTRSGmdPql
	KUvxu+9pDovkq0YDY2qu5dkC35dClpOvuTQnJyx0653ImljC38oq2+ovs3hF+oUCGgjdkuCT6dZ
	eby3wDlTCmJMN98Aq05d/O7vilQwUuJ9Ub48VIXy3vJAoIP3mnr8h1yIB5kJ0fKYNzTPxDfbdC9
	LQrg2IUbO5fKyW3IFRtYi1FU9MOCOtqahXKih3bcOMzWyK1UOa9+qBwbyRgxdaTbPzDAPyquXoL
	2wioISEwah0DhBZOAmIlSoH/ZrFjT7ah4t8e5K1bL+1OjgFPg2L9D26esubjcIFBiQKzAEepTFn
	lGLcLh04d8KCXHc5RYep9Uh+/dpqq8lvRD7u+7kTJGe+RYZB+R1enwhn9+ZJr3R2aW9DRlLAOHJ
	DZjI7pNcAyXTGkfJnjDc6FF
X-Received: by 2002:a05:6830:925:b0:866:6be3:9d08 with SMTP id 46e09a7af769-8668405b124mr3333152a34.27.1797996739731;
        Tue, 22 Dec 2026 19:32:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:51 -0700
Subject: [PATCH v19 09/26] serial: zs: serialize modem status updates with
 the port lock
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-9-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>
X-Mailer: b4 0.17-dev

Calling uart_handle_cts_change() without the port lock lets a modem
status interrupt race with writes and termios changes and restart TX
using stale flow-control state.

Snapshot the changed modem levels under the SCC lock, release it and
report DCD/CTS changes under the UART port lock.

Fixes: 8b4a40809e53 ("zs: move to the serial subsystem")
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/zs.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/zs.c b/drivers/tty/serial/zs.c
index 8f92b4129a38..7ac694a3ae50 100644
--- a/drivers/tty/serial/zs.c
+++ b/drivers/tty/serial/zs.c
@@ -647,7 +647,7 @@ static void zs_status_handle(struct zs_port *zport, struct zs_port *zport_a)
 {
 	struct uart_port *uport = &zport->port;
 	struct zs_scc *scc = zport->scc;
-	unsigned int delta;
+	unsigned int delta, mctrl;
 	u8 status, brk;
 
 	spin_lock(&scc->zlock);
@@ -668,23 +668,23 @@ static void zs_status_handle(struct zs_port *zport, struct zs_port *zport_a)
 		zport->brk = brk;
 	}
 
-	if (zport != zport_a) {
-		delta = zs_raw_xor_mctrl(zport);
+	delta = zport != zport_a ? zs_raw_xor_mctrl(zport) : 0;
+	if (delta) {
+		mctrl = zport->mctrl;
 		spin_unlock(&scc->zlock);
 
-		if (delta & TIOCM_CTS)
-			uart_handle_cts_change(uport,
-					       zport->mctrl & TIOCM_CTS);
-		if (delta & TIOCM_CAR)
-			uart_handle_dcd_change(uport,
-					       zport->mctrl & TIOCM_CAR);
-		if (delta & TIOCM_RNG)
-			uport->icount.rng++;
-		if (delta & TIOCM_DSR)
-			uport->icount.dsr++;
-
-		if (delta)
-			wake_up_interruptible(&uport->state->port.delta_msr_wait);
+		scoped_guard(uart_port_lock, uport) {
+			if (delta & TIOCM_CTS)
+				uart_handle_cts_change(uport, mctrl & TIOCM_CTS);
+			if (delta & TIOCM_CAR)
+				uart_handle_dcd_change(uport, mctrl & TIOCM_CAR);
+			if (delta & TIOCM_RNG)
+				uport->icount.rng++;
+			if (delta & TIOCM_DSR)
+				uport->icount.dsr++;
+		}
+
+		wake_up_interruptible(&uport->state->port.delta_msr_wait);
 
 		spin_lock(&scc->zlock);
 	}

-- 
2.53.0

