Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112983;
	b=DNDyXlKOwrS/1NmiJ90BvwLZ+E5Qvd50r+feLTicOkEtL2oJR7Nj3KssaXhXusMdFPdt
	 UeDPs2J/yly4/cIJu6kOB6dlOgRcB19ehU87e/2AGwa6I6RizwHTT81mxWJe2kiLx+iqq
	 tEo5D5D5+V0mCv3BoziWDfxLhqAZpPbhkA61kE9WxEOybwUAPIKZe8fBTSur1oulrtd0a
	 71t9khIjNCmP5wJ57RvcbtAKyXb0cO9u7y064u0MK7mLmyB5scTRSgJR31J22V9jS0BJa
	 VGL9x/4kgQT5Lqyq6i0xY3ZbATDlmIMkH+jMtyEF2uijFwepom3IlAH1kJP6Br5s7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
	b=wJLJj5OhX7Bq8z+l1hzLK3italH2U+QGd4rw+AV6ddV2jXk2iOmpAGguVqe+R8/9DKdS
	 TSOW+4+Exky0wB882+3O0n10eKMUjc9rAgH0dJnw0B/nj/69yo/IhxmICC9H1x7RPxxXb
	 7Sg66C/6kJJWtjtZ5Wsa0kz+Qe3Oor+x+x1w5BCElTsqLkSZp79BkXUAMFNchMvokocaM
	 iiiuN6NgG6cvTz/xxgBZWJrbqdjysBB89rfpvtzFyfOINq6JWBzq/ZYaAnFf3gDYpcoM1
	 q8dCWoxoNCg4+Jk2LA+Cv9/oSkcTQhEel/JDOvEt04Pp6B+Jzwnb3wTZePCtZoTwizQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CC260A262F
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 22:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CC260A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1259182f8f.1
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 14:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112980; x=1797717780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=wUu0rdM6YHf5e5+kSn1TELuVyFyTPFQuVhqyTa0W8WzNG8DjB1ycdZUlxG6LtT7IKg
         MrUYJ/a8YftMr8vQsJ2mX2ERqaDAE50aNMcEKIYi9K9TGkOXfL7L24sacHvYmtGmeq1B
         VS0WOOpJ80J9uAMSZJ7tG4kcRsp0XlvtIw7KZtgp2EGkUPuZ2D0A4RgVR+Ha31QToVUb
         5l6Rr7JVu0k2pt0hS1ob6wE/Lz8FLUq4xdR7gTBpEzztPgS7ZJW97/XCxQ8xJQDzUNzh
         tniG7D06jXHd9HNLuxtgf7g+5/ptTH9neiB9UxOU9Dr/xZ6aaiC7Zk7z4rMieNTq3bYj
         Gz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112980; x=1797717780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=YSA5vD1s/UXac0YbEvpEnfvHdGy2AjkR8sdS/pTB/eD+bdV8iOOJDevrO1GyMbANwL
         WCrhaJWzoRP2YnZjDssflYeRRb0QXM5XDCyL3cW0ASdnzHAQLJxdkNaPxQ5bjIcw15sF
         r0lBU23OSPKITWJOV1Ff5o++bSahBSe3QqKLdfFAVOScSuPy8ug1oB9JMuwzn6aqKTNG
         wAMJaZaAacSnw9jelgKMzVuemmmfVo6MZklrk2EF+i0FSeCjCuHk6hMtKuMxbtq0yQ5y
         3Vir+TEjqckTJtA5OTl1uCdVkMYgGmDnh7W/1LHKd0QxDc2GlgU08REZxb90YZJsghTw
         Uaqg==
X-Forwarded-Encrypted: i=1; AL+hErGmLzSAvfaNuHDZ9FOP1UKtC50GKpxw3t/DTJ1v41UOuA+syWWf0BNOb5uaoAAiMK+XMu41WnuYS4yo5c8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhWJ80zOMzpIkGxVpPECWR3V2avuiA77xK113OaNxMcpgtA80C
	w7/X+5upQV50eLp+i0747mlmY6fuyc1WQeiojquBxGxPUSRDjFAVB10k2gcusYC+
X-Gm-Gg: AZFdTZeA9gC9iCMKxHYgyxG66JSnQoRZbbXaHwVm0aavk/Ckf0pnm2+y1jFjRxNcMcH
	YUTfFelBzrISduyiUuNQevGwnV4r3CfD7mgd9ZdNCxMrlAGNk3kJqNcSOAx7T1v/y8VgUHg8XPs
	2kb2s5g9lkLHTWFXIT+4+RR2POtsWDFk4M6z+geo9RYTcLCJUNdwlMCYYOzAGGmLDZ+zR126wjO
	hJZBeQXb3awPT53jw1866pg4x4jrUrR3slT1eancFWzcjqvB7IC13L3eDgGAtTRNMbfdrSL34lI
	tovqzwOqFQSMpY/yonb9jb4kl/lWDiti7iLH2y8LbOUCFYOxtwYq17i8TyfhcBgH6ec6gaMjpCY
	tQdllgTMlz5B7iVNs/S5QJZtlaCjDUV227eIKnNDuLuYCa8HMUH2HOmr2+8jOSrLYhD5kNedJij
	Ae6I19wNoHDRnje1HcPPxqOeDmbtAqUVWnvm/k6ynCidYETuTfCAEz35psr7RhhD0ch3EJk6Q4g
	d+j5YKCh1xrD02aL0+kCNy8ERSC7tu00pBMObwuciZegRJw0TAAf3cIYhO1VPpG6x1dOcH48PcS
	oIB+yrnxN1k9b90oIu1u7ZBqWiEP4datoIDwIrG4ZhQeyzjodw==
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr3213959f8f.29.1797112980509;
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 14/16] HID: ft260: i2c: fix i2c_reset sysfs store return value
Date: Sun, 13 Dec 2026 00:02:20 +0200
Message-ID: <20261212220222.26874-15-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

A sysfs store must return the number of bytes it consumed. kernfs
hands that value straight to write(2). i2c_reset_store() returns
whatever ft260_i2c_reset() returns, which is the length of the
feature report it sent, 2, not 0. The "return count" below it never
runs, so every write to i2c_reset returns 2 whatever its size.

A write of two bytes is right by coincidence, because the report is
two bytes long. A caller that leaves out the newline, as C and Python
code usually does, writes one byte and gets 2 back, which is more
than it asked for:

  echo -n 1 > i2c_reset   1 byte, write() returns 2, bash ignores it
  printf 1  > i2c_reset   1 byte, dash reports an I/O error
  echo 1    > i2c_reset   2 bytes, correct by coincidence

Return 0 from ft260_i2c_reset() on success. The value is discarded by
its other callers, ft260_hid_output_report_check_status(),
ft260_i2c_probe() and ft260_i2c_abort(), whose own four callers
discard it as well.

Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index ab6cf2539ee5..67b56e7c1273 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -595,7 +595,7 @@ static int ft260_i2c_reset(struct hid_device *hdev)
 	}
 
 	ft260_dbg("done\n");
-	return ret;
+	return 0;
 }
 
 static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
-- 
2.43.0

