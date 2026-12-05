Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491524;
	b=Occ6HANrib0AK18QyddtnInu7ttBuc9WdPHlSmcaD/jytK9sNpmBJqD0EixAkaDBF0k6
	 V9sFHX8ib9ntjlP03z+ldhE4oBL6sxg06t0ij/CByZ6F3EQYC67W8vAeX10iRlgBZ2rCc
	 JQ2hrbEdpqkBRTMvPPy7yfz4R2V5YkXqF0IxGxPl9ERrnEMiNT6VHPMnuYDHBmrnKt/dK
	 zV+CEZxEGtuTNhOiQ7v1xCVwLEA2p2nNjg/XK3CjoAtfokbWCqVI83YJAUfWA61zZlemV
	 LLbenrbLcf0f2qoO/VzkFlxOfuXgXYh4EA0MmHXH0MvoVjC6Iie8FG5rm9z8O4ld4Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491524;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
	b=CKbTG+p14aOx+RbtxK/2WPF2d6TFHOQYD9L0zZlCxpZ2oQ7JQZN8uuKIeAvS4HUDtb6K
	 +3SL34dp/b4WzV+02vHL2qW2OrIm3eaau2M2DDs9iyFQxaOeI/s+mry5zftnCRRZ6I1hg
	 Li2JT0wOHOBvOBT4UaXALb5hiK638LOtFp22KmEvipdanEuesMWlwqbXuLnEmPSRE3v5d
	 5Y3tka5FtXHQD3h0Hpt+vSSPSa6bkpARmmA0y/c6nJFv9Xp/3NwxOS10tYcHv9OLaapYx
	 Pk4k/uEEbB1xi3WSh72I5RcQ4Rm4hcRwSlY12NH3PQ81JTIRR+jS4FDpYiXI7qn2iKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TlatCKjS;
	arc=none smtp.remote-ip=95.215.58.239
Received: from mta1.migadu.com (out-239.mta1.migadu.com [95.215.58.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9EE606A691
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 17:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9EE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TlatCKjS
X-Envelope-To: linux-serial@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491521; v=1; x=1797096321;
 b=TlatCKjS9o7ELk+0VmnnbHBaCafw1GBWC24rfe+8pSInmlIBV31NHUh3DG7SjiDz0cN4uop8
 PnPkEPBv0SunGfZ8gtdFIHx8p8NWpgBtYeGyT5rhHQDI0oO8YVaJj9x9e+IRW+b860M6TvN4SMG
 R761dCkCHN5VJjjf0pUVyUBQ=
X-Envelope-To: linux-serial@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 831316b2336dfab0;
	Sat, 05 Dec 2026 17:25:16 +0000
X-Mizu-Trace-ID: 831316b2336dfab0
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, david.m.ertman@intel.com, iweiny@kernel.org,
 leon@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 bhelgaas@google.com, kwilczynski@kernel.org, markus.probst@posteo.de
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5/7] rust: i2c: remove the unbind() callback
In-Reply-To: <20261112005455.1224352-6-dakr@kernel.org>
References: <20261112005455.1224352-6-dakr@kernel.org>
Message-ID: <1796491510449.3251c715df864fa786afb370f6daac9a@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:16 +0000

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor
