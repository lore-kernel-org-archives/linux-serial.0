Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353418;
	b=T856UR6F4fHXxaNbFxslb80f4lSlpfOkLvHK5YZp5aaPDMPR6OVNQPc5gEcYptEwKWwv
	 WZLM7xSkFivjGCMBj6QWnJlfxU2sZBYlfbHmSgDvwwlplqsT0BOE03OrX6DyilXZ9TWXp
	 H/vQnG9yY70+MqFI3Nrq0Ua4sC8LQ0PrfaoDQxkFn+LX4YPr4eHmcZRD78sKCROxZ6D34
	 PcW+iC/PpD+SOGkgX3cHhRkZ3Ghyo3iIiGKkJhxYp+KWRwOOaOfqtpp7rXKmLv2vIUXuE
	 M8sq1gn4AnDRYJSVZFIYysUD2+EZrYeobS7CKQSNChbaO4p630ljU85/+43s8nnYL7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353418;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=gv+lG470Ka/L5O2nKsHtsvvrLvkZ3JKLvEsOZ2u+cwc=;
	b=KD9lO0bahbjX7DN1KN9WHjnGbC2EEEQ45VJR1q7P6+Wasfb+C0yXv7vaGRbz9C9NHVuC
	 Nw89f1Ac18WP9uz857cA91EzF2YFqLzJCWKnBNpSnhqFcxp05ZXc/E3OWCVfH0QgzvsJV
	 87zsG0dqsEdP+1nFuERvRmtZmxiQNSEKkow4nTuuPIe8dpezmIrqtVXc2i32AP0puOVwV
	 9BhDnkuUwjEulFoYY+nIblRLThGLLgntg55XlsVH6KFSAAzC3j5qMnIVGk8fEC4CtJ/kt
	 dSYvLJYAKSn8yl9XmFqXEkTgtsjnlXVmc5Qg9bSPo7tJ0hEquo1tvQcZgO7F0jtdaIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AB28606A31D;
	Tue, 15 Dec 2026 16:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	Content-Transfer-Encoding; bh=gv+lG470Ka/L5O2nKsHtsvvrLvkZ3JKLvE
	sOZ2u+cwc=; b=yiJNX4YFsWPWqfeChexBZ93rpkEm2A1RFl3WO13reT5AOF0PG9
	W8ltIkW0j3euqFvFGDAnXw0Zt9IUYej8IUF5801e64bjCnsSrrjXTtdOqKubl07y
	/gtUj2OvnRL1FzCGrZ5/Re+ygFy+XT366bGgeFOZOLceGA8vJINpvmBLc=
Received: from localhost.localdomain (unknown [113.200.174.29])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkDGjZSybyFrnBNRAA--.62740S2;
	Wed, 16 Dec 2026 00:49:55 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Peter Hurley <peter@hurleysoftware.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] tty: do not drop hangups during reopen
Date: Wed, 16 Dec 2026 00:49:40 +0800
Message-ID: <179735336885.18928.4397808741752923451@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <ayEe9VnG86A1EmLA@hovoldconsulting.com>
References: <20261130161204.5003-1-25031212351@stu.xidian.edu.cn> <ayEe9VnG86A1EmLA@hovoldconsulting.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:BLQMCkDGjZSybyFrnBNRAA--.62740S2
X-Coremail-Antispam: 1UD129KBjvJXoWxKrW8Kr43tw45WFy7JF17trb_yoW7Aw1kpa
	y8KFyakr4kJF1xArn7Za1I9a4Fq395ta9xGwn8G3y5uan8Ar10qr4F9F4UZa4UArySkw1Y
	yr4Yqw1vk3Z0vaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU92b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
	BIdaVFxhVjvjDU0xZFpf9x07b2kskUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUID2shUwEYewABs5

Hi Johan and Greg,

Thanks to both of you for reviewing my patches. Johan, thank you for
reproducing the issue and testing v2. I've noted your suggestion to
add a Fixes tag for cb50e5235b8a.

Greg, I should have replied when you asked me to slow down in the lp
thread. I'm sorry I didn't. I sent more patches than I could properly
test and follow up on. I appreciate the time you and other reviewers
put into my submissions, and I regret the extra work I caused by
sending several revisions in quick succession.

For this TTY issue, my reply to your questions is in the v1 thread
[1]. I sent it shortly after posting v2 and should have made it easier
to find. The report came from syzkaller with an emulated PL2303 device.
At that point, I had only compile-tested the fix on x86_64.

I manage this mailbox myself and decide what to send and how to
respond. While writing our paper, I missed some messages and was slow
to answer others. I relied heavily on AI to help draft patches in
subsystems I knew less well, and I rushed some revisions after reading
Sashiko's feedback [2]. I take responsibility for every patch I send.

I'd also like to explain where so many of these reports came from.
Our research group has been developing a new USB fuzzing tool for
the Linux kernel, built on top of syzkaller. Since our paper has not
yet been published, I hope you'll forgive me for not being able to
share more technical details on a public mailing list.

We use syzkaller to exercise the kernel and QEMU to emulate the USB
hardware. For each USB driver we tested, we used an LLM to generate
a virtual device model in QEMU tailored to that driver. We tried to
reproduce the functionality and behavior of the corresponding
physical device as faithfully as possible.

In our experiments, having a dedicated device model for each driver
let us reach the target driver much more quickly than we could with
syzkaller's standard Raw Gadget setup.

We only counted crashes that we actually observed at runtime on
unmodified kernels. One limitation is that a generated model may
behave in ways that a physical device never would. This leaves some
uncertainty about which failures can also occur on real hardware.

During one three-day testing campaign covering all USB drivers, we
observed 88 crashes. Including earlier runs during development, we
recorded 189 crashes across 11 kernel subsystems, 95 of which we
believe were previously unreported.

I investigated the root causes and set aside cases I could trace to
problems outside the kernel. My aim was to share our findings with
the maintainers and offer a possible fix for each issue. With a paper
deadline approaching, I tried to share too many of them at once.

I'll slow down and acknowledge feedback in each thread even when
testing will take time. With each revision, I'll explain what I
changed, what I tested and what remains unverified.

I'm working on retesting fixes with the same QEMU models that
produced the original reports. Johan, I'll work through your recent
review comments and follow up in each thread with the results. We
lack the physical devices, so I'd also welcome any insight into
whether the behavior we observed is possible on real hardware.

I'd like to suggest trying our tool as part of USB driver review
and regression testing. In our experiments, running the fuzzer for
about an hour per driver was generally enough to exercise a
substantial portion of the driver and uncover most of the crashes
we eventually observed for that driver.

While testing Viperboard [3], we found that a change to gpiolib could
cause a kernel warning on a routine read of a GPIO line's direction.
The change hadn't touched the driver itself. Bartosz Golaszewski
fixed the regression by reverting the change in the GPIO core [4].

The mm81x Wi-Fi HaLow driver first shipped in Linux 7.3 [5]. About
five weeks later, I submitted three patches for its USB support.
Two are now in wireless-next [6, 7]. Both address issues present
from the start.

For changes to shared code like gpiolib, I'd suggest running a short
regression test against a few of the drivers that depend on it.
For a new USB driver like mm81x, I'd suggest testing it with its
virtual device during review, while there's still time to address
any issues before the driver is merged.

Would this fit into your current testing process, or is there
another approach you'd recommend? If you're interested in trying
the tool or discussing it further, please feel free to contact me
by email.

I know trust takes time to earn. I hope to earn yours through more
careful submissions and consistent follow-up.

Thank you again for your time and patience.

Best regards,
YuanZhe Liu

[1] https://lore.kernel.org/r/20261130162740.5539-1-25031212351@stu.xidian.edu.cn
[2] https://sashiko.dev/#/
[3] https://lore.kernel.org/all/20261205165253.4264-1-25031212351@stu.xidian.edu.cn/
[4] https://git.kernel.org/brgl/c/e57842b1326c864a0d91c6bc8531496e8b70d948
[5] https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/b1906cea00b021acea22460225401d5b27bc7c36
[6] https://kernel.googlesource.com/pub/scm/linux/kernel/git/wireless/wireless-next/+/680136148021ca3ed8987d93b616a67c7f2a3f81
[7] https://kernel.googlesource.com/pub/scm/linux/kernel/git/wireless/wireless-next/+/a0aa7094746b5d30d84e75e8a664353205ebf5b5

