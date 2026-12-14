Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248606;
	b=NKJvnO125EwO+JMhFgQ/JuR1F+QRTCQzqe+xmaD1l/nubhy0ihvC8buYYUnRZBUx/T6E
	 eN1TiUNMeLoq6aMfUUqiJxGwopIdg6GaPduAQTFpSySd6TUV0zpaOSsjistIUGRXdfPp3
	 rd8zPxhOvTCnrKr8uBFypqWlyMIjcgKzknaF8z1bVswYBow67MZFS0U7JOXFtncT3lHQY
	 U2yxUlesEYM6gEs1VNs7fgScbhI2C6hrv5HMRq0/WEdg/xpVTuzzclOQVJA/8/pBorYAs
	 809XWqcdzm4Tfi+QPaowFaezRAJgQiNCDnjQzopUhHnqt7y9jsfE9RPOSVEri5LEYkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248606;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SjW9zxFHwsEWTnQQ0pkbq3rCcROUlf+S3T+t5lxcxC4=;
	b=qdZtqxbNOk1pGnNe13nIMHlVeTJq5oWtcUVMePqmSx7Bbmd0sUVuRFaocJfVqbNGVeo4
	 iSl+vdqRf8sz6WJVk4EK18YGPFzMTsEhrK5tNmqy2Lqpm11c3zi+iNxWHrr+vmXMR0gPj
	 lPuP714+nKh/PhuLVwqzFztxyPqWLMlFRGPNBt9ondThuoCW8nbYL2QgDns2WTAC8/ukj
	 P1KHj0uK1xSSxBSf8QR7f+8+ckSfxWvtIMY8BYoFRuNCrBUp2UlzCVwkwLwNJ7x7gvPwC
	 IAdJ9xzua9Mp7XPpWFoXhHmu+S68bzn5xrsqe4IBYZziJ2ESSMZe6g5oFMoi5e9LyOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckS2toQN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3AD606A69C;
	Mon, 14 Dec 2026 11:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckS2toQN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248605;
	b=TZubEk4l3KPh/wnC6xoXAswHLm+oAxTSYmGBP749RIRGI0BySZ7lK+PW899+K4PKl2q7
	 H6Y51IRDxVsguJxEl3zxcPYYF1A4wV7zS1z3pa7rue1TshWaTwuokbdj5LiSWx+8cobby
	 wMiec6deEyV2miWCY4fTYdrFi8Lz6ce+uMxiLIT8FJDFfMlIzglpY6gbzo3uVso68OxrU
	 hiWM8ulLXpfSOXQG04YB1NFTc57kSzCcr8ChkPCB0ZKI2zykIyojj6lSvGKhZCoQ/OcMa
	 kZYtT+sT8Omv4/atfEZqSwdtcddpJYroLHwKq3/e5ZioZ7oqxDB8xqLytFVWDlKjVWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SjW9zxFHwsEWTnQQ0pkbq3rCcROUlf+S3T+t5lxcxC4=;
	b=XwlH5c41g+B+HBmctK56rOD4UyKck5UyLEwIG26gjdXwrxc0XE637D8JAKEiYsQcdI2o
	 3Pvfr/eR0ZJFnHs8Y2zXMtX0n2af0pdYvUMHWWRR8Q9dY1SdgMiPElpK4mfXJhSqBB0XM
	 KJDiDGN9/sqK4CNgT5j8mDSDG68fqNKRQcyQK8ww/RmiEBTammlvBPUu2l2S7P0FIAgkb
	 1v0ejJP2hnEciH52Y7ZnvKuCPIEPUUYVpzoyRxsN1gzR5VjL3NfmpxQg/HwP3scbzT/wE
	 WiIxFwH5smAsaUYzdeawcR7V+5EuKC7SYAZBQe+tBSH2DumW9GGHYo7B9oTQsSUTouQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16D821F01567;
	Mon, 14 Dec 2026 11:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248605;
	bh=SjW9zxFHwsEWTnQQ0pkbq3rCcROUlf+S3T+t5lxcxC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ckS2toQNTrFlR0HTamhFwA7Ms4ICg45NBQ7OaqRBb/9AVyVstdixgoaAee3n5vQTQ
	 tStGu2VwwbQv2I6TrZyZ53I+hYXXuPgOJwap9C46OmpfnDjrExVg6mehEeYztxYvhU
	 m1Lr1ceY18SZ2ebILI7S6VoBJI3rWThT7kJhuSG3O2LoMWlxtE/gOFtWOHRh/3CbXi
	 oZBI3xuNMjjQZHOWQRZDUHYLZ7Pit9gJ1g+cu8+SKhJWRxw5g6Aeoapib/Wn9RSCHA
	 fUcyXJIYyKBqfs3h/qn5XKgU2sMM092xrgsx3fuRyr6/jlNhb+rH0mJBCL7U0ji4Rw
	 6p6a6oSiVFcHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95DC653B68;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:20 +0800
Subject: [PATCH v5 12/12] MAINTAINERS: add Zhihe A210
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
Message-Id: <20261214-a210-scmi-v5-12-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
In-Reply-To: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Anup Patel <anup@brainfault.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Michal Wilczynski <m.wilczynski@samsung.com>, 
 Icenowy Zheng <uwu@icenowy.me>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Vivian Wang <dram+linux@dram.page>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, 
 linux-serial@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=886;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=m+pWoA44YGXjADSfqBD8rsIh/FHF9lxW1mKFZFony+0=;
 b=UB8XopYMZqK4nX4WlocCntmbeN4Lo8x11i4V5ynlCV11OV8/p8ZIqA2WBmojZAj6HJCyxlhlo
 ngvkOHeN6piDca9d7t8QOqZJONtTuy1ZbIytBjzlm0/yFdFOFkIIJBG
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add Zhiguo Zhu and Han Gao as A210 maintainers.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..7472f7c9dd27 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30897,6 +30897,16 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 F:	arch/x86/kernel/cpu/zhaoxin.c
 
+ZHIHE A210 SOC SUPPORT
+M:	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>
+M:	Han Gao <gaohan@iscas.ac.cn>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/pinctrl/zhihe,a210-pinctrl.yaml
+F:	Documentation/devicetree/bindings/riscv/zhihe.yaml
+F:	arch/riscv/boot/dts/zhihe/
+F:	drivers/pinctrl/pinctrl-zhihe-a210.c
+
 ZONED BLOCK DEVICE (BLOCK LAYER)
 M:	Damien Le Moal <dlemoal@kernel.org>
 L:	linux-block@vger.kernel.org

-- 
2.55.0


