Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474332;
	b=BI0ge8QuLQpjf6sA8M6inRmjcgEGvjRmU67XP7UP7cXWr9/pfZWwxNPf9IhRSNirdiBv
	 BTvCjIcSPekFvtWKYxKD2hmm5k48OhFcIJNQ6C60VSRYwS6LtU1OoWNxgFFOodisV9WLH
	 t5cl+1/flEPb1S0sDnoKFdBlT242fROFpD1XJfp32PZc18eCpPOrZwDs8urtC42DNCrk3
	 KwUvD/xvD0EjlwEVSjtU8SKrs7nL2YOSyVtrtIWGzjupWDOI9Bshg2yWGQDpVm9xkmCo0
	 qJY0QuEarKKPbUxnOW8rvr1r4ctUXuQqFdsY3qcE45M+rCmokOnt21+GDuR/fOTQl3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474332;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wCyrGRaUtcx4xGPnAB8IoT8tGXv/rzmFPqQZ0E3/1tM=;
	b=QUbn/850pt55p5qDmpbo4uX6NBjJseqm4GYQknJ2A4gSLStkJ03kjdrL8hVEWyIjfu7A
	 7QS/FxIJYMtzucF1hWFBKYcMi1GMrmNKFqV1fY7+33lGgOnlwnqDFjeygVkctNwhI9LXq
	 5r4QC4zeIA36PM3HBmuCpNl/ejTi0I9PG6TlR3PmAPExwdkiHDa1pAJdk9mnQfFlzw+3D
	 H6q5t5fUUvReh/YPECPQ83RE2iRxlBe+DoU21dG7YbuC+Q2Kuu0XAkb+b26ONvitzO5Yo
	 KhBHWAdlylKVvXqjUVy+hN3ZsEq1iR6OcJxNOU1xF8aK8b7XFqmeSZqy90+DyhnQfyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D5C606A31D;
	Thu, 17 Dec 2026 02:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdzaT-000000000GC-2H0d;
	Thu, 17 Dec 2026 02:25:29 +0000
Date: Thu, 17 Dec 2026 02:25:27 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3 7/7] x86/dts: Add MaxLinear MxL25641-HDK-6 board
Message-ID: <ayNIF1PdpykrS44p@makrotopia.org>
References: <cover.1797469863.git.daniel@makrotopia.org>
 <dc415c474bff756e1814429949d0fe990e2a71a1.1797469863.git.daniel@makrotopia.org>
 <sashiko-outbox-274338@kernel.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-274338@kernel.org>

On Thu, Dec 17, 2026 at 01:58:30AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] x86/dts: cgu node cannot probe with clk-lgm
>   syscon_node_to_regmap()

As mentioned in the cover letter, the fix for that has been merged via
another tree and has arrived on linux-next:

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?id=978632bef98818346c802bc75109b40a183c5c24
