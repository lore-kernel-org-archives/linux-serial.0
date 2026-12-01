Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111398;
	b=Ba97ltlqX31usS+cbM0+HisUgQBUR/wo2sRaXYl/mDWOtr+Zl10ibcBM2w74S/JScPvg
	 mM6eLb3IoXEQwOiszpD00hC8Je+TSbSAWdYA/cZBg2A/ZjENtxGFki/YOsej0elp/P2xV
	 n0Wq2dDzubcmbd/iho5mUaCc1+pqIO8TzDY8VaCnnG9yytY0f49ewNS1OI34Ng0ChLl9X
	 QekLsGiaUq142a3sTASak4gJpc2KqZuwnBVpuC8bCinrTnOsA8lQ+3Upjb+N3seMGFVtB
	 f7f5yYJW255gztwADPWf9svma4GvkIQBSUMcnGcFUERW+Q8gnIMAwa6j0zVJN9D1Trw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111398;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uc/Xq5ZXHvgi1f8cGwjZIGEDMajPQBI7WLxgPIsmX7U=;
	b=WAZoM/bgDQ4HgZhNnvFqU3J6ofcmz5hFvibUdcXqeG5JxadtwC0aZ4t80vmXOgD+8+b2
	 O+KTDVssZFTZkM8hxmVTkXXz2oIfZpQAytICjw7ET5dcogvbkcSLAR+LM2OdcPdWoLL9S
	 6+IG63qPSykt7OcZLMx1ezvMSPdPST/u7YLEMy8zWOjAD5i9Q1thyi5UpgO1s0b9aHyDO
	 RBjJ1vRflCt5OXc6lt1xeQYJRBaCAbtBET7T5RlmnDAhXEjhEVZitr4kUso9bJeJuDerz
	 HXrLy0jW/vdI/ZhoARyv9/UFl8nX+9JUSdi1Zf/ccJbfWa5yaVqvRB9y3x07fZcjofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NLx6q2f1;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14271606A31A;
	Tue,  1 Dec 2026 07:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14271606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NLx6q2f1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=NLx6q2f1Dc3WEFGRqElzf59JtQlyZbhwmQ/Z6/0K97VnFAIiYAbkwJumywEBmWthYAys2wgo+SgA/
	 AV+lvJNE/Wms9Q9QazYh25HJmO8ntQVT8UjJM8eu2pygpkwKOBxqh/DzwnhtWCKCaWoBVnyJjvvDtn
	 fpyixBenylE4vRg0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b0e7c1b5ef-4fbc9;
	Tue, 01 Dec 2026 15:49:48 +0800 (CST)
X-RM-TRANSID:2ee36b0e7c1b5ef-4fbc9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b0e7c1a324-15b54;
	Tue, 01 Dec 2026 15:49:48 +0800 (CST)
X-RM-TRANSID:2ee76b0e7c1a324-15b54
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	hugo@hugovil.com,
	hvilleneuve@dimonoff.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: sc16is7xx: Fix clock leak on invalid clock frequency
Date: Tue,  1 Dec 2026 15:49:46 +0800
Message-ID: <20261201075600.2144-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261113103855.2144-1-laixiangwu@cmss.chinamobile.com>
References: <20261113103855.2144-1-laixiangwu@cmss.chinamobile.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Greg, Jiri,

A gentle ping on this patch, sent on Nov 13:

  serial: sc16is7xx: Fix clock leak on invalid clock frequency
  https://lore.kernel.org/all/20261113103855.2144-1-laixiangwu@cmss.chinamobile.com/

The patch switches the probe path to devm_clk_get_optional_enabled(),
so the clock is released automatically when the frequency cannot be
determined instead of leaking it prepared and enabled on the -EINVAL
bail-out.

Hugo reviewed v2 and gave his Reviewed-by on Nov 13, and the 0-day
build report from the same day was confirmed as a false positive by
Philip Li on Nov 16, so the review side looks closed.

With the review done, could this be queued via the tty tree?  Happy to
address anything else if needed.

Thanks,
Xiangwu Lai


