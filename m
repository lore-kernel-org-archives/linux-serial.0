Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248605;
	b=VtJIqA2vS96Ne2A4THHrIxsHLfTYoTfroaG9RVr02pUej5ur+lRUOAptreAGAExfAVYT
	 ausSD0YC98otBk8vlonlzgEJuwlVFW1uLSAXTIkI9px4VTijryewKxx72cqqvwp5wuRGz
	 EN8CrKUiFiFGzGl04PaLFBWp5eqbLDunt1jt4teiZPB5zRX2qcISt0hKRl6vXngRcAPyI
	 NymiwhPw13z0cW/wSk9zSOfZf8dLr9oWCJvHGZrJDp6/OcFXFyW5sXbpuR1kcHR54pCxc
	 t01QeBdkzNW/RTwz5ol7kIdrIbP5BKWdnXpY22Qh72PonPusNr6/VfIuXdEOtvN8/dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248605;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VoO5psaD9DFnzn5bc1zZcOjZ9Zx/iOn4te5QyeYQEoQ=;
	b=0Enc17hczZLV39VxoaBCmLUjYnHBVxnYED1aOejOtdMIkcMxJJGKOmBnxzCp8ZB4bkbH
	 7hHe6nh/FaddpUTO4+Fb4fFIbKFCSa5grkPjrv6HkNS8Dtik8jzpOd9GE3qyuu/LK89Lq
	 JPPVRQ8+p0cmGrIv68BswKCmTEAtCCFzRq5f5ExLOHwQDW2wkI/8ozA55JFvafoRkUcdS
	 vETcXE6tLE7KqKzXqZ82Ai12k7+yPxt2sV5m70VmcphJAnPoaIIb/D6AKOvMK1/7oFlKX
	 vNY3cNtmBEfl3nFadx7E9q/K4zma1OiD2XJ8WcSL83QAkCdouwjpi1Y1RfE6dhRLeVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgyqjBlC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673C8606A691;
	Mon, 14 Dec 2026 11:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgyqjBlC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248605;
	b=BOkt1aGOeOikoosnSfVf1gXHqThe6u3RU8Ku8b3+EN8JI+5YtWw0uiRW5T0ep9aiBsNZ
	 4Pxzw9Jgtm5rgWYoT5Q7uN60L0/uP9D68UWgDuVSZTxu82KZJxJZlbYF9sC44oGLWCkYj
	 XmM5Khb9wVuKRX92jG9kkMQNYlj039NE5eLgZTlObL9Es7abrDaUYvZvXvyRvEeQyC33n
	 EZQ6HQCxJq9aWhip5g/ee5p0ulpMCTzRQXIIzqPFVagl1FLdy1ARzPEGnRG0VmkXp9PcX
	 /I7I8ujC2th1RLrrTWe4LssS9Amf1Pi3oHpTiM176VL2acnw8RGZzKM9ww3iDy3Soeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VoO5psaD9DFnzn5bc1zZcOjZ9Zx/iOn4te5QyeYQEoQ=;
	b=vtvwtuIr50QXXgk2kZ3LVG9BMR0LoCXdp6fJyNVuUdKGkubmiP9yzrGRNTTLQRo8X41R
	 Oo3EZFy1VelHFH/TVYlMLMYCGRQLwmPaMp0ak9p9LLSyNtNIVkb0fHCj/si1m+D+JYGY1
	 SvOhnKfyI7y47Cnw1C8tnkA8qxLkA26wwID9HetYP1gtrLztQp8G35qam1KKIEjXI/Jlb
	 fpbcKhOSlLX+01SEPW6PB6YNi0HfzbKMtrUrk0KniHiI6tiGEnpD6lilE5mDOjHEkF5nf
	 CVAps9NAN+uX0itgPt1+PL3CfP3BrEImVQqHod0U+lCUJrapa46LM/hP5w+4R4IqQVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D48CE1F0156D;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248605;
	bh=VoO5psaD9DFnzn5bc1zZcOjZ9Zx/iOn4te5QyeYQEoQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UgyqjBlCyiQASYV/5WiuxPNYJDU8GhWzx1txTdfjcCFM+2lNnHys8r6luXM1ew8Oh
	 WDPwIJMvND733jeKyG8+hRYhECEZJtN/WMH/3dnbA1Eu+kiS8xIdQP2CRMxNENkKg1
	 BPBqQ8OPJoB8ERh+iNtmyh14dDpjv/nw/3TjsVKZHWSHO1w0brVwOmSEY+PNglLueH
	 vwn7BjdMdV/baeyLdfQE+w8DGbPJuPa91ix5Kn2NPZxYwxGkbI1y1ipn95w9wSfVlv
	 w8K0GCHajBvHaVwu2mEOnVNuM+T6uv61US6gRMbwNZ73x6XlNox79GJIdfSYXT+lEM
	 ibwEHT99Prypw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 181CB53B50;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:13 +0800
Subject: [PATCH v5 05/12] dt-bindings: timer: add Zhihe A210 CLINT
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
Message-Id: <20261214-a210-scmi-v5-5-11697f355c38@iscas.ac.cn>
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
 Han Gao <gaohan@iscas.ac.cn>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248598; l=860;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=xDW3mj4crTCYIjLMrm7hiotLvXuQDaJfNmGBDmcpw/Y=;
 b=PVrmtl98TNKBuFR3H85ZE/pUycFqMTVy5iec+75H75apkiTdl3AJpv+1eW4BOtYIVMSJPeVfI
 5JhDx5jPCCIDr1nkgHIE5r0fvFg5p/nmXQrFgoRVIgJdGLRaPf4wInt
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add the A210 CLINT compatible with the thead,c900-clint fallback.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/timer/sifive,clint.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/sifive,clint.yaml b/Documentation/devicetree/bindings/timer/sifive,clint.yaml
index d53f52e80d88..6480c8dacf6b 100644
--- a/Documentation/devicetree/bindings/timer/sifive,clint.yaml
+++ b/Documentation/devicetree/bindings/timer/sifive,clint.yaml
@@ -55,6 +55,7 @@ properties:
               - sophgo,sg2000-clint
               - sophgo,sg2002-clint
               - thead,th1520-clint
+              - zhihe,a210-clint
           - const: thead,c900-clint
       - items:
           - const: sifive,clint0

-- 
2.55.0


