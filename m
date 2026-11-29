Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970292;
	b=rP5P9QAB6g+WXB33PDXKRliFn9OBCPdDLb0y0sQSaDhH7uxoD/gNDb6AxwAkgTjJ1qIG
	 nHl8BUvr2wyyCF7OuNw+G6G+XFVGcW1NbL7GV3CX/osW8tFPSibD1DEASf+CuaT8v1Qsj
	 Yq0UpiGm6QysbLKpIfFo1n1dj3bbguTFLOzFMwVAn0WZNZcWLJiqp/zkxGtCdssSXODTr
	 a9Wxteb2wnDZu/wPFgCjf8qBPVoBTRGRddtxcDS2baEp0UemkGPOPPmoTgl2os3Gyj9ai
	 B7guI9xxzcbSb94oYs7pp+Q+BBWJwUM1bTtNzXEE8Fn7QWOp6u+pMe9kxnljs8ubv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
	b=0FuLixcLjhG5Od+AimRjrYtKxXBahCElP4/zeinw26niSBKpU2c3BgpTAI5rQp+DcCQC
	 fPwGAG3uWE0zuirFE6hfjWO3yd1pJ2h911+EPWC9lq1/13M4zNKehSDLSyrchig2kW3bs
	 Y5UvfMgFuNcE+ppSttLZiABm0vYwu5nh8DviOGGmS/bAy5WYi12gla+Q1Ylv+PBKn4q9y
	 LcXD7LhU6dwCpz8LDP/3EW85dTGVT6DNgK+x8vaBig/eBhTtAumTOQlBQpgJBn7yCq9I+
	 8sUoUklNKwDReHI3VOJeduAcEp2yWQXqMK7jBoNJds9b9pXQwv/RfsP2iEAMDEpOjgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhMXdH2z;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028DC606A32C
	for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 16:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028DC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhMXdH2z
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so90401095e9.0
        for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 08:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970289; x=1796575089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=IhMXdH2zmgDCASadZpBtwJnYyhuG8X2dPU/oxhX2YwZTjIaWEc7ORzWv4G5inZ6s5x
         y2wmqWCUH04EKxNVl5L12n/AAh39J5bvUpiivjhfgdEOAdhuAz3iwnc1MKwRBTgVEy7Z
         O+JPpsziiPPMGZu+tg9nIvqss7aC5lki+wO0ZuVrjo5PwHlFJ7JOhA+2lasgHzZrL9Ac
         Sncm7383squ1b+Y2r0JDNxinZasdK8rKY24asjQ/E7fAvD890tlz49Co90H9yakSMK9h
         us2a+/vrxmRpH+MCFUrrAc9cVUpU0kn56QuPvKs/vGBx9939ARG5/rBV9ZaPZrfhpxk7
         euig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970289; x=1796575089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=c26zkzTBqXhCFvGzsw/VBEmQvZCkpH5WUOSqfZmD9LCb/hoFOgWPcao8AKMchjBF9Y
         Ztwcv24tmjUwdHY7Yo53p6HF72ndzSzDcn0L3YKB1FCi5U7ya1H7BlU01KTR0lN2e7t2
         G2QatjvrCvUn2hsgyXvK8ApBW5sDEOPHMoK3crZA8i4MwAh0zyIpdYuL3kZKloLnvzg+
         aWoAQkJ+81TD4au3FQcA15C5/GoEcB7gV9JMZrQYZ9IFJpv0fqatRMkO1v1vKsCpjFQo
         BrYdBBYA5zgXJSoxpZiPjymHxWrxAbyZJDxnaGXGqmgKmBgEkdobxpgP4fbni9EywkK7
         PAnA==
X-Forwarded-Encrypted: i=1; AL+hErGao/eGInqin5Ea+nqmkaqnl5qfP41xQ8XJRDMRtPO5bbtKwF+Ap9dDYjrvZsd39S43pUMPBSrVqdV0qYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/203N4DF+BhY/rh44jXh9/yOiTC0rngkZICpW/NaiXIdJE8KTR
	5h4ZFfkT4GHum76Ea2IicIkDXq29NZckvszA+ZPTimt8TTPdEQ7I6FDh
X-Gm-Gg: AZFdTZeHUoUseuzOFAa+g6/0tzeJ9fVq1Bp4TidP7IJaNu6+4tNPvoAxPt0tFvW/F7T
	JqsMtKfnUzY7gBc3KzuvcIlLVqyFY5iw0wQ475BS8YoEUmGg36Dwcqchtrc2aCdEwwJfuAcqbbl
	v9rXioQRR5+2cxsDuzZz+X7mirHcJ2OtnRPoXqB0k2jkZShcFoBhsq2l6wLQ7PUFi0RPEtYkRJt
	VpJqzNrPugV6nqxfRwg91Qr4pBJJfLop2jyzqRA9x5Oevyj2L/WdeDKaR+/FOdKG+eV2KVkJ/FR
	gd5DNgVcXMRFUtnh8eOGxozdKDFq9vyMuZpRWzWWZU5V59aML3rhRTCTp5T3op8OTFsm85DLOH3
	DcNlPqRwr0VsWSPJ5KM7WFPcycybCmgUjrYlByni4iomRM1Ppt1QuBD9MJUHt+LZ86GtqZ0DqaS
	2QyOE1yzb5tjz6vzEd/kw0jHHIQE7x4eArYDYnkkk5jLqHh53VaTEuAf5uBMMAlMYj1rF1/xpd1
	9R4P+qYfBXWkDUvNsc8+RYsSA7AWSeU2K+MizUK00i94E4SQAmH+gN6Q9En3emiZuKPdKS01/5z
	lR+S3Nrb72WljXffzu7wgU8r7b34DaP5AwldL/dZLA==
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr599783345e9.27.1795970289183;
        Sun, 29 Nov 2026 08:38:09 -0800 (PST)
Received: from localhost.localdomain ([104.28.179.233])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm900861855e9.3.2026.11.29.08.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:38:08 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Niko Mauno <niko.mauno@vaisala.com>
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	michal.simek@amd.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	jakub.turek@elsta.tech,
	andriy.shevchenko@linux.intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] serial: xilinx_uartps: fix oops when disabling RS-485
Date: Sun, 29 Nov 2026 18:37:58 +0200
Message-ID: <20261129163758.146604-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261113145000.17691-1-niko.mauno@vaisala.com>
References: <20261113145000.17691-1-niko.mauno@vaisala.com>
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

Hit the same oops on a Zynq UltraScale+ RFSoC (XCZU47DR, arm64) when
minicom opened a uartps port. With this patch on 6.18, disabling,
enabling and disabling RS-485 again with TIOCSRS485 on ttyPS1 runs
without an oops.

Tested-by: Eli Gavril <eli.gavril@gmail.com>
