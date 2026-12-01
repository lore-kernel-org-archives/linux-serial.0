Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796100858;
	b=kcV6gKgvukRfvT6Urb+lHevDLAA+AeRM5heL/m/RAoBEvv5YMo7R85N0BCxb+2HKpK/q
	 oR8WSVh5LmfYkBICbo5GE0mPbqLdVUO6Cx3sOIa+mfNmGhOVTiFUaX17pdVezQl4oH49P
	 dxfYzEehcZWdpoDjkvTuwuX6eFt1SRbGOaO5pTLv/JdATNAMJRyJe2YYiNhAasSmYF+g3
	 ba1Jo4c5L1EduMSUliIiyZbhA7tZpKMlQdOqp80gq40bSCKPwdKQ3Pus6xUm3Xi3xwXh+
	 MjXuNB+JsJu/aZ24p4kgm4il0vYC3ZtBC1cTLXz9SOBCGSkb8KVud6K5UcGTRz8HNRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100858;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Mbb9k9+kRjJPrgRGWFanFCjVIOAr9BE8wo5KT9Bz2mM=;
	b=sbMoi+IJFKzckGIY/2NFsZoGPs1PXI+iD3VM0UGAX9U9P9LFFy3AkhAId+WTXgV4aXna
	 m81UKAk1WllFht8rjl0G0wZlWKsAHgOr+SdIPPyuZ0wgesNfid8ntE5nJTpmajC87Jn5y
	 tlTvT1IC05d8pmkrVFlto+SJ0a7y5LDKONejpt5SZaSfCKo6xlowfH1cJ/eCtFVP/JC0c
	 4qccdAmkWhKkccqP817Tecv3YS8RZrIBhrPt6HVQ3Y0NmNoNi/V2TFc/Rp/TRQF+Oxbz/
	 8bBY+wh9sCbWv6bOnvRI7PS+orYioDdNGnWlVQ9fAApkCLiAr2FGw34J7XpgMbOO4ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHlIORPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EC1606A333;
	Tue,  1 Dec 2026 04:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHlIORPB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796100858;
	b=CG1gA3CFsF+7P8N/TMseDSTJwMsAzhiMl3rb4fdz8gNKVb4R+nXTdwZmfRuNCcXEtF63
	 2DmRmOH6wqZDIb05vTewZ0N3PooNoOn28KxoJas2p7693d3+cHlW/4FULJPN6JZmxGuDj
	 VyHtf+mR8SGtx+fRxC5n8T+AbYYn7WmIL/YXopLzQLDT8/GECqMVCq4Xc/spwmEPQUaXT
	 +/28uDege3mYaOg/h7Bo0wynrPrJqZ8ZFoJV5CBs2t4OjseVNzO1uYKhNxQnJckV6FBQs
	 WszHMABekRX7UKiXEhPwLAUIqypSUy0FvUYyHypdJwc1JeRXoh38n7JIviwW9tca4+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796100858;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Mbb9k9+kRjJPrgRGWFanFCjVIOAr9BE8wo5KT9Bz2mM=;
	b=AFp4XKoKVPQLmrCSeWmZB72HfuLcdspcaIfOe+VP1x4dEDq4XL9q4YKdTHu7yHBw83kL
	 3JBZmsmQQX++fBGmfFuvncRs0r4GiCzRNU0vHs9iFwtaJE3HPbWc3MHE4WOeMctzj9Hfm
	 vr2v4qAEkF5nxuD+PWgVGlJZKtjE9A84PMd82I9TE/EBjV2YNW8UdjKzOk2mYjE559HBw
	 00/SFPlDKYVNCtNiFVPYuIrnT9EFdFFim6blDGKfC8EcXo9s3nsiEmCR7E+2FIymQsW/v
	 AZ/GEz5Qp9zMsa0TVi0ZVGFMx73VwqNhrcHqCAJ9Ro7REv3oanRagtu0eHxs03bvKbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0256A1F00893;
	Tue,  1 Dec 2026 04:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100858;
	bh=Mbb9k9+kRjJPrgRGWFanFCjVIOAr9BE8wo5KT9Bz2mM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NHlIORPBy7inyft7qeuUXazf3CYyolFv3Hjx8u/lnOAAfUgxnmnNT8mF/uFkfyoKs
	 /oxYaDtHouy0XKXFKByQhAFMkeMZkrEzamTVvZYVLdDOKvEk/Eq/3+2e+P2b8tEhk9
	 To4c8z6aj9olyBlSUZmxQCCyUa2GM/JpQbv6N0MA0GojnhSSiFFOS5WX8r7OMq6gPo
	 GhY1yeOJD9v8PafkpIjOWjlDnLLCX6W41GnSYDGFRW8Cb/KYjopGhM7Wc8bXf3vbKu
	 YnyqQ1twJg43e0i20feBKDRteYkmFWxmt6wWeMIrrqe/bloN5LgBI13NOvaT2I0/Ke
	 CMDPUSrYinB4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53FF64EBBF;
	Tue,  1 Dec 2026 04:54:16 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH v2 0/2] serial: add Ambarella CV75 8250_dw quirks
Date: Tue, 01 Dec 2026 12:54:07 +0800
Message-Id: <20261201-cv75-uart-v2-0-12a661f9555e@ambarella.com>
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
X-B4-Tracking: v=1; b=H4sIAO9SDmsC/02NQQ6CMBAAv0L2bE1bEKgn/2E4LHWRGqCmhUZD+
 ncpxsTjJJOZFTw5Qx7O2QqOgvHGThvIQwa6x+lOzNw2BsllKTivmA7ViS3oZlYUWHKp2lLnAjb
 /6agzr711bb7sl/ZBek6BZPTGz9a991kQyft11V83CMZZXmuuauoQlbrg2KKjYcCjtiM0McYPY
 87enLgAAAA=
X-Change-ID: 20261007-cv75-uart-44a6029b6c31
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796100855; l=1249;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=I3rhEncyXhVRKiw0xXJyNDYH/6cqzUiTQLOf8wOL7NU=;
 b=yhHXxJENvkOPg0Ll+A38U2j6WmaceGJXrSsemWbWjSS9rSP5oGjv7IQwQ3UyxhHYIbhfjqqcy
 Aztvs3cW5w6BVKai+x9I9rsVOzdQGMToI5S/jnPgubq5kkmcGCue217
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com

Split from the combined CV75 bring-up series. The 8250_dw driver does
not depend on ARCH_AMBARELLA.

The Ambarella vendor prefix is already in linux-next. The CV75 DT is
also upstream and uses ambarella,cv75-uart; this series documents that
compatible and adds the matching 8250_dw quirks so dtbs_check stays
clean.

Link: https://patch.msgid.link/20261009-cv75-uart-v1-0-38c098efaa99@ambarella.com

Changes in v2:
- Resend after the ambarella vendor prefix landed in linux-next. No
  code change. (Rob)

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: linux-serial@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>
Cc: linux-kernel@vger.kernel.org

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
Long Zhao (2):
      dt-bindings: serial: snps-dw-apb-uart: add ambarella,cv75-uart
      serial: 8250_dw: add Ambarella CV75 quirks

 .../bindings/serial/snps-dw-apb-uart.yaml          |  1 +
 drivers/tty/serial/8250/8250_dw.c                  | 32 ++++++++++++++++++++++
 2 files changed, 33 insertions(+)
---
base-commit: 34cf6dafc47441dfb6b356a095b89c3585a93714
change-id: 20261007-cv75-uart-44a6029b6c31

Best regards,
--  
Long Zhao <longzhao@ambarella.com>


