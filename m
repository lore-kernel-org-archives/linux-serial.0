Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791130;
	b=tRPM9usHXF6y2npw5lEhJbA/OFyIPwkROvKBUfrTNOBxYm9c0rLuddzWtxWlRbQqNfq6
	 GlCcsUI4+AUxmZPDg7lcCFysu/NJwWfR9qgUYsmRQJ6LirbP0uQKXr0MmCdWB9fn4OPE5
	 mnVbelJjWQ1CTLp6kEwl4nKJaH+AL6I9ItKhAZc0Qm293fLQkuWvyfM9lQEB1u9vobDbw
	 QAOSPEQ6ks1H6jp2HuskeG30fcsSR9Z2CJgF1FRMOgAYGoumi8IqtAE2A8Komybl3FC1P
	 KOlUGlm7jFgaoa3VGm9cwIhcX6Iv8gzTQuO1QLtyVnH08vdWD3kETgPBsB29ohT+yWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6MlsMvrSRJNlYa401O/zcdBPnJiJ6mwTkMJcXbV/1wg=;
	b=MWzT0U03ThN2uwfER4m/D+DgR15MwxS5mG2K5MkWH5ok8Hm4X8axfAQnnU1smquZONsW
	 qIBqx6tuvBerlhCyUG2FdwnVVj7XfbIuCzsVmqzH+bE32mmmukekNUUoqTlXvSnbcAKd4
	 jYrHd4NeqSf8FWZ4/OUsgw5zjUcQ6lV/KZ5ebzQJQoTZk8hF1Y3PjzsOplX+nrKfeUc04
	 rC/cKZB0XTyJAuOsUhWnfEdad8squ1cq13QKmlEbnya1WfMDMQOg1Gn9pK9NPudtZeD6n
	 qhDoJpZA0SukBH1YnRwamvo9eYeftwNyhKUWw4rxg0dDjTMKA7nIJPpLmLd47GFu+4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOSUG3cl;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B7F606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B7F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOSUG3cl
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efce28383aso211011f8f.1
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791128; x=1798395928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6MlsMvrSRJNlYa401O/zcdBPnJiJ6mwTkMJcXbV/1wg=;
        b=fOSUG3cl35fePT8IkqDEjNceFuHN9U3iCpJF99yKP7CyjR7wTL7EWo+ZpXyUcYs68m
         tbD2XXFfHH/cZ4/Wm8zIW/cg0AdITnsc/sMK2etFVdMTWfJJyR/iT0UUCdqvjAQ4JsSo
         SDHHGiVGFVDwMc0tez6jEftQl5E2gYG+l0DQynlI5dldvD+b24n8e8Xiro8bFbsr+10k
         ESw2S3Yjty2p1zsu8vG+dlb8mQdj5pFbQhkYYSIxZ9BDr5+0AeqwWwyJ1acOReBLK9zs
         o6rbUh49ckAN25i60EvmuoPrWFDbfymwMaHPJWfkwR/KwS3FNv2qCZOV3TCF4tbIfOdk
         B2pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791128; x=1798395928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6MlsMvrSRJNlYa401O/zcdBPnJiJ6mwTkMJcXbV/1wg=;
        b=tohUrpY2yWu/HhKmfabcpL2yaYh8zVi6RtmexdB0qMZuVnmkwA5/sznd9Ktk3jMr84
         Oce+rZDNQNpocK0VwfQfccorCwNuV6txbgKawB/wGh+7sDHKA4TXkCZQBKwfq5qQD6DT
         0EehpbQAFw3Oq/XKo/Kg2/L9Drz3RACeLW43f127Xri1VSVDB294it7+VHIAPCsE0tO9
         k9SwTtHo2LURLkCa08TT36L2BPmH0Xh+r3DNMT86N02I5bswWSVUF7ccZyxrksMIOI5v
         w9QO9ImmAhn/hjH52w9Heo4c5QTRGbSHRYF4tpgajZi4cFtL6XBBEYqbolerpF6LzDW0
         WIZw==
X-Gm-Message-State: AB4q+uF2NGkGReB+K9ooYIQIul8BkYvEyPNUosDb3D26rf2vAqI0aPA/
	CKEqtieFRAi5df9KVGZLAVeQlSBwJuY6d0wu7izPDDV9Ic1YxmsHfaCR
X-Gm-Gg: AZFdTZeVURbuza+aUBuPv7VmWXmzLxmFGp12d26ESBBkgpfWY9EXPWw7iJqL15MEISx
	9Fev0AahCwAsWVvQD4qcQRbE6RWW1Ek6YnRaQJqCcGZWqT4mkZs2YO2grk0w5StT6KLPSM0wZPQ
	ZtGFsuw1n/A/UZ8Yrohqo81PLkrzUb8HjSMFsfp1dowbLP5gb1RcY5LAG6omWpr/3yvHCyVbVQz
	r7ZFY7W6F5yVRe7ZfMdpC/N38+QDtJsSYMdyNe94zMKJ5zG8q19y5Ays2Bip5sobaU9RX9dTPXn
	MTl+nl2Nc/KxKCEMBxMOA3SXsayVkyxUhAt3As8fZi4HHKbJjfn8AV2MK7St4lJC9g4hnipkhdF
	d6QMMfXOj9M7rmk3pvtxlqqZDFH0PxLVdLncsU8wMcn96Cev0Rmkn9V+JlFR+iwPx6Z36akAf7w
	KxPZlbNDtiZEUPmPcUDinhO81gpuMfjM4mGeNOetVk4ZXFN1x61UP2jMUFxotuRsoM2al9zAVjQ
	lAYVQSNsSNMWFO2U2QWsoxWW8CzX6R3rxQIBOxqmRV5XAL/pXqOPX8HE+uzWqXw97HMk9WkZ8Sc
	+6SqdIYInw3lc0bumc6Sn1/EFVkS6zD6PSyFpbIPR1tDtfiyvg==
X-Received: by 2002:a05:600c:638f:b0:4bd:b9c9:535 with SMTP id 5b1f17b1804b1-4bdb9c90a23mr41842245e9.35.1797791128009;
        Sun, 20 Dec 2026 10:25:28 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:25:27 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 0/4] serial: touch watchdogs in nbcon write_atomic()
Date: Sun, 20 Dec 2026 21:24:14 +0300
Message-ID: <20261220182422.29287-1-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In emergency context (such as WARN()), nbcon flushes pending records
synchronously via ->write_atomic() with preemption disabled and IRQs
potentially masked for the entire backlog. On slow serial consoles,
busy-waiting for each character while flushing a large backlog can
outlast the hard lockup threshold and trigger a false lockup report
or panic.

Commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs in
write_atomic()") addressed this for pl011 by calling
touch_nmi_watchdog() at the end of write_atomic(), matching 8250.
Extend the same fix to the remaining serial drivers that implement
nbcon ->write_atomic(): imx, qcom-geni, tegra-utc, and sifive.

Compile-tested only with W=1 for arm64 (imx, qcom_geni_serial,
tegra-utc) and riscv (sifive).


Bramuel Barack (4):
  serial: imx: touch the watchdogs in write_atomic()
  serial: qcom-geni: touch the watchdogs in write_atomic()
  serial: tegra-utc: touch the watchdogs in write_atomic()
  serial: sifive: touch the watchdogs in write_atomic()

 drivers/tty/serial/imx.c              | 3 +++
 drivers/tty/serial/qcom_geni_serial.c | 3 +++
 drivers/tty/serial/sifive.c           | 3 +++
 drivers/tty/serial/tegra-utc.c        | 3 +++
 4 files changed, 12 insertions(+)


base-commit: 872dff658024d3f51937dc9936755a66aac1237d
-- 
2.56.1

