Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712281;
	b=Uwrj38r1khUd1Wc1lwDbJ9722pFCq9y8Q442aogF8w9CWotftWkwd0jmFatyA6sjFq3o
	 pOI25k33STNi8suXIemNJ02pcmFqofa6RH3cTiDeROkEZcG04Qv7TZHfTvtt1iinizty7
	 TGoRktKwMXOLgIWHXRtvajpn4f7kQ9aaDFa7wuZ/YlSf22kQUc/kR6kctJABj+KxH4Fzp
	 B1ShztWuej4qGYI/XRrrS2NeI+ZDhpdA7T7mJMVGRLHPYQ4nje/wTnulVW+Y2y1c2Mq15
	 2xhJXRnJPoONSyIjtbkK3VcKfCi3S/d56N0xmW4//+zTezpNsQDIWd3nZFxx4GJ/3bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712281;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4ZZCX8FPBY2+UFKKNVQq/Y9EW3eUPAuG6uEt0KkgdnM=;
	b=p6rLWKsVl3BF1LYFU+6mdnf0JaU6KpHCVXu72DdSu7EGzyYf+XiNmUITTuMaJOdLhuyk
	 xMXibng4eqWQ9WPpCZMOXMdQiHTYZ+oS3FuZKoesxJO23cmlcENoUJNlYsUHUmRHQdkAG
	 AqyqCAiWwsV67knGc1ip2vVoDTUdzQSnAiYRHK3m/wwahTE/60Q7v9/xTeDFHVDPLCK0S
	 TjnZzGvY28SKYDTzx1vWV9RtmrJKqAS6yYPid/gOJDRCboOs+fZKHyoYqlAMsF0i5gUgP
	 0hbDT7cILi+b4Gh+AgHzwPZtwlxH0M21vKjtI33SUlMUsAUUnuljhNoR5PIaRw/z1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91274606A33A
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 06:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91274606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-8629f20d968so1872122a34.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 22:44:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796712279; x=1797317079;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4ZZCX8FPBY2+UFKKNVQq/Y9EW3eUPAuG6uEt0KkgdnM=;
        b=cGsg+2e6PGgQqtL4BF1nYGlgfZSnCh/luBDYVzcXdCOoOTwuemE92tT6azirSNOUHv
         rboIbxMOM3oyB+fE5sLXxevjWAvq+T1QGAI/tQiFfTvYE2D+Cg3Gg9GMiiiJHgkoMo2/
         4MVuKIQZVSgYFrHE2w2Ow5/51F4G3gg6OUiD5+S67FQanzbX4QlpAHba5afvYt9vddbz
         /a2n5s8EEwW7d+TT6NWz5YFCnKTOxaM2eblH/Z9xlkFUK3MAsAqfy8XRg/2+7sv6JieD
         9Tb4Z/y9mta4g0P6LD/fCwjNleEb5iU2WyQZVT8cJCWBM8J+hGZrsaUko2rHAwZatI4A
         S37A==
X-Gm-Message-State: APuU4Z//4ryE9ogpUBHghE9FggJ+0BG8yWvEK5HoaK3VrFMXHtx7h6Se
	LGteyK9B1wSkCt4Kj50ENJBsK7z1BtC7egh4IgPxIGIk/TLSnx0855Wb
X-Gm-Gg: AZFdTZez/c/qdQbhsloi9K5kBudCXIWerDiftWOP2HdFJCemxc4/xorodRVqJ9688YX
	6eypvjlzCTKDADayuL49VqbRa44E5nWh2P21n27mpgeb4zWTb2jBfprKnqOYhloaaszTbBbFsj9
	P+4aewiMhNndxPosG2BQPz/VSTZ3UX9wchSGU9cBDz1s3NOriu4+E43+Eu+Dr1MCfYGtb4WiTAY
	XwTcYV2LPQaZJ9FjiL9buknW/jYxLh6rW72KszNjFQ/KoPYHEDSJj+py1iRads3MOOPzLiXHwjX
	YJ7q56BjOa87UuLXQBvtwlZccTm0UB6NcXACj4sM/2fFjjJ3QnJNSGEJmViSCYdoeQZ/8mtROb6
	GFftHtl3guozANjpyyr3d8E71eGt2nBm6X5QKu6gbgT1Nq11xARd1a+OQD8GcC7/hNzim1eh4hD
	0yKp8a7IAuP0vZ6czhBCkXdiUoRoVPU85J5hg8T6/9u0eSP7z0yldG6SN2o0goiWTxxp+TU6U7o
	bHPyhfsz8pHNqpjfkAx5XtL3BGQwF3XKML8+48i4hV5D+0m4OiVT3YvSn5v8Q8WG/SOWM79Qfd9
	7CK/wKp3jA4DYfZNGTS9DXHCs/I2yw==
X-Received: by 2002:a05:6808:191a:b0:571:b166:3d77 with SMTP id 5614622812f47-57f2070ea5fmr13509477b6e.27.1796712279458;
        Mon, 07 Dec 2026 22:44:39 -0800 (PST)
Received: from [127.0.1.1] ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a839csm9573798b6e.9.2026.12.07.22.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:44:39 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
Date: Tue, 08 Dec 2026 00:44:39 -0600
Subject: [PATCH RESEND] serial: 8250_pci: don't re-enable an enabled device
 on resume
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
Message-Id: <20261208-c3-n108-v1-1-a3f3a7d95f5d@illinois.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zijie4@illinois.edu>, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796712278; l=2962;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=MIi9F8/ncnjFUtig8uRblBxIOKrpAl+zOWF2E88u4q8=;
 b=5NeQdqIVD99HHPU8MdqwQCQ8gK0Mfod3asaj4LcQNXiaCbIWH4jGFXyDH/YlXvOHCP5YjbLDR
 nUdEKuYVJ15DU8NxXnBT30DOrXDmmjvOVSmtPfBAlW/op7X+hCxy1RG
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=

pciserial_resume_one() calls pci_enable_device() on every resume. Probe
already enabled the device with pcim_enable_device() and suspend does
not disable it, so each suspend/resume cycle adds one to enable_cnt
that nothing drops. After N cycles, unbinding the driver leaves
enable_cnt at N and the device enabled.

Only re-enable the device when it is actually disabled.

Found by an AI code review agent (an LLM-based bug-finding tool
developed by Zijie Zhao and the submitter) and confirmed on an
unmodified kernel, without error injection, on x86_64 under QEMU with
the "pci-serial" device (1b36:0002), which 8250_pci drives: after five
s2idle cycles with pm_test=devices, /sys/bus/pci/devices/.../enable
read 6, and 5 after unbinding the driver; without the suspend
cycles it read 1, and 0 after unbinding.

With this patch it stays at 1 across the cycles and drops to 0 on
unbind.

The reproducer, fix and changelog were drafted with AI assistance
(Claude), then reviewed and tested by the submitter.

Cc: Zijie Zhao <zijie4@illinois.edu>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Tested on v7.4-rc1 (05441d697f7f), x86_64, QEMU/KVM with -device
pci-serial (1b36:0002), pm_test=devices, five suspend-to-idle cycles
and then an unbind of the serial driver:

               5 x s2idle, then unbind         unbind only (control)
  unpatched    enable_cnt 1 -> 6, 5 after      1 -> 0
               unbind
  patched      stays 1, 0 after unbind         1 -> 0

No KASAN/UBSAN reports on the patched kernel. The code is unchanged in
mainline, linux-next (next-20261111) and tty-next.

The reproducer is available on request.
---
 drivers/tty/serial/8250/8250_pci.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_pci.c b/drivers/tty/serial/8250/8250_pci.c
index 1dda63be6b89..e9b9bcc3d739 100644
--- a/drivers/tty/serial/8250/8250_pci.c
+++ b/drivers/tty/serial/8250/8250_pci.c
@@ -4250,12 +4250,16 @@ static int pciserial_resume_one(struct device *dev)
 
 	if (priv) {
 		/*
-		 * The device may have been disabled.  Re-enable it.
+		 * The device may have been disabled.  Re-enable it, but only
+		 * then: probe enabled it once, and every extra enable here is
+		 * never undone.
 		 */
-		err = pci_enable_device(pdev);
-		/* FIXME: We cannot simply error out here */
-		if (err)
-			pci_err(pdev, "Unable to re-enable ports, trying to continue.\n");
+		if (!pci_is_enabled(pdev)) {
+			err = pci_enable_device(pdev);
+			/* FIXME: We cannot simply error out here */
+			if (err)
+				pci_err(pdev, "Unable to re-enable ports, trying to continue.\n");
+		}
 		pciserial_resume_ports(priv);
 	}
 	return 0;

---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261112-c3-n108-d0b032fe21df

Best regards,
--
Weidong Wang <weidongw@illinois.edu>
-- 
Weidong Wang <weidongw@illinois.edu>

