Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000039;
	b=27tMX/zrQy1iF+cLwQzUj/MOsXfRBQbzmbiW2uADLz4Q2ZXvyIeLjj2ydowE2R4uk+rk
	 LsIoY9jKrsAd3f2lV1g8Lm7k+rtC6o+vcK7J42JPNKWtlYeaxmmVkAqqq4VARtzmtl/BS
	 fybS7ZWhS2gBAX7FR+PQy/DaYe15Mn2s7uJIeMOMzU/Mu1+6+f9VRSbhdVrASEJlcq8w9
	 22zvTOnkFgieQ2+TpR1g+r7XalbXtpA0VkYlWSb+FnoMZI6V62ysSHmVek9oE+Rlpez7t
	 QNrV9aro+HIGmBAQWd42N9Rasbedr+xQcXFK+tPoFNhi+OtVaYIX9Nq7cV9rPBBDOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000039;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=rjCby20BqQsuqqBAClHsUNBxbg71ZzWdDqpML2fv11w=;
	b=kVEmqQPczPGoT95b6SY4fDrlNaJeDaUtU+Y/o03jLZa0rFpwZGyozftGs0SrRiEFyWf3
	 tHFSJ+TNSkE6k1dQm80wry7EdLBD9dYiCk1vBwjQ9D1M69xYd/g2/osaSZkpfYPjNsKsy
	 NxwLesidf4Im1BFIN3W14ks3rHZeWBEIjIp0MyqDNEVO3Duw5aBzWWif4N2XBg/WKCmCn
	 YdUwpZnBa7LlDeoV0L8R5fRtFneE3b2Bna0Dlxyx0yOc4lTr4T7612Q6squuzz2hQjEQP
	 2tjDiPsXZb7GwPM/Kfu89rw6nRSr6t0Bb6QrtQLYzfiOEtBPhBYTr8fj+TObxFVpAUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=w5UJHuxU;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C55606A327;
	Fri, 11 Dec 2026 14:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C55606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=w5UJHuxU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=rjCby20BqQsuqqBAClHsUNBxbg71ZzWdDqpML2fv11w=; b=w5UJHuxUrQwWnsLo7L+i9jcbxR
	ziCZMEyw0pB2zWPuk6tBpklsT4EU9DQu56F/S3N6kyy4gdeYKroMqZ3ZMUEWexbt9CyAtFVqDyKxA
	CSKs14Xe0xYvrj5/NEMSU+Hl1Weu9to/Wwi8RFGTTuwVLXmcaRNwzkUuckFJAlECXRic=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xc1nQ-000000007uI-0PLo;
	Fri, 11 Dec 2026 09:40:28 -0500
Date: Fri, 11 Dec 2026 09:40:34 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby
 <jirislaby@kernel.org>, Alexander Shiyan <shc_work@mail.ru>, Andy
 Shevchenko <andy.shevchenko@gmail.com>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/3] serial: max310x: fix use-after-free on remove
Message-Id: <20261211094034.568194edb97388a45123817e@hugovil.com>
In-Reply-To: <903f3350-30be-43f5-acaa-fc595f93254b@vaisala.com>
References: <20261120-max310x-teardown-fixes-v1-0-eb52c8b612df@vaisala.com>
	<20261120-max310x-teardown-fixes-v1-1-eb52c8b612df@vaisala.com>
	<20261209120314.0fb7f60439c40f7b768f0d20@hugovil.com>
	<903f3350-30be-43f5-acaa-fc595f93254b@vaisala.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam_score: -2.0
X-Spam_bar: --

Hi Tapio,

On Fri, 11 Dec 2026 14:04:32 +0200
Tapio Reijonen <tapio.reijonen@vaisala.com> wrote:

> Hi Hugo,
> 
> Thanks for the review.
> 
> On 12/9/26 19:03, Hugo Villeneuve wrote:
> 
> > You should really trim down all your LLM-generated commit messages,
> > which are huge, difficult to follow and not very concise.
> 
> Agreed, they are too long. v2 gets short ones: what is wrong, what
> the patch changes, how it was tested.
> 
> > Seems to me like you are just repeating parts of the comments below?
> 
> Yes. That comment goes away.
> 
> > It seems to me like these refactors are unnecessary for this bug fix?
> > They obfuscate the review process making seing what has changed (and
> > why) more difficult.
> 
> You are right. In this patch each helper has one caller; the second
> one only comes with patch 2/3, in the probe error path. In v2 this
> patch changes max310x_remove() in place, and the helpers move to 2/3.
> 
> > Simplify?
> 
> > I'm having a hard time understanding this comment... Is it necessary
> > with the previous comments?
> 
> Both comments try to say why the order is what it is, and neither
> says it well. There are two reasons:
> 
> - Ports before the IRQ: free_irq() waits for the handler, and the
>   handler loops while an open port has data pending. With the ports
>   still open the unbind blocked until the traffic paused.
> 
> - IRQ before the cancels: the handler can queue tx_work for a closed
>   port too. The interrupt enable bits only gate the pin, the status
>   bits stay latched, and the single-port parts read the port status
>   on every event of the shared line.
> 
> For v2 I would replace both with one comment above the first loop:
> 
> 	/*
> 	 * Order matters: the ports must be shut down before free_irq()
> 	 * waits for the handler, and the handler must be gone before
> 	 * the work it queues is cancelled.
> 	 */
> 
> Is that clear enough?

Yes. I would drop "Order matters: the " part since it is
implicit with your explanation.

Hugo.


> 
> Best regards,
> Tapio
> 
> 


-- 
Hugo Villeneuve
