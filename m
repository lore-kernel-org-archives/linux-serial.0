Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248605;
	b=MkC7IZfCQ1MjtyuDZFtLpYYVWXzQyYss5syL8yukHjbqFI3ADnAoaOI24noUOdUQqyB0
	 Ba36MLqjuA5gjBfpl5W1R4nQfchaatOgzygO64wUPle6gTV0ut01wRxxayEdrHPNU3DFx
	 +nhO/cStMN6Iu3LNKkIOGC1sipq7lV5aJRB4jg3b8m7mMPLbRTw8zEvm4p0Zb3qk0sNCw
	 lbJGXgLxgzrUBKLHygGO95Ph7T5RJjoEwDgeb190NC41y6XI+Qu25rdMHA/+5vz7X98ur
	 xCleen2djV+0S/IAj1Rx2LOjVssrtqUwWwa4u/s8kGPt32Idxdll067XzgWmOpOmQNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248605;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E+Sl1Gk0Izp8iNjXVvH7BXDYK1wVBrrJEHxdo0B8yl4=;
	b=O1K3i8ePY2dryexvr/ZJgmu6+RRWhCAhsxpPw+qaoQ7xVRVZbejHG3XyMHOA8YsTa4ym
	 sNUaFkdy8s6eW7/5RTOneKZYYEYZ+31O2XI4iWLRc4LlEVcTPFGn0fVQKWaf4QiWLR4tv
	 Kori0lBK5EmxMy607uNPDdBLuAgkpaRpkkfUYiAThwBIYULaUmzR8gBokSEk9dbZFSHcK
	 pgesXE0mb8hMr78MtcCcC9/5tmCefDMhVCcbbaAEbdwgqjLowWjhjD0WrcFh3w1m2p4Uv
	 ed9L/SRefNk18E0QSTSphuAliRdNYSX6qXWDkHpu0kBltQmoUdThK2TgY3iJdobh8rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpAViowM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11F8606A331;
	Mon, 14 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpAViowM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248604;
	b=y5ZSEMCMPzzbFgo6gJuFYz3Os9Jze3SB67iaT8uIwKdBlSqavJ+sgi4jD8r9bu/3ogRB
	 6EP96Ht+Bo3BsAMBy59/KRhKUK3HNO3atvSKYSXh7UEyQYr8UpN/hiClyP3bCDzZSGf1M
	 y1ZhyJZvOd+pXcAfbA+9u5sEPLvjjK/7Sh4kIppND9HmhLXBvEwaOJrH2rOVKVO/rkewl
	 6xhdR3C7R6/RBAq7H8hFc3PmtRJ2OmmboFfLe97xlXPs0bHgr4UJibepKmVSQ4CjMDWhH
	 OzGesiHmAPJmYTUyMPr5ENX9uJOFqdMQw6a2yPOrpim3K1ecE+YvSRO0Y/rbRxm9ALw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E+Sl1Gk0Izp8iNjXVvH7BXDYK1wVBrrJEHxdo0B8yl4=;
	b=rSOpj6VI+ls5mEc3MbEL1Ci4NObFeZI37IEa57ELAwYIAsO14VqxOaliWAoBSnA6cz06
	 psum18BwQBuy8i+H41SmzjEb5sr6+DVNOXQQZQrxgtWR6ARuPowfe97h9KBuS5WJO3Qn6
	 SYgnZ3gZ7ljSHbnkss/HLjJN4i6cV4Zsq4s0c/90WYQ9u4vmD/RRJmWZn1Gzxf4E0Sm/J
	 JcXYJhsGAQ2LAzE9EgTVlKBz6LZCS5Ds1KgrsVqsA/Q30Fagng5sTYa2ASar1Qio3VBdZ
	 2PHoNFXCiLQ6AHwStl1o9QGXv++tTCyh8BFNEccxpfQQGpL1LdX2qdsHuBVZ6sAV41A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9091A1F01565;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248604;
	bh=E+Sl1Gk0Izp8iNjXVvH7BXDYK1wVBrrJEHxdo0B8yl4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YpAViowM5oBCGaZxDnh3UZ/VwqbtUDZNGBHq0QyOES1fuOS8hDTv7hoDSSt7dEvRt
	 12rZwjEEBAd6Wne2nPG06ezY2cliOTEeU7wDgKRB4xXUkS2CjrWhjtCdXVZeAQHHQw
	 GLvsf6ijSycidhpSe80T08ikWsT2fgkvDcOOFLn+PjbPbxpDO8zp6FIfJXKH3yvSLP
	 RYs5VK/EHg2KmPNUmvyRdp4mZVqPj3Jm7LMHKHeOYep/ERwifJ47EqKj9LPmyMZxdS
	 Q+hz9OdhekqZUg8FlC0r0ZYVv35eCGODlRsYFzmB49bBNc/T4zQmRS//5dTkb8omnw
	 0ZJJHUoXqx6eQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBEE853B5F;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:17 +0800
Subject: [PATCH v5 09/12] riscv: dts: zhihe: add A210 module memory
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
Message-Id: <20261214-a210-scmi-v5-9-11697f355c38@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=777;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=YcgMhPuDLQowVTt+MvNEeWTBEwtrbKzVnPLSZwTdXCU=;
 b=6ly5vTsTZdQ4EXFhThjS6XstfnsPwn7UAnUXNzYAy/ikEHFBJAvbxGcAPdTH9ETund9Di/yAG
 Jxah5S5mCPfDF54Ggt9mvjIvpwmoLLdxfyJClF4yXPggH4Di+F6CbDl
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add the A210 module memory node with a default 4 GiB range for boot
firmware to update with the detected capacity.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/zhihe/a210-som.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/boot/dts/zhihe/a210-som.dtsi b/arch/riscv/boot/dts/zhihe/a210-som.dtsi
new file mode 100644
index 000000000000..a77447e402d7
--- /dev/null
+++ b/arch/riscv/boot/dts/zhihe/a210-som.dtsi
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "a210.dtsi"
+
+/ {
+	/* The loader replaces this reference capacity after DDR training. */
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x1 0x0>;
+	};
+};

-- 
2.55.0


