Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078116;
	b=c/N30YvVvKO8zVYyH0tdu9LOzG5Us61M0jLWtUnz4cSb4yMAzOMLAU3hSY4EiSPWAa0p
	 jsXPekQDULAQaKz32to/ZkXektuI/H8Seabxyi6PRoyTVZcjIIvu5s/ybuq+YfrPADPtV
	 93hp/HPoeW63RqvXHYx0v25ifgbgISm+CdX17uAk7BxuHX9tIcqXE1/Jy3ceXsijHTQdn
	 u/Fh5zCF7CUASU3WBgkcHOzekjbciXud+tY+M6PRerDADnJo3fKMtatncN4WqHgt1uF4P
	 7leOKNIdUYgV1Gkj8p6nvgUvwR00iBr8qeT+slPxLrkFjr11/DSuYDjsSQcu1bSqdiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078116;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+SfWo/q6189iCSO3gQOKgY9bvGvEy+nbl/jr1crNFg8=;
	b=r0fe2IsuEJwDfV2TjbllaoO5A8/3SxoLUUF5p08Ub0LGhyZ2KMzkBUMQaYeyVkD0dAz6
	 tZA4+viC/bnLK1GzU6eXo5sT6u/VgvRtxnKhez+IKnYAokst6S4HcSVCrtlcq3NQF/WbZ
	 MyXp1G2AZVFh6oa5w2JWsENNHF+macoyrNHOnn1GsuVCrBPWqBhg0SpfpAPAX7rRkS9+q
	 WgqrIZGNr2QXwII5BsrNd7RQBn2jkrF67dz9RGYpCwS/YbEJAorNJoUdrP81L1JpYo3XU
	 ohpvVEo4Yl3/HUSQdfa9ozgD/fMydV5o8doicx6JmPyl9igiwZKKGC/IP8i4CRRV8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=IxiP2N51;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C0C606A31A;
	Sat, 12 Dec 2026 12:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=IxiP2N51
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797078112;
	bh=+SfWo/q6189iCSO3gQOKgY9bvGvEy+nbl/jr1crNFg8=;
	h=From:To:Cc:Subject:Date;
	b=IxiP2N51BSQ9c2x2JOFoR39q3zwBTwWA76E/Wxg/axWM03Hq5FSTTKy9doLvPiPps
	 ND6uqMggloMV+MaliqlhFUuJs2Hsz19a47OeMHbLoQYtBMacDYyGwLUYjBjl5Ka28y
	 SlfupGo9DffTWj1PbqhQ5Shkw/RFzt9QGqTDIuak=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 571AF2E0; Sat, 12 Dec 2026 20:21:49 +0800
X-QQ-mid: xmsmtpt1797078109ts2rzal8a
Message-ID: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+PybS1b0StvKn8WWWomkrJBTHeXVC7R2osXMRIcGdBnyRUV6ieY
	 M7U7bW2lmRsr4Itoomkhha56JvCe/DWlaq/PznTKUB3wyqo1Ho/hb/DLf7MN351GbECe+V4ZsNBN
	 ei9QCaSkRkK8Hs5u4z0/UobwgGZbtAqDfERXywDucjTDOjBIaM0p41iivZgYBUDwfC6AnFCbCTqb
	 1eLD/Xzpef21qsKOi7R6zxN/5oQjSmmRQJ2ojWOc7VX3dgFJEhYcnaWgW5LRzFe1+t/20+qw21aX
	 YC+vzYM0Su0AvCOP8cenzHHBvCoKp/mJmMPgNSQyySH7oyPc8yJLOEApwxVz5qN6ZCasSXcDnl+R
	 uvt8RjZN6tT7dt6s73qmomrfTKv07o4X3QqcYat1so16EtGDEwhRMhz6zh+AGaPOkH+4i4JqIZWK
	 JjKPBh22Jfi9OfbAhAZa7Fp+fb2qAXDsHKG6HIqKk3Qz4JSBbshTLSRHxlwDkWXBqlfZnezQLcEb
	 xnj87GUUCOCxG2yArnnXfPsuQLsn/iZaASTIpG4leiiWwrBHQQr3c5TOsqgQIzUT4NYLLrFzcPaP
	 NbxJGLIoXPG9OJa0Y0wE34oqmY+I+GMxYpUaOwPCMQFBySXwEySdzGkedSu9KPhYcVhXC2AkLA93
	 kfCT6DncX6F9QswbKJAxJQSMD9I6Qu2WcCBIZ1OYiQE1CkI1z7IBWyWDamhJpX2IR3cPTb6CUUx5
	 Z3pb/Mo0beMZGxrffNZ1eLy68j1LRMs7Z+S3jR0rlYr24zn/9bXYYZXYBXL17By34Kxv/DwCgrhf
	 rXxmvtj/I04FCRRkZcqCMOx8WKGaLpYtoyldOY1d7j/uZ1bqIyBXqsh39mHLYr+RNRKxh4ndiLNV
	 ECLshP+/dy7033AGmRskt4vyPZOR2YeOk1slGRhLBMnoOj1OcL/DqrcBco2Y7/b3aUPQ9Mq1HIR/
	 SecJl5/PYIOFxgTHep5C1Je/JhRS6606KyZRFn9qZsSHVutVtbsk8LWgt7v848ZfjH0NwLTM/xiX
	 5u/icWGWdVsbRCwT9+4qRftll6QLh70iBbDilt2BGUbQqpNFc+COPZEAfOQh4Cxau6TVoDBsRZpJ
	 XKmXKanmMW+sDLVIJnuO5ktii3lh+Ev2Qb3nL0
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Liviu Dudau <liviu.dudau@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] serial: mps2-uart: unregister the UART port on removal
Date: Sat, 12 Dec 2026 12:21:47 +0000
X-OQ-MSGID: <20261212122147.2156435-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

The MPS2 UART driver suppresses the sysfs bind and unbind attributes,
but its platform device can still be removed. Without a remove
callback, devres frees the mps2_uart_port while the UART port remains
registered. A subsequent open of the tty can dereference the freed port.

  BUG: KASAN: slab-use-after-free in uart_port_activate+0x76/0x180
  Call Trace:
   uart_port_activate+0x76/0x180
   tty_port_open+0x152/0x280
   uart_open+0x39/0x80
   tty_open+0x26a/0xe40
   chrdev_open+0x1d9/0x500
   do_dentry_open+0x490/0xcc0

Call uart_remove_one_port() before devres releases the port and remove
the corresponding entry from ports_idr so that the port number can be
reused.

Fixes: ce87122911f8 ("serial: mps2-uart: make driver explicitly non-modular")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux v7.4-rc6 (292ac9b693fa) in QEMU with a synthetic
platform device. Without the fix, opening the tty after device removal
triggered a KASAN slab-use-after-free in uart_port_activate(), followed
by a page fault in mps2_uart_startup().

With the fix, the tty node disappeared after device removal and open()
returned ENOENT in all three runs. Repeated device registration and
removal cycled through ttyMPS1, ttyMPS2 and ttyMPS0, confirming that
the port number could be reused.

A reproducer is available privately on request.

 drivers/tty/serial/mps2-uart.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/tty/serial/mps2-uart.c b/drivers/tty/serial/mps2-uart.c
--- a/drivers/tty/serial/mps2-uart.c
+++ b/drivers/tty/serial/mps2-uart.c
@@ -608,8 +608,17 @@
 };
 #endif
 
+static void mps2_serial_remove(struct platform_device *pdev)
+{
+	struct mps2_uart_port *mps_port = platform_get_drvdata(pdev);
+
+	uart_remove_one_port(&mps2_uart_driver, &mps_port->port);
+	idr_remove(&ports_idr, mps_port->port.line);
+}
+
 static struct platform_driver mps2_serial_driver = {
 	.probe = mps2_serial_probe,
+	.remove = mps2_serial_remove,
 
 	.driver = {
 		.name = DRIVER_NAME,

