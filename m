Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112967;
	b=jpvKTvdRGDqWtGX+XXDhpxKuxN5uRFjPM8Allv+YesUe4otIcRp87eumdNqgBfdVYBtg
	 dKjsFrt/20CvhuedqSWhB7VA2T0EY9W8FaDqrL91RN7HHXE9Z2yxrxPzO8r3cV0ODEbvK
	 CRa9YDIm9nZDrCG66VrMm4vhoVf0lLBnGXldk+2YpjMPfZdJGchwRVEfCo1wzIR1oAQCC
	 7bFF8q6TNFDTKvCigZwkvytRAhbW5UPyZGnxbFDQ9C5vQ/kjnJcERR5/MOGyAOHiaILJY
	 JmoiG4RRizvYBCPafYkU3M0QadTg4GyEBSXkVS6eEj/sGpCXZr2T1FshUMeg9FX5TgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
	b=HTvFBNHbxqt1pHA/1JCHQr03ONjBPCjTbTxAwBCX76gIe6hyXNlgOGl2CaOjIiVBo9IM
	 lyOOvQxfDRxiPhBilCJztH5xx/B+igx4fw+EsFwwLuQA/JTd0UpspwpP6ZuNgEu81NBi9
	 7/rhdpnDR6/896O7626Ri2s2CN8GsvjZCVLhHewLgPl0qe++VpZQTqvqnQ2mc7yxNBgKK
	 dtLjudOLTyGYcKgNtKLvjjTgelwbz/+DwGc+1oIO+wcaB9NKTHtd45FAPu3Oob4OhPu/S
	 CQBOiiqqZ6H0A5KRePaHegXEK+0XF1XggyEg6LKPz2j3ZdnHLxCEA9bDbdhUmRQ6HNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6t5pSLr;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5035A606A6BB
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 22:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5035A606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6t5pSLr
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1057983f8f.3
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 14:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112965; x=1797717765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
        b=Y6t5pSLrgEheccOjrqWYjW6sQYT5+GB/qU8efH/anrKfd8D7QyloOn+e3BVXFCWpjy
         21JZRDJFfKUUjo5sevI2mYJPI+bXQ/IdVSkfbVZ45+b83RR5fHJnnwddc/yoWaS6nMiq
         xreIYPN5AwRJNt08QhTyQLSt7bX9CU4x+cGWuc7uk57mbosexnpNa7qy+r+SrTyObidi
         8k6JgToxFqUzdZtmx1noGNptt5YbTtsUGeq2JR6Kv64Cl08hhovKY7UWJDCMCOVsIduS
         /j2Q+Rwq2NLBmIQ1aXX5W++JPlupGNVEu4c3JFmSfquiMyIpW2cZEBDy3Q6CGJ1cFxJB
         3+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112965; x=1797717765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TpOh71P0sxxJNqrjnLpJimffUZs+xVs2bpFELXEcYTY=;
        b=xhhDEK808wNXoNwaoelqlcvJJUtqWleAFci/GMptQlQsNjBDFYo1NHH28p+Sefz14T
         99gCzwJl3VuxLsyLG9Q43VEk4W3t6d/0/+v6qzVkNrVdUTvudbo65EbrgTgE6xTcG9B3
         RmuMfdZnHXY6faI/3NqUF4p/hT1/38uj44aHahlcLSaTuDGNWviYO46PPD9l63PRXbOX
         xXsKfInk2iyvrihTyEKd2tUY5p40RrVvs6LIQVJhAXaq//oECJMhfdxDPb9me02M5D3R
         fFsDbLvufB9ycNyuOI5mcquFqgQibZn9X8c8pyhdu6c1r8GLj1ElH+ozv2IOcShjaeVS
         aP0w==
X-Forwarded-Encrypted: i=1; AL+hErH7QGHXfNY3DA8trpYAFlysPgZX5xV/bV1OTBt6LJz9Gs8K9U3Tg0nkrGvoQwTTVZIjMNL0Bcq2Zm/ggz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa4Af+Kod0GvlkouOZhEyDLNIAhMzPj3HRGqogyJdwguuLest9
	3enkfpKLHGCwH1HQQ8VI2anIU2e+sCA76BRlcm2e32Fzfou3eYiVrHzm
X-Gm-Gg: AZFdTZdyFDP4tJvi3FIgQO/E+dXPvK6F1jj+8F1VGq11wYrTV7lQ65nJpIrNfM49M44
	quSpx+BC7Fgd7sV6TmToLezDf1OOHbDKbjomFluwFRUTWhqQmK8Aji/Uz62cJaQzbz7RtsnGrB8
	aI7iMTG9bajhPo/HDzZ9bTCHg8ZatEVTrlfToJ+AWYZybGA0bgZTaTLNLrzixLa8dh0BwEKcWTP
	j5ssbQJJKwS6ghH5A/R+Hh3QSPiFJAAcnt6uf++N/CyRMNCDlpSK12KeNFJvSLPLVf1JRQ3T0LL
	4+nvJfwOonMBJgCLRLzJshfa+RcEVQ/bxTvepfqKGWWopzXPIj7HB3QleSnPcvIrvRI7YE5tm1E
	mTpu5iHj5HhwtxZCaitP17OKSogTZRVwLYCw/DRqPhSMR6OEpcTPk3WZymFWZPWiQNPMorRBhho
	H6YmRGYLfRzcFSk4bzhzbBltSLC0+Zq8cU+qIR2aX0SV+e1HbZUSc1UExIfL2d5IeVlbwxRkkjL
	Ajwv96soCWgRELry4da/wZtl03dAqQHH3ERFTnmljKlnCUaYd7EuKxa0fjVgss22RrkPm8bUyiF
	JH85vlU7rm9/xSzSPMblKpCIGGp/0ggF8FMdo9lebYGrd/ozmmKcjxwWOubb+a6ZXtETp14=
X-Received: by 2002:a05:6000:45c7:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e4e7428e1bmr3315121f8f.29.1797112964599;
        Sat, 12 Dec 2026 14:02:44 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:44 -0800 (PST)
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
Subject: [PATCH v5 06/16] HID: ft260: i2c: reduce bus errors and transfer traces print severity
Date: Sun, 13 Dec 2026 00:02:12 +0200
Message-ID: <20261212220222.26874-7-michael.zaidman@gmail.com>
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

The driver logged errors when the FT260 reported an I2C bus error or
when ft260_i2c_write / ft260_smbus_write failed after such a status.
That was meant to flag unexpected failures, but bus scans (i2cdetect,
HWMON discovery, transceiver monitoring, and similar) hit missing
devices routinely and should not fill dmesg with lines such as:

  ft260 0003:0403:6030.0001: ft260_i2c_write: failed with -5

Keep returning -EIO, but print those via ft260_dbg. Still use hid_err in
ft260_hid_output_report_check_status for actual HID/USB transport
failures, which are genuine errors. Its text becomes "failed with %d",
the same as in the write paths.

ft260_i2c_write_read() printed the read offset and the lengths of each
write-read transfer with pr_info(). Print this trace via ft260_dbg too.

Drop the extra __func__ from the new ft260_dbg calls; the helper
already prints the function name.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the write-path messages
printed the function name twice, because ft260_dbg() already prints it.

v5:
The pr_info() to ft260_dbg() change of the transfer trace in
ft260_i2c_write_read() moved here from patch 1 (suggested by Jiri
Slaby). The transport error in ft260_hid_output_report_check_status()
keeps hid_err(); its text becomes "failed with %d". The subject names
the trace too, because the trace is not a bus error.
---
 drivers/hid/hid-ft260.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 3faf2ce7f681..7c3245a76b89 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -555,7 +555,7 @@ static int ft260_xfer_status(struct ft260_device *dev, u8 bus_busy)
 	 * to 1, bit 1 is also set to 1.
 	 */
 	if (report.bus_status & FT260_I2C_STATUS_ERROR) {
-		hid_err(hdev, "i2c bus error: %#02x\n", report.bus_status);
+		ft260_dbg("i2c bus error: %#02x\n", report.bus_status);
 		return -EIO;
 	}
 
@@ -589,8 +589,7 @@ static int ft260_hid_output_report_check_status(struct ft260_device *dev,
 
 	ret = ft260_hid_output_report(hdev, data, len);
 	if (ret < 0) {
-		hid_err(hdev, "%s: failed to start transfer, ret %d\n",
-			__func__, ret);
+		hid_err(hdev, "%s: failed with %d\n", __func__, ret);
 		ft260_i2c_reset(hdev);
 		return ret;
 	}
@@ -630,7 +629,6 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 			   int len, u8 flag)
 {
 	int ret, wr_len, idx = 0;
-	struct hid_device *hdev = dev->hdev;
 	struct ft260_i2c_write_request_report *rep =
 		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
 
@@ -661,7 +659,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 		ret = ft260_hid_output_report_check_status(dev, (u8 *)rep,
 							   wr_len + 4);
 		if (ret < 0) {
-			hid_err(hdev, "%s: failed with %d\n", __func__, ret);
+			ft260_dbg("failed with %d\n", ret);
 			return ret;
 		}
 
@@ -677,7 +675,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 			     u8 *data, u8 data_len, u8 flag)
 {
-	int ret = 0;
+	int ret;
 	int len = 4;
 
 	struct ft260_i2c_write_request_report *rep =
@@ -702,7 +700,7 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 
 	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
 	if (ret < 0)
-		hid_err(dev->hdev, "%s: failed with %d\n", __func__, ret);
+		ft260_dbg("failed with %d\n", ret);
 
 	return ret;
 }
@@ -823,8 +821,7 @@ static int ft260_i2c_write_read(struct ft260_device *dev, struct i2c_msg *msgs)
 		else
 			read_off = *msgs[0].buf;
 
-		pr_info("%s: off %#x rlen %d wlen %d\n", __func__,
-			read_off, rd_len, wr_len);
+		ft260_dbg("off %#x rlen %d wlen %d\n", read_off, rd_len, wr_len);
 	}
 
 	ret = ft260_i2c_write(dev, addr, msgs[0].buf, wr_len,
-- 
2.43.0

