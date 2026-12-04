Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377756;
	b=lONrgFlXfpFUUW+J4rHUmaMTY1H1pB6goIWGcCZsKeDS8elofjSP0wlKgpAmjOxVLzjj
	 VypDGT4fjBBkun+e71+eyxlf7b/AKAvPssO9vS+faCvON1sWI1KZX6qRxjVBvy74xMMyd
	 ePQe8ttsooQTgiKXS8CFI+h5BF0XDo6P//dNbjYHA/BO2f8m0ne0pI9Ni5JyWl/eJKJ0x
	 Bn+0CKLTcOLU3g/buRc+kKzSguxLBYTGEgbKs8EMA0Jw+PKtIR8NAzAALomhMqiwUrfcH
	 WweCSgxEYazET2FmWC13MRnKYsRIohlWiZoOhC8WFrt3IgqPhfaGaL//5kqyX5VHR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pkSqJh9v0Pj0MaNhMuNKG+VWOvo7tJVGmCE0WLrgchQ=;
	b=0UDNPv/rLrHXB9yYE6eqrvtshaTlrVg1LHnF10VX2l7jCUwvC6s92K96Xd96xR4Z9+qG
	 t8uUOyDT3FffLveb5t7sMLGkMMOXmHDPupHgR8xUo+WtFQzR6K7b/qSg677zDg4s1zqL8
	 0ZFY7QcxQgy252V2wd+lCkoposKslEWW7msvHZ72Bn8KlZHdCoteU3XMqF7MARGqzC0l2
	 P1xJ1icrMtooPhDQcP+0TmP+dNwVMTjtMhLbqIaV+CJ08SloCncnf9dwe4qY0ARS1+1BM
	 nhY1WXUknsGkXIjAiquTbKu8+o6Bx/urDhSA12mSLT+x+VAJCUuhC2+K3uxMQJ5WBog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpuHraXp;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4551D606A32D
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 09:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4551D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpuHraXp
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8451a619da7so553673a34.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 01:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377755; x=1796982555; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pkSqJh9v0Pj0MaNhMuNKG+VWOvo7tJVGmCE0WLrgchQ=;
        b=mpuHraXplfVT0RavYo/7LAuYXGcEmFBX3umd6JMPMvcX5UWHEoBopwmmKeWV2YYvaE
         sBQl9am/4ReaDrNmigarhdBQaUGtOa/0ii0B4l4BBXWIF4Y48b8y8BqvI04Eh08kfTMY
         DwN2WqxW+249zLQLyQX/SMnf64phULRBF5THikECFwWQV3xsRt+YQ5P427NPlJKId+uG
         J3HdH1y3x8z2XBPn+OcEzoVkgpBdsjGx5nsxSzEvRLzOtPqyBJ6EXNbpFlEfkRPKBRw/
         eJ2UaE9RscZohny7zH86VPPGmY0sYUQAXnpFUWA74BcM+G5SgzTSr0GcBWTKnLhzPFPq
         Iw5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377755; x=1796982555;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pkSqJh9v0Pj0MaNhMuNKG+VWOvo7tJVGmCE0WLrgchQ=;
        b=1MG4Tb/NvNaiHNkdnTA+6rXK2D2tXjpArAmEAr1NLcbclK/p8N2KwgHLh9YBg2Im8F
         AOUNjSxlucDBuYLmroCHDfdVs+YH+GdoA8Yylcm8LdE7GFd2de8a1ReVM37S1ftUyOYq
         pbgQtkHwi9f925zObaAz9Qt8db14RlzaEy1LQ1WOL+fL7sZ+dk38WKZ2H2rsayG8sVW0
         XjrFzESoqqddSmwZ72HxGTGzwpV0nHSZiPlC9s2kUD/CIJQXxCviHlS3n/IxUjrCL9fj
         Mr1NET6rhZukkZTAls8c4jaL3nEAscO5TjBF4k6Jx6/xXqltbSeibCCmmYUD2H/ZML+n
         lXrg==
X-Forwarded-Encrypted: i=1; AL+hErHElP2oQ/y3r/qCI1SXz5TgQu4hzz+BXJ3ljLYoiFUjx9pg1K9papztxfIp07Sdgg5WGzJc0NVUZ/4jhzs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q9kmGWKg4sdNqTHOUnLFrbXkFAq96yvDRmx8owiImLkt5XwU2
	80y08qhMeFN1ZV1A7WaHJNgBJKBP6JzdW3rFwdH72iVbIcU02rvYpD+K
X-Gm-Gg: AZFdTZdMyKHL7n5vc4sOD2E0WeON8na8JqRglGy+PbOcqXQyFkZgYrcjG7spnirdX5L
	RrxWTU2tYzdh8Avqfv0inSucvzSl6zOQGMJqd1u4wnzZsFPwhkNrS4tK0EO4pFTDih5TAIF7wYz
	uhCrINWqXRZaehYofyAVt6Juwxj4MeAF1/Hf16OPzu3uUtTc7Ueitu935Vn0VZxZ6AOzZGoHTD9
	UElvpGH88IIZbAXZtVoZh1bs25bgC/y1dA/jmkkBHTZAna3GguteyLasMn43JYP9jYqSx1LbnM+
	gclgVDA/RbKtKrh64hz3sYxjpPjR40Xf1xJSoAb2J/4sDhZZEt1QYOMDy1tHUSQa7PTeXnl3Fxs
	qDLuMUJA2zgoNu6NFJtzFIKa3UvqAOpKzviDCtdMHEUO3vGgc3GAIQB0XU8w4K8dED5M/fqiDkp
	dAUfQnn/j9ao0p7Wd/a51X0hSoCuyZZPyiSgjlKHr6Au/q8aJaH0ECwzElj1LCSJZeIX27AublE
	r2+GTg7Q2Gec/eUFgXH2IE9LqReC5ASWu07ykATnzt9MDnVRHSIYEjNpitPesOWcqlDyYAipQk+
	PKojVpCwwMTZrzm8hrXw3M+wUBB3VXrtQdxorfzvhcVDmuxmRRIkNuaIciLfsuqMVoXkxbTk7+8
	gb52ncp4eI0zppgNA9OYR6gjnqjlOYLBiflZfPjbEZOA8ujSY7oEoY9Y3nJ5uM4f+jz5eOZq+Xl
	+7zoJhGKFV12P0Qju+VQNjreM23US9TA9+dMJ/Z/ZtbGDmiVtsbFvw9sE=
X-Received: by 2002:a05:6830:2b28:b0:861:580a:e3d7 with SMTP id 46e09a7af769-863f89ab5b0mr1487491a34.14.1796377755300;
        Fri, 04 Dec 2026 01:49:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e6241sm1729837a34.4.2026.12.04.01.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:49:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:49:07 -0700
Subject: [PATCH v2] serial: 8250: clear RX trigger callbacks when removing
 a port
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
Message-Id: <20261204-submit-serial-8250-rxtrig-lifetime-v1-v2-1-86264f63cefa@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQQW6EMAxFr4KybkhgoDNl1XtULAKY4A4E6hjEa
 MTdmwxS95WSxbed7/fzFB4IwYsqeQqCDT3OLoj8LRHtYJwFiV3QItf5e6bzQvq1mZBlfGZGect
 LLWlnQitH7IFxArllsujNR6FzfTVQiuC1EPS4v/Z81acORt/QcjSPE43xIBsyrh1iifmhwpUOd
 o7tAT3P9Hhxblm0+S9SOJm8XrLmeutKrS/dp50Mjmk7T6I+TiaCnzV8AZ+gJxMTQJUMzIuvlLL
 I6R3IwZjOZNWyNsq3kxrRrbs6G3FGWQJ7H2KENMjkL0p9HL8YdyvJdAEAAA==
X-Change-ID: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

serial8250_unregister_port() removes the device supplied by a driver and
normally re-registers the persistent slot as an unknown legacy port. The
slot retains its RX trigger callbacks and sysfs attribute group, so the
replacement rx_trig_bytes attribute can still call the removed driver's
code. Reading or writing this attribute does not require opening the
port. Unloading the driver therefore leaves sysfs able to call into freed
module text.

Clear both callbacks after uart_remove_one_port() has drained the old
sysfs users and before registering the fallback port. Its RX trigger
attribute then uses the generic handlers, which reject a port without
FIFO capabilities.

Also copy the callbacks unconditionally during registration. A replacement
port without custom handlers must use the generic implementation instead
of inheriting callbacks from the previous owner of the slot.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Explain why access through sysfs does not require an open port.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-rxtrig-lifetime-v1-v1-1-731b78d5003d@gmail.com
---
 drivers/tty/serial/8250/8250_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 42319843cb5b..c638e10c43e2 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -830,10 +830,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.get_divisor = up->port.get_divisor;
 	if (up->port.set_divisor)
 		uart->port.set_divisor = up->port.set_divisor;
-	if (up->port.get_rxtrig)
-		uart->port.get_rxtrig = up->port.get_rxtrig;
-	if (up->port.set_rxtrig)
-		uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.get_rxtrig = up->port.get_rxtrig;
+	uart->port.set_rxtrig = up->port.set_rxtrig;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -953,6 +951,9 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	}
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

