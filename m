Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112962;
	b=E/6LOys3ofxUkqYe93ejWggdRCsu5T1itP0ZJtU7ltZDOxjo1+1OuVQEIgoD210FRlYk
	 RvQAh7BZqsVUF1KwlrgH4Z1bwrnC5ka2r5S1/t/35DzlynV2gTEKeDwRUxUFZ00KBdc3F
	 Ihz0EmgV3d2yBvDuPiVCEfHG2CEL2divwMcFPW6c6JBBhSqa47aNQgsJSU06KyxpDhR3z
	 mxEcRymdV9B5/q3vHxQBaKgKKm2zyywfPbheIKdc+Z/Dt79OEeeR+I4sNRwiK0L4RWphQ
	 EWf5z2v5j0t1YhOXxSafLsiYwzzwyan62vFKUb1LrsTSq35WjbPfNSWKbme6RLmeAaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
	b=gnMp9ly7vsXG0Wqnc2ajC2hBYlG1zrhHtHsIQXJ5Eg6dtmAb10qF2zVWr25WdVwmGjAx
	 WXSS6Od00kw9M5HLdWWs0feseHX6OAlxQSbqB1Gv9HMlmfG3Mzt0WHDH6KOyJuw1I8z1/
	 QYqgkIl2YX7VrjnaAhu6jswLN6+NDWr4jvmqdEeFUolcYvRtQCAzJBtTjMDCUGdV6Okt6
	 fuuNXqqhk41S3cWjfA/VIwyGqB6qgbnCkd6iJtWFEzahyIZGItIe/3LrRabPjjTcrTlQK
	 TnNW9UQztq4Qi5ULwG/KmXzdOJDXkpajWZDTiyxtrRY9g73EWyAV1F943XFPYPLYviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UgVaUI/p";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49969606A691
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49969606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgVaUI/p
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so20447995e9.2
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 14:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112961; x=1797717761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=UgVaUI/p+kOJiTl3xUNFLWszrvaYp8PwXYkEVECazroG3mvBAc8+7bgF7qS1wdRkD5
         3+mSocauMVu5c/cT+eT0A/23q4pKOv1UIo42K5crDto1UipD0wmhouJrxbOjE1Z9ZqjR
         YfOj0tY6yQ6yQuF+j2xOmbQv3wJgxexIYfURkuU81JNWB016e8ASOWDCWlarOWypTMv5
         1/vD4Wqa1Sp67er6ZN/SednqYPkEbPzNEzRjM+ly0AZylhP+lI04tY4NkYUG+bD/mVgb
         EiKKL4yly70QDeiLdjF8Skuttv7Lk6CFCrql/usnM93a/kPLONKIKm1XGqzGtngKl1YH
         Ngzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112961; x=1797717761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=GpYBSnAuttCaBs9vui5TowEi7Sr1Z69x3+DpVvfjF8rbWqKpCu1/4a9BtaIUPpLpnT
         ffdkubZcDyc+rdNMf6n0LwHs2DVmdLnGaK2XtDC1Bx867se5s610Bo6SI5ti0mCzmCBC
         11AEpC9sGV0j6XOgZj0grjIPwVvad2Qgs6m/tb9hrtWc+gGDriiR/Bs6vgEtXpzb3H+Q
         n6nbYr/OU5zWRbxuIaNXdc7HeHsbhC7mWe/vpNj2TQj/W1HL56R/lS776V2ve0nTYYQs
         iuCYwdWeA64zBvOTS2MIkvbjHh2sCz3Q88Hb86MkmCpHFfRHoe+Xikdv01z8U8jF3TCw
         xgbQ==
X-Forwarded-Encrypted: i=1; AL+hErFw9Dnz1bwdvTVFxZjjJsYIcAEN6BaEaiMWrvyRMkhFRqXoS7xvHPMfsZLLtg32AEEedIgbL8zDtledZBg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NbpoJhRCYRu9BtZmF3EVGb2fBkJQUXuL0p8vwvfFOelsfP+9n
	rgW1N1ogmXW3ARcyRtSaq7wITUFkn+cWffKjzV+GP3hmiSPwhtSVuS3s
X-Gm-Gg: AZFdTZfFVhdjWb1QunBMFxjQO4ahkTxFxSjESUfSeA6Qy0IVeo35jIsKDJwxlqEzn2z
	veDELT+SKkUXpc4wW6hfWRcWpuhSHGwtvBOWV3LbOdlZEQkl/D51IBpdTo2ugDU2NK8ZWuwg0JM
	KbAuVAcNDLssnLZdoEjNAZu2LfZmsy6ETlguhwIVHK6rVg7TlC3qLUPCfu86WgKNMNKi3Tk5uov
	nKcxmAJ9MbM89q7wwgAL9FGiziYWjfvg3Fm+16Yro0g2AnK1OxVRi0sH8JyjkXbs6sTTslgllSO
	ro2C7M9Y3zDI9XJG3E07Uyygq7PTOQzLhpKkMAg8sI0n76HxXVQrSZ5i3rWu/YFcl0B67M+V0Q/
	pjjN5v7QU32P6Ppj0LnWcAENhLyNipxWqjjohFwWNJMDrotw13qcbikibK2Mp6QDJNH2xzG9NZf
	xTAasq59fdsLL9+rD9Cj5M3Dk2U7MLs4yngP5yaL7N1v9qDHEUd9NcJPBUtIqzOCvhXSJfMp0YJ
	qTq277vgmE2GLulENM+zLqG6NfwS5fQ0zoogedZrlQbbC5LpDBWrHL+u2rpJAwk/wjpUR6kJ+vG
	8otUHK3hgnJblidYMgt830cNlBvU8uU13ehOF80/QqDifb4Xbg==
X-Received: by 2002:a05:600c:474f:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc368b5f11mr40086195e9.25.1797112960613;
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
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
Subject: [PATCH v5 04/16] HID: ft260: i2c: reduce driver module loading time
Date: Sun, 13 Dec 2026 00:02:10 +0200
Message-ID: <20261212220222.26874-5-michael.zaidman@gmail.com>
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

The HWMON class I2C client drivers register the address range to scan
during the I2C master module probing. For example, the lm75 module
registers eight bus addresses scanned during the ft260 module loading.

In the case of ft260, the bus is scanned by ft260_i2c_read, but due to
an excessive read completion timeout, it took about 40 seconds for the
ft260 driver to scan the lm75 address range before exiting the probe
function.

Adjust the i2c_read timeout so it depends on the amount of data to
read, reducing the lm75 address range scan time to about 200ms.

The 25 ms per-report budget was checked on a UMFT260EV1A with a 24LC512
EEPROM by shrinking the timeout until reads began to fail: a 60-byte
read still completes at 9 ms and times out at 7 ms, against 5.4 ms of
wire time at 100 kHz, so the fixed USB, HID and scheduling overhead
costs a few milliseconds. At the chip's slowest 60 kHz clock that chunk
needs about 9 ms on the wire and a 180-byte chunk about 27 ms. Scale
the wait by 25 ms per 60-byte HID payload so a last chunk of 61..180
bytes gets 50..75 ms, not the single-report 25 ms budget.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the timeout of the last I2C
read chunk is computed from rd_len, so a chunk of 61..180 bytes gets
50..75 ms, not 25 ms.
---
 drivers/hid/hid-ft260.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 0ee56a9605d9..b12ddf4f82bd 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -19,6 +19,7 @@
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/kfifo.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -65,14 +66,20 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
  * The ft260 input report format defines 62 bytes for the data payload, but
  * when requested 62 bytes, the controller returns 60 and 2 in separate input
  * reports. To achieve better performance with the multi-report read data
- * transfers, we set the maximum read payload length to a multiple of 60.
+ * transfers, we set the maximum read payload length to a multiple of
+ * FT260_RD_ONE_REPORT_MAX.
  * With a 100 kHz I2C clock, one 240 bytes read takes about 1/27 second,
  * which is excessive; On the other hand, some higher layer drivers like at24
  * or optoe limit the i2c reads to 128 bytes. To not block other drivers out
  * of I2C for potentially troublesome amounts of time, we select the maximum
  * read payload length to be 180 bytes.
  */
+#define FT260_RD_ONE_REPORT_MAX 60
 #define FT260_RD_DATA_MAX 180
+
+/* Time in ms to wait for a single HID input report at ONE_REPORT_MAX */
+#define FT260_RD_ONE_REPORT_TO 25
+
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
 #define FT260_GPIO_0_5_COUNT 6
@@ -704,8 +711,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			  u16 len, u8 flag)
 {
 	u16 rd_len;
-	u16 rd_data_max = 60;
-	int timeout, ret = 0;
+	u16 rd_data_max = FT260_RD_ONE_REPORT_MAX;
+	int timeout, timeout_jiffies, ret = 0;
 	struct ft260_i2c_read_request_report rep;
 	struct hid_device *hdev = dev->hdev;
 	unsigned long irqflags;
@@ -730,6 +737,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		} else {
 			rd_len = rd_data_max;
 		}
+		timeout = FT260_RD_ONE_REPORT_TO *
+			  DIV_ROUND_UP(rd_len, FT260_RD_ONE_REPORT_MAX);
 		rd_data_max = FT260_RD_DATA_MAX;
 
 		rep.report = FT260_I2C_READ_REQ;
@@ -754,8 +763,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			goto ft260_i2c_read_exit;
 		}
 
-		timeout = msecs_to_jiffies(5000);
-		if (!wait_for_completion_timeout(&dev->wait, timeout)) {
+		timeout_jiffies = msecs_to_jiffies(timeout);
+		if (!wait_for_completion_timeout(&dev->wait, timeout_jiffies)) {
 			ret = -ETIMEDOUT;
 			ft260_i2c_reset(hdev);
 			goto ft260_i2c_read_exit;
-- 
2.43.0

