Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287088;
	b=LH3b0e37+ldC9PgPazxj0qVLOWdiz+0aBP2YkIMqqxIwAe7qWn+t9MhTtF3WPCRiZDij
	 hjj2pF6ykgTBs33BZmZvvMMILGaZUR+HAIMUfc5/03/9eUtVvf1DjQuMIJYv9XGBl6VBb
	 N/vOuca0VFTpOTwDy481UCJm87Ps1xGxAY7a8KzrP7RP+LDGT4uQWMNA8WCWoC/RXStKk
	 nomJSNIHUzv0q1fiT0Y0VLPeiYaEBTOS/oQQ6YkB1zrpOJEvspptq9b1vw8yWil8KRoNq
	 5v4hS7iCrEvYHVjLHG3oYbzyWybXnFDPyMa3OgBxYWHqkMS4goDR0inPEIAFWdMbINw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
	b=0heI1tBnnnA/7Iuiq5xChAWZv0jSNl7Vm/RVchRkN+kwxP9kqxN5RoDQUH4xqio9qMBb
	 5zpv/V+ZL7EVCdGdht8sblTWEr8u+CA9UMQbJTIEIQmwFGuIclGf/AoW5YuwX+mHI9DcO
	 gceiH/Swpybr+GTixNx/gUmhD9zaLfqdF8RYtZSoPJe83L9xXP/1i4X30rxQKZdmeXtZz
	 3fXvjky8xNP8qWlteEPkDJSeGsU+jBDqXS0SfdAB4T4vtcAqrqoQdcCoAZyGWU0LfqzPD
	 hUGw3sAzjxnCe6lKTUd95nf4ot0Kon0xvLXtlXCqmRsSIPxaoT1+MuQMJzt9WyucJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGr6pIAo;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6885B606A326
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 22:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6885B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGr6pIAo
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b77be1cc6dso134001c88.0
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 14:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287087; x=1797891887; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=pGr6pIAoxdsqdHDIpyDTOgp8PyL44kruEs8ybXGB3E3inufbFKPa56v5xaI3eo/zCB
         wlGd+kt2dWAIMSxBaZrZ4wElNdVSp7GrEuoLJebLRCoqKaCCA8jQBM/t3FAQIdOEKK9q
         RFLr0/vzUL1tbNboycfNB2qCcpOJB6zq1LesFs5OlZ9ieSHwgWSH0eMtNaqZMQOHYWE1
         ZF2gKkiQ047RS2005VQaxRqNsAfZJn3BncJEZj4P4+8u0OiTs/34r+BsdKsGa2oDLR52
         UrMJ2YNXed+OxsuPQBjj3B+qKe3hNHg/Guj9Jke6QgphsBdVMYsBrGuHZmY8lEP72RJe
         BawQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287087; x=1797891887;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=TCqHIsRoDWH+OZEVp0253FFAvIRVCGgqBFyjXD4fMnPJL18QgYLgnmZhw9VEaJDUuQ
         gLDwSEqB3ZEak+MIk4U5bhLwRHvFQXWC1BIo2I4v34FJuZnNO2/WVx1jCmqk3ITb02GV
         DcQkVxmoNG5Am92UlDu5r6xuuiVibQk2utAP34pK1C3/h8xivR6NLIA85wPu2LTdEaAP
         TeR7EqVX6OA1nVfhpjurJCO9h2eAdKESf3mWfVtfWE19m7/lcJGXmQIG6noyF4ALq4bO
         uTh4JaQJqonPwk8pNlQRHSGQPg/rLYw7YHJP+Q2Q2cfCYt1R2tI01ia1Ss88BN2Hct0J
         zu/w==
X-Forwarded-Encrypted: i=1; AL+hErG0GEkBdMP17kT5HsN6A7ko8xP8T1NWjD8Csb3BEmK112scI3Y1HdkrKQ0bFMvaUjnGvSnnkh28yeLkCPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ld12q612K9jumaWS9FdF9HI3R+1dxH/t+dPndyp3mR5UF0Jhj
	KePhJnR2hn5AZb2F0h84/2ydtPZst90yrf2Thj+0cKr6VKjIUPZkVVGXtz96Egp1o3kneQKyqyi
	guA==
X-Received: from dlar27.prod.google.com ([2002:a05:701b:21db:b0:1b5:f910:ce1a])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc91:20b0:1b7:3ad5:7c45
 with SMTP id a92af1059eb24-1b783bf4fa2mr38330c88.15.1797287087181; Mon, 14
 Dec 2026 14:24:47 -0800 (PST)
Date: Mon, 14 Dec 2026 22:24:43 +0000
In-Reply-To: <2026121427-angelic-release-e0f8@gregkh>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026121427-angelic-release-e0f8@gregkh>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222443.2469120-1-elkin@google.com>
Subject: Re: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL hvc_task
From: Elkin Cruz <elkin@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-14, Greg Kroah-Hartman wrote:
> With the changes here, you have to find, and then test, this on real
> hardware before we can take it.
>
> thanks,
>
> greg k-h

Understood. I don't have access to real HVC hardware to test this on, so
please drop this patch.

Thanks,
Elkin
