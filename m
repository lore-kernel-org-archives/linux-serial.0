Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248603;
	b=wUP0Zg68bNsUVFa/EBOa3SAO8BlYoqMAn6DBGqFeR2qgs99/jrENv3gIgbyDkACB4ybB
	 yP07zYKJ/GC7T3F3GUtNhgdKn2ivBfr7Q8z+Zxv3P3xQXZZ+jNyJ1zX9uAe2zm/84zBZ8
	 XxCMtZtH0szZTTCVQFW0WiccvTQsm6sMG38QWra2dvYMK7W8MXTcX4O90JQ5GIvDkuV9C
	 UP57e4jUpiBbuDhaQbbHspgB3W5UhoiJKj3zaOioFNTmwJO7RBQNwIMO9tSPE+L5xTAU0
	 xoVOiFgP1r9qEMTPajvfoSgvfXKmZm7//gxfoToBzfNnERDaEbNDoTKzrwiMkyLo5Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248603;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VMZZaYjxAsNk+aIsMMw7wg9+anqipnDz8dl+A17D+zw=;
	b=dDUb/mRnbC2BfqkShNY1gjdGcnBcqueZgf/usLq0aBAPuFJK2SgVtd1bF/gE2YbL9kP0
	 orYoeG+Wf36Yob++dxNNCYG7owDGosuQzpQh4QhjhKe8SOJAgKY6oCqW49Y+UxQuM80eX
	 Opeh+Jf+ifhy5P21Un3b64SsSUwnsivvM/g6zeKWucllm6JfVtYxYWgREtA/xqCTLT2sl
	 9rn5fbNduxEGg0QtLNd7480GeFIodmR08xzGZM6iwXqUHYeqVt7iCAWtHxMyXhr2ZxgEv
	 Uki15GGiDRT88JBC4TkR62+mE7dG6Pg94N2YzZEnpvPxkQTC5HyLrVIn+4lZlCkE6EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1vho1v+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A7B606A336;
	Mon, 14 Dec 2026 11:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1vho1v+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248603;
	b=ndpLYJ5dur2s2IOo30tt0jD46foJxMygNS9HpM83YfcU0f/1bL98mpf5+Q7Ec7nrBIGl
	 ZIjt3q4+tJMi92xMc6Jfs7oroc/KXHkziVQ1lpqLtsNYQkdi9PJGMnCQAGEDPS54+dX39
	 mnI1MPQ2sJitZemiHazhLDBPJcWvZZiCsQ1PxNR/EM99vLOqQgJYoqPbX7eBiim5cQzcP
	 qHWvYN9AlfhaMCy0ojl10h58helPvPUUTp9e/etTBC1KpxALxZIP4COSq7EP1ngSNZ3zg
	 AM4ccBkBPzQZFV7vrr1OEDTE3yezeveOBBGcMzco6oAKIke1OWEYRasfwG5XUhmKO+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248603;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VMZZaYjxAsNk+aIsMMw7wg9+anqipnDz8dl+A17D+zw=;
	b=XJhu3JAeKlXxSc4y0WeCE1RrCDF586YD3J7ZYfao7O6CgGegKea+psAEn52DVX1dkpqS
	 FOuxcIJu9+kQUOLSVRs1G9FPDBrjK0T46fjqikgW0gwCZ70hSY4dsOUYU+yjdy6Psmry/
	 QbaaV1FPtJbJR4z8rLhjd2V4vh0W5iu/4gnT56ZSf0TccgxOK9tJ3dw2WTkqVONues1pU
	 SQZYtfTQBhFag/9q5477sEDCNff+2GZOkfSLNaBWfvRwTue+NbyNAh1E9qdwTTXyhoiyk
	 b4VIB+/olE3Sv46jFssIvYtRPlctSPtIbdQHOijBxtcgS2j7RdtUtgJVRf0uOY9wH5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 252011F01564;
	Mon, 14 Dec 2026 11:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248603;
	bh=VMZZaYjxAsNk+aIsMMw7wg9+anqipnDz8dl+A17D+zw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G1vho1v+7ADRsjmvCOz6daKFK0YV+tTart2sSI0HtOnsUGwameZjYXkggv5mBeqzi
	 /7JqKALyDUvJP4wgTvJcgB1sqT1JQnqf+OKPB/jbfsoUxq4RBviGQQMHGS+FVuodxG
	 WdoWmv8dn/CZTIvo/uL/Ci0iOBXiLAwAjeVTSSCBjKmUobyFpDpxrKvFSlGh44KakG
	 RJLljz8WzyNRRhUoaf676cbgG54xCoczwfPgjdCmz2TzucC/d/wMIlQjEf/Gu0QOKr
	 6nQHur5XNPxpHSYF1HMde65bfdPhEKqGK8HLkEVbR80oSOn63/CS+7b/Urz58IPsMS
	 dxgofTD8HOQcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5F1453B48;
	Mon, 14 Dec 2026 11:43:21 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 19:43:11 +0800
Subject: [PATCH v5 03/12] dt-bindings: interrupt-controller: add Zhihe A210
 PLIC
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
Message-Id: <20261214-a210-scmi-v5-3-11697f355c38@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248597; l=1014;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=AEoDt8k53w5dy3iSBlDwYkPfz+bxGBpVIveGLfYHoNA=;
 b=E8kkZYW+AbmXjad3mDZ65v9dD16X09sA42oqH/lpO8D6pSHxZDo9DpFbjTcFZXkrfZhbaXaej
 mzNWBhnytNFAObyFtV38mP/xyjlX60s/o9KYAOFNPKidnDw0Zg372Jv
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

From: Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>

Add the A210 PLIC compatible with the thead,c900-plic fallback.

Signed-off-by: Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml b/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
index cde4bb691897..fd5b61db3f5f 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
@@ -80,6 +80,7 @@ properties:
               - sophgo,sg2042-plic
               - sophgo,sg2044-plic
               - thead,th1520-plic
+              - zhihe,a210-plic
           - const: thead,c900-plic
       - items:
           - const: ultrarisc,dp1000-plic

-- 
2.55.0


