Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112975;
	b=bm9tmZmWyMlxklq3TNzloqWQ/Zap83VTNr7bb9PcwQ8SSjx6YvohgFRyQeajTILh8sNW
	 q25UhGj35T3x1xVynS818VM+1o5m7rjaHcZKWihg7af/R5dOgoeQAvuiPsXoYXJR4EKGH
	 bGSuDwEvLmrE8NKCPwJB7MobIJd+O4n0sM+4hURs5GepG7UwMdI2DDjiom2oBwSWRrXVU
	 u46mwowY711Wu2DtzCr9muIkETx4/C+TxZj8qYyTDG0SBNVCaaDKL0UCSbSlVIRUljxQP
	 mq2ri7/qwypOROD7/amowsVQt0ES416Cqq8Ayv85RyPFACIKgQL7ru2M664Hut+oh+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
	b=JjWjprizUGLr7sFPQplRlIJneMnYOKUURE1pYPJDhonjqyZ0SQzOQRLeuy1Y+TyW4Fpi
	 dyUFlGzyEtiet+lvm5Kjlq3UbvuosVnrU/GzLW6tNvD+tcfKvXnpJK9Uf5Wq1/3bQcSLg
	 KYGN/vpJPS06PaKNt8P6pcgT7ZBDi0cR4kd2kQmPU0KpM3C2qVEGnAiqqSb35IeMWYvzd
	 u3CF4vpN4hNpKhhbTqFcv/UfSaKHqQuHAvygRpwYR/aM5nhdZ8+0hJVv47CMHpHh2oorh
	 rHL7hmfN5vd1iXnVU9Ev9MgZk3tE3MVBZs6GONCEGLpMYwrDOdoDNf40e0+2a7ZUDgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLcOCYN5;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CEE60A2611
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 22:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CEE60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLcOCYN5
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1422156f8f.1
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 14:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112973; x=1797717773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=uLcOCYN5+yDNEnzlEolqlImzn+sygZZ5SyqdAJac/6bPyP1BZGcx7T0q0bfYQvCZ2c
         LBv4nPWa2DQUKlx7rRTcTM2Xqggn2WjVJPPlGl3+T3+OWDoiqz3BxmDAARC05P6cqZM8
         9AX0Luf7F62cfkQ9iRtiTiXNaPWtoUVrLBtYCddymq3ZiM4evgvAQUlg1iGtkOA0lj9E
         MdXRIqecTokjj8vZQcL2lI5kQ9hSs/2nD5looiYJ52IF+IpZj+3aMvVcCcYgG+nSIfOS
         Kah7yNG3kw5BVleob419cBD2BvoKNRmjuC/KUXuqg32n/EofyO17LP6IKqoLFPoiVWq7
         oL3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112973; x=1797717773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=my2ehhxRKDNaL/LFx4xo4dWSGn18Y1GdnYcpFtTJdCY=;
        b=jqS1joSBweoT8ftdEd3pvPAlTEu4pgASOHiS/hFxeAdtdzsL9+Z7bwGNmGTd5tkvSt
         hg8DWM7XuUhuI8jZc+/OBoO3jYngOcA8Md62pSV54+yCBIFIGy/pN5sxOStz45dRAt+B
         DVLeWaT93NSAB5fWXNWzNW4BBlVJlPancowX22D5Yf4t+tKGZsQcbwq4c0HZs+X1xTQs
         svxooQIwnjF7jcHkxBez6Msb5aIONuC9wXUuVEI92T4DFBl08pknOVFDYzShkwQk1exE
         4KModOFAC2jV8fLUm/Zu2tTFqKSyEnrei5nE+r/gc/aXbXFcDgmht9ov5knAjavkWxh9
         JMCQ==
X-Forwarded-Encrypted: i=1; AL+hErFhQVC6FYAo+YIzkY7wcNEWBFGne0r/JO0E+gLvsOk8AaiugRzj7YYm05lZREtuQQZAIhhr7ppw/pjsCxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz0WPbCOy0arEu6pr2ivg/SqHFhhBO5LQjc5k9QZnKftXdBUa4
	Uj6pEMK1mDHX2QGkrZmJv3x6Fc77iXddTUh84V0PHgDk9WUnQhuTe+tS
X-Gm-Gg: AZFdTZeq/WYvVwnWDrsEaHVuM9sKj2evI0tK6SpaKH9EFhQawbmJygpTt5ROagqaQuH
	eJIJeYHpMgWHGVSsfen6OcErH6+5SbXwMFpv5k21FY81JxwqJ0DjAsanoGT4YgOSRwuBbHvZ+AX
	iXGDALAgFpErGdv1OoD5ZfI4NkV+L1JjqNf9KSAFVwo4uXB7TD1lu0+AmvHySLKhDWfkCGin4PH
	CsZ92jBSPD6Z+eHeRm18EnzAhYSR6E0w453iqLaCCFH3Q0dUAu6HF3EuhfMEF11wTDzYa2MevGQ
	VCen0ExhQnvjTd3RH4D+dHdZWWvdV28WsrD6ubWk1iSmESdR6SEKWtq5AM401Zq51c6d2vhN615
	3dvsgUDYOUM19vEMbocYsbVb5zOsEdgkMPT5t4w8x9pxZGpM/B1d3yniRI/kQLll1/PKYf3XzBt
	vJN52OgYTro8qFpAz1VTJbVuHdfOg/E8y+Ch8wZNTIpudYasDa4+Ph5/K5xVJ99Azu5IKezeqWq
	emAv6t3UKvEvRyBZnfldqTtN2+RV403G5tb/rVp3yoLbpHsfSYdll5jGngM64BXRVyxFHPUu+E2
	nMeTDZ1DUinkcF7iA8hweCFHtDTsIlATit/GLSGnUEFN4ewD2A==
X-Received: by 2002:a05:6000:2002:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4e557100a8bmr3120108f8f.3.1797112972592;
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:52 -0800 (PST)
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
	Michael Zaidman <michael.zaidman@gmail.com>,
	Chris Keeser <chriskeeser@meta.com>
Subject: [PATCH v5 10/16] HID: ft260: i2c: fix large write transaction failure
Date: Sun, 13 Dec 2026 00:02:16 +0200
Message-ID: <20261212220222.26874-11-michael.zaidman@gmail.com>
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

Fixes a regression from commit 5afac727defa ("HID: ft260: missed NACK
from busy device"), which waited for bus-idle after every HID write
report except when the report flag was exactly FT260_FLAG_START.

Multi-report I2C writes keep the bus busy between chunks for atomicity.
Treating those middle reports like a final STOP caused ft260_xfer_status()
to spin on -EAGAIN after the second HID report and fail large writes.
Write-then-read combined transfers still worked.

Pass the bus-busy check policy from the caller: ft260_i2c_write() and
ft260_smbus_write() wait for idle only when the report they send carries
STOP; intermediate chunks and the command phase of a combined transfer
do not.

The SMBus side matters for register reads. The command phase is written
with FT260_FLAG_START and no STOP, because a repeated START read follows
and the controller deliberately keeps the bus busy to keep the
transaction atomic. Checking the busy bit there makes
ft260_xfer_status() return -EAGAIN on every retry and the command write
fail with -EIO, which breaks probing of clients that read registers:

  ads1x19 6-0040: Failed to read config register: -5
  leds-pca963x: probe of 6-0008 failed with error -5

Fixes: 5afac727defa ("HID: ft260: missed NACK from busy device")
Reported-by: Chris Keeser <chriskeeser@meta.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/35
Tested-by: Chris Keeser <chriskeeser@meta.com>
Reported-by: Bruno Giacomazzi <brunoceg1@gmail.com>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/42
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 4c6b37452860..6a16221c0b4a 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -555,9 +555,14 @@ static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 	}
 
 	dev->clock = le16_to_cpu(report.clock);
-	ft260_dbg("bus_status %#02x, clock %u\n", report.bus_status,
-		  dev->clock);
+	ft260_dbg("bus_status %#02x, clock %u, bus_busy %#02x\n",
+		  report.bus_status, dev->clock, bus_busy);
 
+	/*
+	 * Do not check the busy bit for combined transactions
+	 * since the controller keeps the bus busy between writing
+	 * and reading IOs to ensure an atomic operation.
+	 */
 	if (report.bus_status & (FT260_I2C_STATUS_CTRL_BUSY | bus_busy))
 		return -EAGAIN;
 
@@ -591,13 +596,10 @@ static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
 }
 
 static int ft260_hid_output_report_check_status(struct ft260_device *dev,
-						u8 *data, int len)
+						u8 *data, int len, u8 bus_busy)
 {
-	u8 bus_busy;
 	int ret, usec, try = 100;
 	struct hid_device *hdev = dev->hdev;
-	struct ft260_i2c_write_request_report *rep =
-		(struct ft260_i2c_write_request_report *)data;
 
 	ret = ft260_hid_output_report(hdev, data, len);
 	if (ret < 0) {
@@ -614,16 +616,6 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 		ft260_dbg("wait %d usec, len %d\n", usec, len);
 	}
 
-	/*
-	 * Do not check the busy bit for combined transactions
-	 * since the controller keeps the bus busy between writing
-	 * and reading IOs to ensure an atomic operation.
-	 */
-	if (rep->flag == FT260_FLAG_START)
-		bus_busy = 0;
-	else
-		bus_busy = FT260_I2C_STATUS_BUS_BUSY;
-
 	do {
 		ret = ft260_xfer_status(dev, bus_busy);
 		if (ret != -EAGAIN)
@@ -640,6 +632,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			   int len, u8 flag)
 {
+	u8 bus_busy = 0;
 	int ret, wr_len, idx = 0;
 	struct ft260_i2c_write_request_report *rep =
 		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
@@ -652,8 +645,10 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 	do {
 		if (len <= FT260_WR_I2C_DATA_MAX) {
 			wr_len = len;
-			if (flag == FT260_FLAG_START_STOP)
+			if (flag == FT260_FLAG_START_STOP) {
 				rep->flag |= FT260_FLAG_STOP;
+				bus_busy = FT260_I2C_STATUS_BUS_BUSY;
+			}
 		} else {
 			wr_len = FT260_WR_I2C_DATA_MAX;
 		}
@@ -669,7 +664,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			  rep->flag, data[0]);
 
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
-							   wr_len + 4);
+							   wr_len + 4, bus_busy);
 		if (ret < 0) {
 			ft260_dbg("failed with %d\n", ret);
 			return ret;
@@ -710,7 +705,9 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	ft260_dbg("rep %#02x addr %#02x cmd %#02x datlen %d replen %d\n",
 		  rep->report, addr, cmd, rep->length, len);
 
-	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
+	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len,
+						   (flag & FT260_FLAG_STOP) ?
+						   FT260_I2C_STATUS_BUS_BUSY : 0);
 	if (ret < 0)
 		ft260_dbg("failed with %d\n", ret);
 
-- 
2.43.0

