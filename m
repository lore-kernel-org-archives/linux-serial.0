Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711345;
	b=02lSELy+3r7yxL9/i1OKQ5R4w5KYTJeZqj1pkQTKY2z6MNX8jquO4VWSJms5aT+jTQnQ
	 n+IWG4CZMQb8wmOvJYkW0L62mB9rXYOHayiKvn37i3kA/0WwuZbnQRhq0J+K23z7NEL1h
	 PD+1O7HNGVfGYkH4sY00WtFuvSixeddRSqXVjTIODQigfHLZq+QY4sexCOsi09/yegCqk
	 kqnDVY6LJUFWsEafxBtysdantuMNjDhe872/RnglOVY6ikVwspOfpqDew3ObG3WnQNhy5
	 l1B85pKoUpponOpgevPTHfYrSmFPqp/43L4ftJ1A0sD1JlGh0GrzdmKpUxe4vzP5NQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gCUxMwLCMBDRKvr34iM3CUSGXCKEyU2f27YxdUPqk1A=;
	b=LV6UUU+t6dqxs/XVdmqECGN5IXv5qNSjIrbVDojLRdkHBWdQnMqXaotR+nxsmDE8vuk/
	 cWeyU1QpB+Yy3oTevLhNpV8b4roozK4KZGHXnu0Hi1O3rO3v2y4ShM9tTF7+Mqr9J9lHL
	 ZfYlolng3nHR5KOAuR/68Qi2hZPsMyP/glmQEdnPVzI1ygH6ziYiiomQbc1tGGoXeHA55
	 hJNqGqSPBQaSsNOxT4i/IO/m9c78q65a2Xy93W6ky33QqtoWsc6G535UzsDqNJNw6WTds
	 WebSC71eg2JmW1XpSiH6O1skI9w+Y7BOkHjf2KnHdyXnTX/W/nbw6g4YATZeSr6I3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqpaOjY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFA6606A330;
	Tue,  8 Dec 2026 06:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqpaOjY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0B61F0092B;
	Tue,  8 Dec 2026 06:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796711344;
	bh=gCUxMwLCMBDRKvr34iM3CUSGXCKEyU2f27YxdUPqk1A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zqpaOjY1/pYdGr/eec08FA9q62OrerdqlWlZ5nxcW9eYXPcVFSBIv3pJPCygp7Bp9
	 VYWVkBX8SaysJ5XfTqebFWEpQsTMzb1OZpX/YDLckz3yoiKPFcrBqVEPJlybbMmvXZ
	 FRe5z6URxezrIqSaERZwa9EvUxxZnM8TGup1my2Y=
Date: Tue, 8 Dec 2026 15:28:59 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] serial: 8250_pci: don't re-enable an enabled device on
 resume
Message-ID: <2026120849-gargle-roamer-0c09@gregkh>
References: <20261112-c3-n108-v1-1-d48f8da5894e@illinois.edu>
 <20261208061529.1263976-1-weidongw@illinois.edu>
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
In-Reply-To: <20261208061529.1263976-1-weidongw@illinois.edu>

On Tue, Dec 08, 2026 at 12:15:29AM -0600, Weidong Wang wrote:
> Hi Greg, Jiri,
> 
> Gentle ping on this patch. It still applies to tty-next.

I have no context here, always properly quote your emails.
