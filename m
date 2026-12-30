Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=138.2.182.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647985;
	b=Dyq29hIRGXtVw0073Mt8jBd891pKJUWkZxhjo05zSkctFVpstv3QlDC7RR9PalhKvwQO
	 PbtnSNxymKTx4gPijMft3jM2SmvTL/TN9BTliBiXT4yp+hAXtLyTLbG7Kpj1r7h6tR7qR
	 ZqiuIPsBLmqSXXULiIxguKbPKhqf05FgHIX4RulsuykkqjHheVSLnEk4yWsAjBHACV37f
	 s7BsOaYhc9kov74br6mUY1cNeNgwjZqmoyFxp5/6SDpSBCCU5YWfceaTcl91lVWPHobow
	 rSqFBXZ8by0P84f8N1MyV2kH6ZMGqrDiiL+S198EtDGh3m2ceDyNwi0hzKJgzkI6Gzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647985;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZKOCw/PuxY4lQMHC+7ti/a5tcavQ9f16YXJRipwPW5Q=;
	b=W2ZZeGlWf9kTDV41gKVK7MfhNM9WYfIr6aAqKhqiJ7aK/LKO5VM1nZP8pHDd/a/aFd/4
	 nfjFFhFfqhQuq5iuDVxATifg6Si7N/IL9Wq2GV57v2yOw/nFy6+OzGYbrGW4xHux5uDG1
	 2fu5UUEUpGTRtRmtT/8+eMqb3lV+wfZZXFozkPaHSqAVryEV+K60VPwW49WiyeuIp5l5D
	 oZNj3wMnRtn27x6O5O0EBKTyDncKOs5I/bWbpR90BzsrWdjIsdUr08bwrmgqyRtT+x4vd
	 jIhBIZJs/+29pGw22f4eHwlQH/kl7x5NV21KyPjosWzFJYk6KQZPeb+VPuyG7ycbsCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=138.2.182.238
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [138.2.182.238])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AA98606A31F;
	Wed, 30 Dec 2026 16:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEDm75WNMDVrSaIDAA--.8965S2;
	Thu, 31 Dec 2026 00:26:06 +0800 (CST)
From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
To: gregkh@linuxfoundation.org
Cc: jirislaby@kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	teel4res@gmail.com
Subject: Re: [PATCH] tty: pty: Send flow control characters while output is stopped
Date: Thu, 31 Dec 2026 00:25:43 +0800
Message-Id: <20261230162543.2295092-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026123013-bluish-blurb-94bb@gregkh>
References: <20261230-pty-xchar-v1-1-4204734223e0@ncti-gba.cn> <2026123013-bluish-blurb-94bb@gregkh>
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
X-CM-TRANSID:MgGowEDm75WNMDVrSaIDAA--.8965S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtw17Cw45WFy7WF1UtrWrXwb_yoWfJrgE93
	y8CryrWa4kJa18Kr98Ka1rursxtr93ua4UtrWrtryxtryFyF9xZFsruwn5Kr43X392gry5
	Ca45X3y7Awn3ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbxxYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVWUJVW8JwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1DMxkI
	ecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWU
	twCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUVm
	hFUUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwATAms0s+wEzAAHsd

Hi Greg,

> Are you sure that those ptys are supposed to do this?  What changed to
> cause this to show up now?

I missed the exception for pseudo-terminals in POSIX tcflow() [1].
PTYs are allowed to omit both STOP and START.

I looked into this because of the report below. I haven't found a
recent regression. The same tty_send_xchar() fallback and stopped
output check in pty_write() were already present in v4.19.

Please disregard this patch.

> Full/real name please.

My full name is Zeng Wenzheng (family name Zeng). I'll use that spelling
in future submissions.

> What "report"?

I meant Cheng Yongkang's November 15 report covering both PTYs and VTs:
https://lore.kernel.org/r/20261115163638.226086-1-teel4res@gmail.com/

[1] https://pubs.opengroup.org/onlinepubs/9799919799/functions/tcflow.html

Thanks,
Zeng Wenzheng

