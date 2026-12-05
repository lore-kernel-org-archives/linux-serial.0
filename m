Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796459169;
	b=U22m1lMjtaMrM85XdcBhZGflz83mckBEAvTqXHqFlZdPsUgfv+aJnlZ+ynysBZKzpA0b
	 SH9SR7BINoZevbK7iRRm4yl6K0cxcrKZ8VySMCAwwyQw4js5nbiEme0zcJnTgIzSX6xHw
	 OPTeVjSpT4TQplSFgmmYXFX2UZg5WD7G6E36qPiaSsynRWtEr/ig+ZUI7rBIxQ6c59+1N
	 cVjI3JWqHPw6kl4fK11ebZTiVPKPDDH6yX7xNmh3w2adhICAHogcUldn+NdbOviEJNG0V
	 07lEIehu3eqiMzq5nrx/mC7WPpU88AAnF3LxaDW4WzsCKokwz78lAc0oMUU8sXU79+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ulyhEBrCTOIkUz/d5vml6Gp5vFEiBjSX3PXbLEoXiMw=;
	b=sZ2fKAg+B8wEgtvormecly6E17dJge2tYPrp39UbiXWVsviWUcufiWYhNUe7tX9wOqRc
	 qtZcR7/4l1YmC/blmOoNpRfGId0iyIEM99pSRA2JK9lCjihwUJ0m50YDmK2AHrV+EHdZ7
	 GJ2BOGbgAZ7bP/0S1HoSNimHrC7X3RaTIYDDpD6o+TNqndlCKHz8hIcvnFTqdqtZkvQ1s
	 e+WwmoGQJlc0OXtUVhlA4zyNzMqNTYoe5DzpilQUFcuwn055ulak4ICg/+KoypIn9h7HT
	 JIk75+TOV1kizNGHNttmfpF/l+ng7688lgYxql5pD4xUWpZph/watDBdAOywrZvdlaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XH41GT4H;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D13E606A322
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 08:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D13E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XH41GT4H
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so1064154eec.0
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 00:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459168; x=1797063968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ulyhEBrCTOIkUz/d5vml6Gp5vFEiBjSX3PXbLEoXiMw=;
        b=XH41GT4H+JFa0wbOwR7b8kh9cjj5bIj6Pi1JIm6jgXOq2O+ZfzLeJ2mtTxn6zYMJtJ
         M+wPoNwKS9O63w0hrJPlw09QNJw21lsSeXN7UyLZPL4nIp2S5/2dH3wKOCK1w4NoAFQR
         p0N9P4LqWyyzttkv3WjN0XG+eTc6V53ekuvJ0TpD6NUJrr6okvXV8AJo4kUXark5xGQP
         2U/twyYe1z/EJ0DWjVPQfe9TVNZZkQtpx2ySAhiBMe3N7cwAqgwhJxlIVdBCCzKhf+/Q
         c2lDgmXIJlBPdgB9Lt2OPCdl0aPLwQC0JZasRJAwgQQqldnOQid9qc8nwp5XjKVv0pxO
         mL+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459168; x=1797063968;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ulyhEBrCTOIkUz/d5vml6Gp5vFEiBjSX3PXbLEoXiMw=;
        b=yGlQMVqMy6KGhRhCgIblysgoktof7SEKLLRd/qVFaMf4uGe0byXDVcep9XGSNuDAvA
         0Mt4Uz42ymaCODIGTdVoaBPNmlBWMF79u9iMtoSuuxUg+We1nSfJm3VC4CJlgW//FgOx
         57AblZgID7JLr1uHVeoeHVAVX5X06dd8VjIhn79N5pXiblMf8uiCyAr7WBmCA1GMkwEs
         Sm5cBTfyvadSRhr7lo8KA0cuxumR2C5QcD+9BFkzvDbmPNDSGYx7Iv1zEUDSwtwvtlUk
         wYVWfIt61ofbJrHRX79BWNkQiwQ3VkVOpLW/1BS0mvZOoVcISVa036EaPXDCpmpsPvqv
         JPoQ==
X-Forwarded-Encrypted: i=1; AL+hErHeYaYg49SyI5Zt2czgMQaPycFk0RF0c7X5gF8a7kwijJLaxO3OWI2E5wjxS96tcI92plco1bINAJIrRB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b3fhDGV/QPKT4NhK769+JYrY1/RYu9RusKgHc9H+q9kBIvoZz
	pnS7iK2/Vfw4rID9Ck94RRlmLKNViZ5TybcdNOOHabv77qHnP4RstcRK
X-Gm-Gg: AZFdTZdQhsNspUmrVvVxqHocaYkzFTdKoKgIOs9OBE6NfMwNPyeSm+hj18u5jAQHXHg
	2X3azaHz/EJKHc1y+jBFfv577ebRCyb9sSAkNwl7gwa6CkhGHf5H035z8ZgoeYHUt7it4x101S6
	n3zX9a1kDfTEK+XX24o508mlHRGOJESRBIRrEltm7FEHNfaYeGC5dBwG3+nMhyh6Z1JXhZqsaHn
	c8m+T8dQlT4UdWei6L7du2duIOuyScV+vCB9xRRq4wmxUYj9P9uu9+IUMDO7kCN+sN4FXJMXqtI
	yB7WlKTWsEkHc5S4Wqwybwzh9SN85c66deNtwMY7EZVJY3pTdWgZmKADbHZnFpR8Whl+aPIHCg9
	r0S5z+X0tvyS1hs9rIZRHyhK2yw/GIAdLsm/rGqDeNnjzpskP+7zDZMsb5BWinCvsVIAEINcY0A
	xxTyR0IKGBXYQ8ZEfvsgIJS6wQHzE+b8vS/0xeoNWFN8PmoBAlsRTAHah/lIQuqgxZRCdtVubW2
	QdJtG63AwbAax+uaunW37BzZUKe0Tts32mxwtfUJ11PfWnZSitR+5JlM4FuWefF4GiWNoQy1oBI
	dYBgCE9KeY219b+KIRTcY7b+zmjoFGbka6/8z2uMCNa7DczS40yMMCCc
X-Received: by 2002:a05:693c:23ca:b0:386:a915:8b97 with SMTP id 5a478bee46e88-387521537c9mr4337450eec.27.1796459168142;
        Sat, 05 Dec 2026 00:26:08 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm16276500eec.27.2026.12.05.00.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:26:07 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Osama Abdelkader <osama.abdelkader@gmail.com>,
	Pimyn Girgis <pimyn@google.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+0479f67e520e4910d370@syzkaller.appspotmail.com,
	syzbot+2430ce6b487fe0119d03@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] tty: n_tty: hold termios_rwsem in n_tty_lookahead_flow_ctrl()
Date: Sat,  5 Dec 2026 08:25:57 +0000
Message-ID: <20261205082557.3074299-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120429-sharper-approval-9326@gregkh>
References: <20261202180854.4154340-1-zhangjiayi1014@gmail.com> <2026120429-sharper-approval-9326@gregkh>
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

On Fri, Dec 04, 2026, Greg Kroah-Hartman wrote:
> What changed to cause this to be needed now?

Nothing changed. n_tty_lookahead_flow_ctrl() has read the termios and
updated ldata->lookahead_count without termios_rwsem since the
lookahead was added in 6bb6fa6908eb ("tty: Implement lookahead to
process XON/XOFF timely"), in v6.0. syzbot's first reports of the two
races are from August and September 2022. The reports in the Closes:
tags are the 5th and the 10th with these titles. syzbot closed each
earlier one as obsolete after it had not recurred for a while.

> And why the "private" syzbot reports?

Pimyn has explained how the moderation list works. The dashboard
pages show that syzbot's AI triage marked both races as benign, so
neither report was forwarded to the lists. I found them while going
through open syzbot reports on the dashboard.

For the hangup in the second report the benign rating is right:
tty_ldisc_hangup() closes the ldisc after the flush, and n_tty_close()
frees ldata. The other cases need backed-up input, because only then
does the lookahead run, and a concurrent TCIFLUSH or TCSETS. After
TCIFLUSH, a lost reset makes the receive path drop later START/STOP
characters without stopping or starting the tty. A TCSETS that clears
IXON during a lookahead pass can leave the tty stopped. I found these
by reading the code and have not seen them happen.

Sorry, I missed that Osama Abdelkader (Cc'd) sent the same change in
February for an earlier report of the flush race:
https://lore.kernel.org/all/20260211210838.45127-1-osama.abdelkader@gmail.com/
You replied then that it felt wrong and asked for a lot of testing
and validation. My testing was the syzbot reproducer with KCSAN
(described below the --- of my patch) and the same reproducer for
9 minutes on 5 VMs with lockdep enabled, which reported nothing.

Since Osama's patch came first, please drop mine. If you want the
change, please take his.

Thanks,
Jiayi
