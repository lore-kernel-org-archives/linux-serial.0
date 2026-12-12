Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112987;
	b=3zNm4DtWUj4kvzJvlUtnKmvPk7jTYURe/v+Jxt/RUPU71p7Fe/ac9BeMg6bplM1dqKyK
	 jfXb6rILiWtSuPyEP0c17mmIPxZTX0hopTc+j/tfJWEULng+Mky9LV8QHwAovwvoJsMD9
	 /xQp5zl8r5McMpD9AVjPeC/zpJr4uRbbEJd4DnZDRdQqlXeuwAVL9CKdQU30L6l6OzmGv
	 KfGJou0e9TpqsrB7K00wpfO9ZUfgMaDDGMStcMEZ3QBtCzKqMxukRGuk39bzSRajselrd
	 R0gOz7OA2sDwYjqECAItfldO67AW3L8UKVoVVSwDu7s5YlTQlDkKlPeNRJQ3fHVWpbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5QreLE2iGeNZDXKflatNJGaiEBilyN1Jpd7bF2+nkI8=;
	b=bXMVE6AkLekBabbmDAK4LAFIrt9KW2MkpJkDZTtQascEUlrAccFl9GDut832iYLFOV7u
	 qjvdGNDW30oSVIh3Keot2dSLB4kwuyR4twhry2tEFu1ahWUfY0Ut2JpOFqbAz7PXkgDmr
	 FblNzsKaPW8q47VHuASLF55g8AhVdziqz6qbT52c7FU32YMbQdK3lvWpJzYnw8/2+WO5t
	 64oj3coW5wIrErzYoPKATihuJvBjMsFGivxsLlCQMG1mUKFVsVzvqp2yG6B4qVcfldR7u
	 QvWgkfVQZZoo6SuZZTvIzq++A0Eri4htpI9oHumCRtVGpE0tjpqEhg5+pE3KqqKJ55w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7UwRFe4;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307A560A260E
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 22:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307A560A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7UwRFe4
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1387148f8f.1
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 14:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112985; x=1797717785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QreLE2iGeNZDXKflatNJGaiEBilyN1Jpd7bF2+nkI8=;
        b=Y7UwRFe4bccMR0H1Bj8U4FFWcQ0MEcw1bOWASpaU29Lf2QYNr1S7Rnm0z4HbFMpMro
         zKNtoENzFFEyQQDuOIpCM4B/RSswOXinDwtjAZtCbidaUAbj/1+txptE8jMoU4W+t5Qa
         vIHbfpOZlcFjhO+pnzSnQA/Axfu96gc/rE/kD1pzFCLqtP7BhA5527NRchX/e8yQUlJh
         zEhbuJTM630mYyDyxYJq8qk1HV57Au/R2CTafKT4CeSyZaJ66XxnbM9mL7oqkOxMaYxa
         2JbF6mixJt3j867B4e6/xMR5oHpjSUnzLtfQ2GE1GHkbfbA+xi7Go4RSd2kCQHh+VsiW
         siyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112985; x=1797717785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QreLE2iGeNZDXKflatNJGaiEBilyN1Jpd7bF2+nkI8=;
        b=0h7WlRz3yYPatwfMWf/W20NiECg3w4SPxLLmsZKN8nZlBAxDmMczI8R/BegygD+9V8
         Uy24XV0ct+FmaQSpBlFEmnHC31lnxCEqa6vWhe0LTD+QFVD5hQLMLWbwrnw+LwdeV8J6
         iHwNEysimKphrTg9GV4e8PrdKDSadl0bXZXV1zIMpu+vc1sF33mhYWz9nvtk2BKUH0qT
         t1rqLfmI0gGHo6P/IxgCFbRHSeF06n82rwLDnK/x1Un5xsmp/qisnWNf/cnksP8Gacsa
         n7ZhVVLD/eTZJHgYvLHloe6jQM8Z6e+PBRgGbXV4nv0wdlAloZ81oAINSTdkSS2+ExHt
         SO8w==
X-Forwarded-Encrypted: i=1; AL+hErEMQVXbdRsi4sqqlEpQl9DWWXiZWnVvawDA824JleOsM1Z9SLmvP9y5h6ZajXIbpEn7WDutXQQBBTzQCH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC6AaXBLFfGZeO1vX2l1ofYuWVmzLRJj8Kj2eOeCLfpPsR+NN1
	wnFzIaLtaW7pH7CO2APDSllHkr75iSuEfo3/1aHvGft7hPR4KSbHjyvnoU3uKHiK
X-Gm-Gg: AZFdTZcETuCWQCQaxBtYlpsbtNCV+VPqsEyplD5lQI3UotfAckZQCVIqbIS7M9c7jHK
	HU6iEjZs0FdwQTjjuaAviAyBydrcRAc4cklu2zsvsJM6F1Anna6o/mF9IwRP+fU1G+1dXa98ZN8
	c8Wd9O74AoLA7FNzVEh0SDf2VNXkKlcGYAjamP4Z1tmlLU4cRstLsEPsAJOMsizmygYStE6lKUq
	//IGh2HOkLiBscfMtfVPauZdZ4K76JYzRq6ah5eWQahkn1/0ilEr8TyR6LLMgObvj78kbfavCrn
	2P3IM59Bp4JGaeCvdG03Fb/yaC4CJKQdT+6PBR2unLEp8LKaEs3BKMvWLFvbAlSlnP5eIM/9SI6
	u6qhkTvRyoMqv+xhBAGud1E3R3ppaZjIgNFmBqyZnTNGsV1ytc0othqy8K2rg4hPR8ofZFhjsqP
	Ccqejsx3FAYfLOiAVaBOtSmrdg/eaE4jHOebylYplHxrRp3L3gj1scxR+gs8SlgJ1qEk/5jMaL8
	Q9Z71QtQ6njXPMenNSTociYrG3Fv8bGvFbUPpxWxxCIGezISxDIFu3v9bt8ybyGVigY5NhWSFQ5
	7NCQFPQcQjS9P3cT4qq7GZfGQHTx86GbsGLH1iF29dlwqakVEnd1T0CNc/J+j1AdlY31sPs=
X-Received: by 2002:a05:6000:45cd:b0:4a7:9630:7b32 with SMTP id ffacd0b85a97d-4e4e6d75504mr3415465f8f.46.1797112984417;
        Sat, 12 Dec 2026 14:03:04 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:03:04 -0800 (PST)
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
Subject: [PATCH v5 16/16] HID: ft260: use lock guards
Date: Sun, 13 Dec 2026 00:02:22 +0200
Message-ID: <20261212220222.26874-17-michael.zaidman@gmail.com>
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

Convert the lock and unlock pairs to the guards of linux/cleanup.h:
- mutex_lock() and mutex_unlock() to guard(mutex);
- spin_lock_irqsave() and spin_unlock_irqrestore() on xmit_fifo_lock
  and read_lock to guard(spinlock_irqsave);
- tty_port_tty_get() and tty_kref_put() in ft260_uart_transmit_chars()
  and ft260_uart_change_speed() to scoped_guard(tty_port_tty).
The lock is released on each return, so the goto labels that only
unlock a mutex are removed, and the error paths return directly.

Where only a part of a function needs the lock, use scoped_guard(),
which releases the lock at the end of the block.
ft260_uart_port_remove() does not hold port->lock over the tty hangup
and the rest of the removal. ft260_schedule_reset() must not hold
ft260_chip_list_lock when it calls ft260_chip_put(), which takes the
same lock. ft260_raw_event() prints the error for an unexpected report
after it releases read_lock.

ft260_i2c_xfer() and ft260_smbus_xfer() set the normal power mode with
hid_hw_power() once, at the end. The i2c_exit and smbus_exit labels are
removed: ft260_i2c_xfer() has one return path after the transfer, and
each error case in the ft260_smbus_xfer() switch ends with break.
ft260_i2c_read() keeps its goto, and its three read_lock sections move
to a new helper, ft260_i2c_read_buf_set(). So no function mixes goto
with a guard, as include/linux/cleanup.h asks.

No functional change.

Suggested-by: Bartosz Golaszewski <brgl@kernel.org>
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
v3:
New patch (suggested by Bartosz Golaszewski).

v4:
The scoped_guard() list follows the patch 2 changes of v4:
ft260_uart_port_get() and ft260_uart_port_destroy() added,
ft260_remove() removed.

Fix for the issue reported by Sashiko:
- The i2c_exit and smbus_exit labels removed, so goto and guard are
  not mixed in one function.

v5:
The spin_lock_irqsave() pairs on xmit_fifo_lock and read_lock, and the
tty_port_tty_get() and tty_kref_put() pairs, are converted too
(suggested by Jiri Slaby). ft260_i2c_read() keeps its goto, so its
read_lock sections move to the new ft260_i2c_read_buf_set().

After the XArray change in patch 2, ft260_uart_add_port() takes no
lock, because xa_alloc() takes the XArray lock. ft260_uart_port_get()
uses guard(mutex), and ft260_uart_port_destroy() uses guard(mutex)
inside the index check. ft260_chip_probe_begin(), new in patch 11,
uses guard(mutex).
---
 drivers/hid/hid-ft260.c | 300 +++++++++++++++-------------------------
 1 file changed, 111 insertions(+), 189 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 26571fa349fb..3ffaebdee015 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -11,6 +11,7 @@
 #include "hid-ids.h"
 #include <linux/bits.h>
 #include <linux/capability.h>
+#include <linux/cleanup.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/device.h>
@@ -511,11 +512,11 @@ static struct ft260_chip *ft260_chip_get(struct usb_device *udev)
 {
 	struct ft260_chip *chip;
 
-	mutex_lock(&ft260_chip_list_lock);
+	guard(mutex)(&ft260_chip_list_lock);
 	list_for_each_entry(chip, &ft260_chip_list, list) {
 		if (chip->udev == udev) {
 			kref_get(&chip->kref);
-			goto out;
+			return chip;
 		}
 	}
 
@@ -527,8 +528,6 @@ static struct ft260_chip *ft260_chip_get(struct usb_device *udev)
 		mutex_init(&chip->gpio_lock);
 		list_add_tail(&chip->list, &ft260_chip_list);
 	}
-out:
-	mutex_unlock(&ft260_chip_list_lock);
 	return chip;
 }
 
@@ -547,9 +546,8 @@ static void ft260_chip_put(struct ft260_chip *chip)
 	if (!chip)
 		return;
 
-	mutex_lock(&ft260_chip_list_lock);
+	guard(mutex)(&ft260_chip_list_lock);
 	kref_put(&chip->kref, ft260_chip_release);
-	mutex_unlock(&ft260_chip_list_lock);
 }
 
 static int ft260_hid_feature_report_get(struct hid_device *hdev,
@@ -875,6 +873,14 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	return ret;
 }
 
+static void ft260_i2c_read_buf_set(struct ft260_device *dev, u8 *buf, u16 len)
+{
+	guard(spinlock_irqsave)(&dev->read_lock);
+	dev->read_buf = buf;
+	dev->read_idx = 0;
+	dev->read_len = len;
+}
+
 static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			  u16 len, u8 flag)
 {
@@ -883,7 +889,6 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 	int timeout, timeout_jiffies, ret = 0;
 	struct ft260_i2c_read_request_report rep;
 	struct hid_device *hdev = dev->hdev;
-	unsigned long irqflags;
 	u8 bus_busy = 0;
 	/*
 	 * STOP terminates the last chunk; clear means hold the bus so a
@@ -919,11 +924,7 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 
 		reinit_completion(&dev->wait);
 
-		spin_lock_irqsave(&dev->read_lock, irqflags);
-		dev->read_idx = 0;
-		dev->read_buf = data;
-		dev->read_len = rd_len;
-		spin_unlock_irqrestore(&dev->read_lock, irqflags);
+		ft260_i2c_read_buf_set(dev, data, rd_len);
 
 		ret = ft260_hid_output_report(hdev, (u8 *)&rep, sizeof(rep));
 		if (ret < 0) {
@@ -938,9 +939,7 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			goto ft260_i2c_read_exit;
 		}
 
-		spin_lock_irqsave(&dev->read_lock, irqflags);
-		dev->read_buf = NULL;
-		spin_unlock_irqrestore(&dev->read_lock, irqflags);
+		ft260_i2c_read_buf_set(dev, NULL, 0);
 
 		if (flag & FT260_FLAG_STOP)
 			bus_busy = FT260_I2C_STATUS_BUS_BUSY;
@@ -959,9 +958,7 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 	} while (len > 0);
 
 ft260_i2c_read_exit:
-	spin_lock_irqsave(&dev->read_lock, irqflags);
-	dev->read_buf = NULL;
-	spin_unlock_irqrestore(&dev->read_lock, irqflags);
+	ft260_i2c_read_buf_set(dev, NULL, 0);
 	return ret;
 }
 
@@ -1014,12 +1011,11 @@ static int ft260_i2c_xfer(struct i2c_adapter *adapter, struct i2c_msg *msgs,
 	struct ft260_device *dev = i2c_get_adapdata(adapter);
 	struct hid_device *hdev = dev->hdev;
 
-	mutex_lock(&dev->lock);
+	guard(mutex)(&dev->lock);
 
 	ret = hid_hw_power(hdev, PM_HINT_FULLON);
 	if (ret < 0) {
 		hid_err(hdev, "failed to enter FULLON power mode: %d\n", ret);
-		mutex_unlock(&dev->lock);
 		return ret;
 	}
 
@@ -1030,21 +1026,13 @@ static int ft260_i2c_xfer(struct i2c_adapter *adapter, struct i2c_msg *msgs,
 		else
 			ret = ft260_i2c_write(dev, msgs->addr, msgs->buf,
 					      msgs->len, FT260_FLAG_START_STOP);
-		if (ret < 0)
-			goto i2c_exit;
-
 	} else {
 		/* Combined write then read message */
 		ret = ft260_i2c_write_read(dev, msgs);
-		if (ret < 0)
-			goto i2c_exit;
 	}
 
-	ret = num;
-i2c_exit:
 	hid_hw_power(hdev, PM_HINT_NORMAL);
-	mutex_unlock(&dev->lock);
-	return ret;
+	return ret < 0 ? ret : num;
 }
 
 static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
@@ -1057,12 +1045,11 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 
 	ft260_dbg("smbus size %d\n", size);
 
-	mutex_lock(&dev->lock);
+	guard(mutex)(&dev->lock);
 
 	ret = hid_hw_power(hdev, PM_HINT_FULLON);
 	if (ret < 0) {
 		hid_err(hdev, "power management error: %d\n", ret);
-		mutex_unlock(&dev->lock);
 		return ret;
 	}
 
@@ -1080,7 +1067,7 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 			ret = ft260_smbus_write(dev, addr, cmd, NULL, 0,
 						FT260_FLAG_START);
 			if (ret)
-				goto smbus_exit;
+				break;
 
 			ret = ft260_i2c_read(dev, addr, &data->byte, 1,
 					     FT260_FLAG_START_STOP_REPEATED);
@@ -1094,7 +1081,7 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 			ret = ft260_smbus_write(dev, addr, cmd, NULL, 0,
 						FT260_FLAG_START);
 			if (ret)
-				goto smbus_exit;
+				break;
 
 			ret = ft260_i2c_read(dev, addr, (u8 *)&data->word, 2,
 					     FT260_FLAG_START_STOP_REPEATED);
@@ -1121,12 +1108,12 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 			ret = ft260_smbus_write(dev, addr, cmd, NULL, 0,
 						FT260_FLAG_START);
 			if (ret)
-				goto smbus_exit;
+				break;
 
 			ret = ft260_i2c_read(dev, addr, &count, 1,
 					     FT260_FLAG_START_REPEATED);
 			if (ret)
-				goto smbus_exit;
+				break;
 
 			if (count == 0 || count > I2C_SMBUS_BLOCK_MAX) {
 				hid_warn(hdev,
@@ -1134,7 +1121,7 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 					 count, addr);
 				ft260_i2c_abort(dev, addr);
 				ret = -EPROTO;
-				goto smbus_exit;
+				break;
 			}
 
 			data->block[0] = count;
@@ -1152,7 +1139,7 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 			ret = ft260_smbus_write(dev, addr, cmd, NULL, 0,
 						FT260_FLAG_START);
 			if (ret)
-				goto smbus_exit;
+				break;
 
 			ret = ft260_i2c_read(dev, addr, data->block + 1,
 					     data->block[0],
@@ -1168,9 +1155,7 @@ static int ft260_smbus_xfer(struct i2c_adapter *adapter, u16 addr, u16 flags,
 		ret = -EOPNOTSUPP;
 	}
 
-smbus_exit:
 	hid_hw_power(hdev, PM_HINT_NORMAL);
-	mutex_unlock(&dev->lock);
 	return ret;
 }
 
@@ -1281,21 +1266,20 @@ static int ft260_gpio_set(struct gpio_chip *gc, u32 offset, int value)
 
 	ft260_dbg("offset %d val %d\n", offset, value);
 
-	mutex_lock(&dev->lock);
+	guard(mutex)(&dev->lock);
 
 	if (!(dev->gpio_en & BIT(offset))) {
 		hid_err(hdev, "%s: wrong pin function %d\n", __func__, offset);
-		ret = -EINVAL;
-		goto exit;
+		return -EINVAL;
 	}
 
-	mutex_lock(&dev->chip->gpio_lock);
+	guard(mutex)(&dev->chip->gpio_lock);
 
 	ret = ft260_hid_feature_report_get(hdev, FT260_GPIO, (u8 *)&buf,
 					   sizeof(buf));
 	if (unlikely(ret < 0)) {
 		hid_err(hdev, "%s: cannot get GPIO: %d\n", __func__, ret);
-		goto unlock;
+		return ret;
 	}
 
 	rep.report = FT260_GPIO;
@@ -1321,15 +1305,10 @@ static int ft260_gpio_set(struct gpio_chip *gc, u32 offset, int value)
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&rep, sizeof(rep));
 	if (unlikely(ret < 0)) {
 		hid_err(hdev, "%s: cannot set GPIO: %d\n", __func__, ret);
-		goto unlock;
+		return ret;
 	}
 
-	ret = 0;
-unlock:
-	mutex_unlock(&dev->chip->gpio_lock);
-exit:
-	mutex_unlock(&dev->lock);
-	return ret;
+	return 0;
 }
 
 /*
@@ -1346,12 +1325,12 @@ static int ft260_gpio_pin_set(struct ft260_device *dev, u32 offset,
 	struct ft260_gpio_write_request_report *rep;
 	struct hid_device *hdev = dev->hdev;
 
-	mutex_lock(&dev->chip->gpio_lock);
+	guard(mutex)(&dev->chip->gpio_lock);
 
 	ret = ft260_hid_feature_report_get(hdev, FT260_GPIO, (u8 *)&buf, sizeof(buf));
 	if (unlikely(ret < 0)) {
 		hid_err(hdev, "%s: cannot get GPIO: %d\n", __func__, ret);
-		goto unlock;
+		return ret;
 	}
 
 	rep = (struct ft260_gpio_write_request_report *)&buf;
@@ -1385,19 +1364,15 @@ static int ft260_gpio_pin_set(struct ft260_device *dev, u32 offset,
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)rep, sizeof(*rep));
 	if (unlikely(ret < 0)) {
 		hid_err(hdev, "%s: cannot set GPIO: %d\n", __func__, ret);
-		goto unlock;
+		return ret;
 	}
 
-	ret = 0;
-unlock:
-	mutex_unlock(&dev->chip->gpio_lock);
-	return ret;
+	return 0;
 }
 
 static int ft260_gpio_direction_set(struct gpio_chip *gc, u32 offset,
 				    int value, int direction)
 {
-	int ret;
 	struct ft260_device *dev = gpiochip_get_data(gc);
 	struct hid_device *hdev = dev->hdev;
 
@@ -1408,17 +1383,14 @@ static int ft260_gpio_direction_set(struct gpio_chip *gc, u32 offset,
 
 	ft260_dbg("offset %d val %d direction %d\n", offset, value, direction);
 
-	mutex_lock(&dev->lock);
+	guard(mutex)(&dev->lock);
 
 	if (!(dev->gpio_en & BIT(offset))) {
 		hid_err(hdev, "%s: wrong pin function %d\n", __func__, offset);
-		ret = -EIO;
-	} else {
-		ret = ft260_gpio_pin_set(dev, offset, value, direction);
+		return -EIO;
 	}
 
-	mutex_unlock(&dev->lock);
-	return ret;
+	return ft260_gpio_pin_set(dev, offset, value, direction);
 }
 
 static int ft260_gpio_direction_output(struct gpio_chip *gc,
@@ -1745,7 +1717,7 @@ static int ft260_i2c_clock_parse(const char *buf, unsigned int base, u16 *clock)
 			rep.name = conv(name);				       \
 			rep.report = id;				       \
 			rep.request = req;				       \
-			mutex_lock(&dev->lock);				       \
+			guard(mutex)(&dev->lock);			       \
 			ret = ft260_hid_feature_report_set(hdev, (u8 *)&rep,   \
 							   sizeof(rep));       \
 			if (ret < 0)					       \
@@ -1754,7 +1726,6 @@ static int ft260_i2c_clock_parse(const char *buf, unsigned int base, u16 *clock)
 				func(hdev, req, name);			       \
 				ret = count;				       \
 			}						       \
-			mutex_unlock(&dev->lock);			       \
 		} else {						       \
 			ret = -EINVAL;					       \
 		}							       \
@@ -1916,9 +1887,8 @@ static void ft260_uart_port_remove(struct ft260_device *port)
 	 * Before the hangup: an open that has not set port->tty yet
 	 * cannot be hung up, so its activate must see the flag.
 	 */
-	mutex_lock(&port->lock);
-	port->removed = true;
-	mutex_unlock(&port->lock);
+	scoped_guard(mutex, &port->lock)
+		port->removed = true;
 
 	/*
 	 * Shut down, not delete: a tty call before the hangup below
@@ -1941,16 +1911,14 @@ static struct ft260_device *ft260_uart_port_get(int index)
 	if (index >= UART_COUNT_MAX)
 		return NULL;
 
-	mutex_lock(&ft260_uart_ports_lock);
+	guard(mutex)(&ft260_uart_ports_lock);
 	port = xa_load(&ft260_uart_ports, index);
 	if (port) {
-		mutex_lock(&port->lock);
-		removed = port->removed;
-		mutex_unlock(&port->lock);
+		scoped_guard(mutex, &port->lock)
+			removed = port->removed;
 		if (removed || !tty_port_get(&port->port))
 			port = NULL;
 	}
-	mutex_unlock(&ft260_uart_ports_lock);
 
 	return port;
 }
@@ -1982,38 +1950,35 @@ static void ft260_uart_hangup(struct tty_struct *tty)
 static int ft260_uart_transmit_chars(struct ft260_device *port)
 {
 	struct hid_device *hdev = port->hdev;
-	struct tty_struct *tty;
 	struct ft260_uart_write_request_report *rep;
-	unsigned long flags;
 	int len, ret = 0;
 
-	tty = tty_port_tty_get(&port->port);
-	if (!tty)
-		return -EINVAL;
-
 	rep = (struct ft260_uart_write_request_report *)port->uart_wr_buf;
 
-	while ((len = kfifo_out_spinlocked(&port->port.xmit_fifo, rep->data,
-					   FT260_WR_UART_DATA_MAX,
-					   &port->xmit_fifo_lock)) > 0) {
-		rep->report = FT260_UART_DATA_REPORT_ID(len);
-		rep->length = len;
+	scoped_guard(tty_port_tty, &port->port) {
+		while ((len = kfifo_out_spinlocked(&port->port.xmit_fifo,
+						   rep->data,
+						   FT260_WR_UART_DATA_MAX,
+						   &port->xmit_fifo_lock)) > 0) {
+			rep->report = FT260_UART_DATA_REPORT_ID(len);
+			rep->length = len;
+
+			ret = ft260_hid_output_report(hdev, (u8 *)rep, len + 2);
+			if (ret < 0) {
+				/* Nothing sends the rest, and tcdrain() waits */
+				guard(spinlock_irqsave)(&port->xmit_fifo_lock);
+				kfifo_reset(&port->port.xmit_fifo);
+				break;
+			}
 
-		ret = ft260_hid_output_report(hdev, (u8 *)rep, len + 2);
-		if (ret < 0) {
-			/* Nothing sends the rest, and tcdrain() waits */
-			spin_lock_irqsave(&port->xmit_fifo_lock, flags);
-			kfifo_reset(&port->port.xmit_fifo);
-			spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
-			break;
+			port->icount.tx += len;
 		}
 
-		port->icount.tx += len;
+		tty_wakeup(scoped_tty());
+		return ret < 0 ? ret : 0;
 	}
 
-	tty_wakeup(tty);
-	tty_kref_put(tty);
-	return ret < 0 ? ret : 0;
+	return -EINVAL;
 }
 
 static void ft260_uart_tx_work(struct work_struct *work)
@@ -2061,37 +2026,25 @@ static ssize_t ft260_uart_write(struct tty_struct *tty, const u8 *buf,
 static unsigned int ft260_uart_write_room(struct tty_struct *tty)
 {
 	struct ft260_device *port = tty->driver_data;
-	unsigned long flags;
-	unsigned int room;
 
-	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
-	room = kfifo_avail(&port->port.xmit_fifo);
-	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
-
-	return room;
+	guard(spinlock_irqsave)(&port->xmit_fifo_lock);
+	return kfifo_avail(&port->port.xmit_fifo);
 }
 
 static unsigned int ft260_uart_chars_in_buffer(struct tty_struct *tty)
 {
 	struct ft260_device *port = tty->driver_data;
-	unsigned long flags;
-	unsigned int len;
-
-	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
-	len = kfifo_len(&port->port.xmit_fifo);
-	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
 
-	return len;
+	guard(spinlock_irqsave)(&port->xmit_fifo_lock);
+	return kfifo_len(&port->port.xmit_fifo);
 }
 
 static void ft260_uart_flush_buffer(struct tty_struct *tty)
 {
 	struct ft260_device *port = tty->driver_data;
-	unsigned long flags;
 
-	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
-	kfifo_reset(&port->port.xmit_fifo);
-	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
+	scoped_guard(spinlock_irqsave, &port->xmit_fifo_lock)
+		kfifo_reset(&port->port.xmit_fifo);
 
 	tty_wakeup(tty);
 }
@@ -2106,11 +2059,9 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 	bool wakeup_workaraund = false;
 	int ret;
 
-	mutex_lock(&port->lock);
-	if (port->removed) {
-		mutex_unlock(&port->lock);
+	guard(mutex)(&port->lock);
+	if (port->removed)
 		return -ENODEV;
-	}
 
 	memset(&req, 0, sizeof(req));
 
@@ -2146,14 +2097,10 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 
 	baud = tty_termios_baud_rate(termios);
 	if (baud == 0 || baud < FT260_UART_CFG_BAUD_MIN || baud > FT260_UART_CFG_BAUD_MAX) {
-		struct tty_struct *tty = tty_port_tty_get(&port->port);
-
 		hid_err(hdev, "invalid baud rate %d\n", baud);
 		baud = 9600;
-		if (tty) {
-			tty_encode_baud_rate(tty, baud, baud);
-			tty_kref_put(tty);
-		}
+		scoped_guard(tty_port_tty, &port->port)
+			tty_encode_baud_rate(scoped_tty(), baud, baud);
 	}
 	if (baud > FT260_UART_EN_PW_SAVE_BAUD)
 		wakeup_workaraund = true;
@@ -2186,7 +2133,6 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 	else
 		ft260_gpio_en_update(hdev, FT260_SET_UART_MODE, req.flow_ctrl);
 
-	mutex_unlock(&port->lock);
 	return ret;
 }
 
@@ -2219,14 +2165,12 @@ static int ft260_uart_tiocmget(struct tty_struct *tty)
 	int gpios, ret = 0;
 	u16 gpio_en;
 
-	mutex_lock(&port->lock);
-	if (port->removed) {
-		mutex_unlock(&port->lock);
+	guard(mutex)(&port->lock);
+	if (port->removed)
 		return -ENODEV;
-	}
+
 	gpio_en = port->gpio_en;
 	gpios = ft260_gpio_get_all(&port->gc, FT260_GPIO_VALUE);
-	mutex_unlock(&port->lock);
 	if (gpios < 0)
 		return gpios;
 
@@ -2267,11 +2211,9 @@ static int ft260_uart_tiocmset(struct tty_struct *tty,
 	struct hid_device *hdev = port->hdev;
 	unsigned int mask = 0;
 
-	mutex_lock(&port->lock);
-	if (port->removed) {
-		mutex_unlock(&port->lock);
+	guard(mutex)(&port->lock);
+	if (port->removed)
 		return -ENODEV;
-	}
 
 	if (ft260_uart_pins_are_gpio(port->gpio_en, FT260_GPIO_UART_RTS_CTS))
 		mask |= TIOCM_RTS;
@@ -2279,19 +2221,16 @@ static int ft260_uart_tiocmset(struct tty_struct *tty,
 		mask |= TIOCM_DTR;
 	set &= mask;
 	clear &= mask;
-	if (!(set | clear)) {
-		mutex_unlock(&port->lock);
+	if (!(set | clear))
 		return 0;
-	}
 
-	mutex_lock(&port->chip->gpio_lock);
+	guard(mutex)(&port->chip->gpio_lock);
 
 	ret = ft260_hid_feature_report_get(hdev, FT260_GPIO, (u8 *)&buf,
 					   sizeof(buf));
 	if (unlikely(ret < 0)) {
 		hid_err(hdev, "%s: cannot get GPIO: %d\n", __func__, ret);
-		ret = -EIO;
-		goto unlock;
+		return -EIO;
 	}
 
 	rep.report = FT260_GPIO;
@@ -2313,15 +2252,10 @@ static int ft260_uart_tiocmset(struct tty_struct *tty,
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&rep, sizeof(rep));
 	if (unlikely(ret < 0)) {
 		hid_err(hdev, "%s: cannot set GPIO: %d\n", __func__, ret);
-		ret = -EIO;
-		goto unlock;
+		return -EIO;
 	}
 
-	ret = 0;
-unlock:
-	mutex_unlock(&port->chip->gpio_lock);
-	mutex_unlock(&port->lock);
-	return ret;
+	return 0;
 }
 
 static int ft260_uart_install(struct tty_driver *driver, struct tty_struct *tty)
@@ -2464,19 +2398,15 @@ static int ft260_uart_port_activate(struct tty_port *tport, struct tty_struct *t
 	int baudrate;
 	struct ft260_get_uart_settings_report cfg;
 	struct ft260_device *port = container_of(tport, struct ft260_device, port);
-	unsigned long flags;
 
-	mutex_lock(&port->lock);
-	if (port->removed) {
-		mutex_unlock(&port->lock);
+	guard(mutex)(&port->lock);
+	if (port->removed)
 		return -ENODEV;
-	}
 
 	set_bit(TTY_IO_ERROR, &tty->flags);
 
-	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
-	kfifo_reset(&port->port.xmit_fifo);
-	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
+	scoped_guard(spinlock_irqsave, &port->xmit_fifo_lock)
+		kfifo_reset(&port->port.xmit_fifo);
 
 	clear_bit(TTY_IO_ERROR, &tty->flags);
 
@@ -2487,10 +2417,8 @@ static int ft260_uart_port_activate(struct tty_port *tport, struct tty_struct *t
 	 * reactivate the wakeup workaround if needed.
 	 */
 	ret = ft260_get_uart_settings(port->hdev, &cfg);
-	if (ret) {
-		mutex_unlock(&port->lock);
+	if (ret)
 		return ret;
-	}
 
 	baudrate = get_unaligned_le32(&cfg.baudrate);
 	ft260_uart_wakeup_workaraund_enable(port,
@@ -2502,7 +2430,6 @@ static int ft260_uart_port_activate(struct tty_port *tport, struct tty_struct *t
 		mod_timer(&port->wakeup_timer, jiffies +
 			  msecs_to_jiffies(FT260_WAKEUP_NEEDED_AFTER_MS));
 
-	mutex_unlock(&port->lock);
 	return 0;
 }
 
@@ -2517,9 +2444,8 @@ static void ft260_uart_port_destroy(struct tty_port *tport)
 	 * with the same index would find it.
 	 */
 	if (port->index != FT260_UART_INDEX_INVALID) {
-		mutex_lock(&ft260_uart_ports_lock);
+		guard(mutex)(&ft260_uart_ports_lock);
 		xa_erase(&ft260_uart_ports, port->index);
-		mutex_unlock(&ft260_uart_ports_lock);
 	}
 
 	ft260_chip_put(port->chip);
@@ -2719,9 +2645,8 @@ static struct workqueue_struct *ft260_reset_wq;
 
 static void ft260_chip_reset_done(struct ft260_chip *chip)
 {
-	mutex_lock(&ft260_chip_list_lock);
+	guard(mutex)(&ft260_chip_list_lock);
 	chip->reset_pending = false;
-	mutex_unlock(&ft260_chip_list_lock);
 }
 
 /*
@@ -2737,14 +2662,11 @@ static void ft260_chip_reset_done(struct ft260_chip *chip)
  */
 static bool ft260_chip_probe_begin(struct ft260_chip *chip)
 {
-	bool pending;
-
-	mutex_lock(&ft260_chip_list_lock);
-	pending = chip->reset_pending;
-	if (!pending)
-		atomic_inc(&chip->probes);
-	mutex_unlock(&ft260_chip_list_lock);
-	return !pending;
+	guard(mutex)(&ft260_chip_list_lock);
+	if (chip->reset_pending)
+		return false;
+	atomic_inc(&chip->probes);
+	return true;
 }
 
 static void ft260_chip_probe_end(struct ft260_chip *chip)
@@ -2862,10 +2784,10 @@ static int ft260_schedule_reset(struct usb_interface *usbif)
 		return -ENOMEM;
 	}
 
-	mutex_lock(&ft260_chip_list_lock);
-	pending = chip->reset_pending;
-	chip->reset_pending = true;
-	mutex_unlock(&ft260_chip_list_lock);
+	scoped_guard(mutex, &ft260_chip_list_lock) {
+		pending = chip->reset_pending;
+		chip->reset_pending = true;
+	}
 	if (pending) {
 		ft260_chip_put(chip);
 		kfree(rw);
@@ -3150,7 +3072,6 @@ static int ft260_raw_event(struct hid_device *hdev, struct hid_report *report,
 {
 	struct ft260_device *dev = hid_get_drvdata(hdev);
 	struct ft260_input_report *xfer = (void *)data;
-	unsigned long irqflags;
 
 	if (size < offsetof(struct ft260_input_report, data)) {
 		hid_err(hdev, "short report %d\n", size);
@@ -3166,7 +3087,8 @@ static int ft260_raw_event(struct hid_device *hdev, struct hid_report *report,
 
 	if (xfer->report >= FT260_I2C_REPORT_MIN &&
 	    xfer->report <= FT260_I2C_REPORT_MAX) {
-		bool complete_read;
+		bool complete_read = false;
+		bool valid = false;
 
 		ft260_dbg("i2c resp: rep %#02x len %d size %d\n",
 			  xfer->report, xfer->length, size);
@@ -3175,23 +3097,23 @@ static int ft260_raw_event(struct hid_device *hdev, struct hid_report *report,
 		 * Hold read_lock so a timed-out ft260_i2c_read() cannot
 		 * clear read_buf between the NULL check and the memcpy.
 		 */
-		spin_lock_irqsave(&dev->read_lock, irqflags);
+		scoped_guard(spinlock_irqsave, &dev->read_lock) {
+			valid = dev->read_buf &&
+				xfer->length <= dev->read_len - dev->read_idx;
+			if (valid) {
+				memcpy(&dev->read_buf[dev->read_idx],
+				       &xfer->data, xfer->length);
+				dev->read_idx += xfer->length;
+				complete_read = dev->read_idx == dev->read_len;
+			}
+		}
 
-		if ((dev->read_buf == NULL) ||
-		    (xfer->length > dev->read_len - dev->read_idx)) {
-			spin_unlock_irqrestore(&dev->read_lock, irqflags);
+		if (!valid) {
 			hid_err(hdev, "unexpected report %#02x, length %d\n",
 				xfer->report, xfer->length);
 			return -1;
 		}
 
-		memcpy(&dev->read_buf[dev->read_idx], &xfer->data,
-		       xfer->length);
-		dev->read_idx += xfer->length;
-		complete_read = dev->read_idx == dev->read_len;
-
-		spin_unlock_irqrestore(&dev->read_lock, irqflags);
-
 		if (complete_read)
 			complete(&dev->wait);
 
-- 
2.43.0

