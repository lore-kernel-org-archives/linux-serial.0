Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156201;
	b=UdilJYdWXbgh34doHhWo0bWDUupB1rbocUgaklbH5F5v2Eit+xDb9XyKzGnHJFApxbb1
	 8crQTksoEr0b4qOKwG6BTAmD1+9MaNGXYKiCwRH3DnFe1YNkZ26zmSdo+VU3bFLd+qH9L
	 7BwllqNexMWgksEg4amIZAwZw4tAndutXxdT4aliMebWb3YhqznEDskLcwXnGTEAFwktm
	 22nGKLLxNKktxj5kRK3w7IQIyvgtSlO03l3NoC1aDl5Gp1eDbZ826GJ3Rdm7CsB9SzKhv
	 lDBNPqR7z6Bs6lsncYfPAL2o9pB9n9WrBx2j6RtkB0B1mmwHhm2VrKe+W9/W9qFzeJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8dn30yC7qt6lFStxKecaRg6p3qZlwPQiXRVv8WQdtfw=;
	b=yOKGI+54lCSVImcNgY4zipbOjnE8YdUCF0T/RXhFWFw+BfjbDr9u1vAQM7pb57MzzOCW
	 n/PqYM1Er+YuaiV79GMPlxmIi6hLDI6dzn5No4+oILw6jJhtdQvHXIWXzJQk+FKkexIfb
	 ZX//EfetzkcSArGNvdKAVP6IdmyHmZOkF+qDNQahLNYQhz9k/lEfTraI8YtnphU3z3F7l
	 GxVvRdE/UQJP0W8/cU33E7NDu/yjcrSiZtsHqxJ+hj92KId52TG25T/dqWDaw87G/4hy1
	 +F90sjC5FssGgeSjLgRX1tfVibSM3yHkrMyC9yUZZpBWIvO1rnFofHiPx2Fu4HCY8QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFkXQFiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3827606A31A
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 20:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFkXQFiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D7F1F000C1;
	Tue,  1 Dec 2026 20:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156200;
	bh=8dn30yC7qt6lFStxKecaRg6p3qZlwPQiXRVv8WQdtfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFkXQFiEYQl9HpSS3DTxcLYkuuzkl/P7e5pdlyXI5o25vELFxd5+L1ocVmCQawwYM
	 4MkAeN7LSQJa9hKMMzzTbYvDHPPyWJ+CVzfLAOdBreH6XBMGutvuRSwvViSkuHJ7Wr
	 XVykGe1hap3aNOgLu/XxQcgps8+kZMrnpbrsvJ1G9+3PM6S4QHhvHigNfDUZtbHW0d
	 kGG42qphzswKLqgHomVdQToFp+8D80UpC3dlNXhiYA8KnByDdD92EzQm81U6CB3H6F
	 8FBLUSIGBjjmr8kNHSsZROND1PJlPJ1MO0Ws3CL1JsS9h9CXG0wOLhv1LPFQ4+WaV5
	 b4ultk/C+VmxQ==
Message-ID: <sashiko-outbox-244159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] arm64: mediatek: Add initial MT6895 and Xiaomi
 Poco X4 GT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:16:40 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-initial-mt=
6895-v4-0-a7079f1d94db@gmail.com
