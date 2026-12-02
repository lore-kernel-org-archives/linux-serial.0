Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203388;
	b=V3a3GNHvd2/P+Oa2iG5FIi0NCG9L0WrIzbwRyRPEcP8I7hEeRK6b0kzgQMXF2z2BwSx1
	 tuQQpbKZNI4rKFnTl5ZvQSeOCCOrVXqeSA4P63AwO8bEREbH7ObhZ6XeIdyUnhZAmUx9l
	 iI64dY3QIFTFq7+mGToV7OsMewFPhBWjeiUuS5GdMjUQV2oNG4dw5Qips9Y/I4w7i3qpK
	 knrq8ns08RFmsHfvdxE4CrIQHL5KKXBPlA/th6wjenL05b5OcGa7jMfUdEoEXnCtMO020
	 lHhouZ5zyGoZme/Rtov94umy8QAvqkJMxAQ2l4dUeb69BjU2aVfTbjOqpRZAL71+48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 In-Reply-To:References;
	bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
	b=nEFDiUtHM6eu5ewYL4MItR6oEiHzFr9nxdQdRMbXiRqah+/b9QzLk6fcd8b06+ZnHSbE
	 ZyeFarOhtul+mTYY3AgH+VM5mz++C6RUceUJ7HFIGo1Gw45VuPe8tlO/Ajchbf4l+0UfO
	 4A+T6n/I77mKsKPmhaE7TFyawclR8rXPOkwv8t5upAa+ZoNHiriRrb/LPFVcpAuexDe5a
	 fkTkAmjDPuxgRo2ke65rkGuBkz4mtV3MU3+e3iZio0+nE2Vm8S86bi2deiVaHqduHy7bj
	 rBD8jQWDgLckqokzFLpb7a0hRh7wrHOlXxZvplbvay+gQCr4qnAm84pugLcYkvTQ57A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=knpr2WbI;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BBB606A322
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 09:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BBB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=knpr2WbI
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b265399b07so877587c88.0
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 01:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796203387; x=1796808187; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
        b=knpr2WbIJywSSOsW3I/JauwTJtRwBS9jmZ2aEGNnCI9K3R438HizGtm+8GjKepNBpE
         l3mKRIgTqe9CNZipqTYvn16p3DVp0Ag6yl7CCJEWOOdPtqcalrdsrnMqF3ajNZuP7tUk
         8Ed7xJNV6RxIh/T7MBX3udgLBJFYNwqFmX04LnWvx/+CfyoILpXtych4NR3OZ3AEgNog
         x0KU+7MkMeVixEpX3tbzxuQ9GQzchc2rMuRMtI2aUfaHOnEvTTw0PLiyt6QXiUM3ueZW
         VichmevNyXbOFlIDjkyymgia+ozgT99fWMUmSsEGwOLtH0NEBFQ3Yfbz6jEedplELPaH
         7aZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203387; x=1796808187;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
        b=zTKMh8vQlk9i3Q32sqMuAv2Sj0swoq60wb6TH5ATOlhac0ipGS4zaG9QwWLzd8/gc7
         cj6t1yeXUDtFytD0r+o4TX714RCKSiivaNQcJ6MGBKhT2wEZnywvqOyPkE83Xz+g9VM7
         zcZpS7J6LKxrcM+Chfv9Qsce767cG93ozZYZpkqws4jNN1wMvVZVyfn4vIWDWk/5uPP1
         nE1SkuYxKD1RntKlUDbRiK8ym59kjuorzqsvwZifAk4ahb5BylCmImPAvfcQVqkYWRN3
         M2JpWaqAQr9txxw2C/XRKkoV0ZlGjGR4MQp7+kdYlkT+/F56GvDtoEx7xo13GaEjzEEL
         ybSw==
X-Gm-Message-State: APuU4Z/xbSNA/bejdTZSiuWNgk5GI3I7ISo55Xgs4PJdVjHQi0jDZleE
	EwZ3qB3/dRA7ukJWsvBvhBFcBwd1J4uBokC6uCvyqDLXlrqQznxifLaex1Xi1trfZQ==
X-Gm-Gg: AZFdTZfN+4RNNMIHedieFmlOIaZ/v1nVtNuLARrDujaMngG+KPpXjE9D0x896Lgv3ir
	fJpeQFEPtV75Tj80Vy/Z+WEkjb/2gETEV7aYPJkhJ6+6m040BzQwOdBOq89s0B+4sTcGofOf7RR
	rF6Ryk/66j41/HfYVlkR4nMWlXFfwNfxyWHRROqF9rIV8hjC1KqC0SiXqi2N0AtogwOZ19jI0Il
	mL09cNa9eJbkiGeTaTgqmibH2VIP65ZK6I1/y6bPVE+mTwO6lLgTP37v4rbN9Sv6WW2RcIYrPtl
	qLUIaiYPVyKknRvGREdK8ULlx2tXnhEMArVKs0kIGj6o/WmIJuu12FIzSzlTm88Q5ACKJIXP0Sb
	Nk1NlA4Y9oB1j1JZbVZzqu73fddTS3RlFWNa0q8aD+sJZbEQ4UVMlnJ5GU4bu5PWXxX+XAFLObq
	gEc/DmO1QG41uwp9CoEWeD78bEpuVibRobtrD35zAcXKQjVTBhhRi/qQN4K56Naf5wwkm0OurE2
	kMwn9YK6A04s3YTW3w9ue0kG7XbRTp1DQV/OlUzFqJzqkCaUXNnfwCgWKORX8VizFShwdIIZ87v
	Bk1CWl7iufDc+06DDCM=
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id a92af1059eb24-1b556850c86mr51246964c88.1.1796203386514;
        Wed, 02 Dec 2026 01:23:06 -0800 (PST)
Received: from 06-sysrq-toggle-double-register.eml ([2607:fb91:4185:7cd1:cb94:a89d:255b:5c40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm88879971c88.2.2026.12.02.01.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:23:06 -0800 (PST)
Message-ID: <6b0fe37a.fa539071.2f0826.409f@mx.google.com>
Date: Wed, 02 Dec 2026 01:23:06 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Subject: [PATCH] tty: sysrq: serialize sysrq_toggle_support()
Content-Type: text/plain; charset="us-ascii"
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
In-Reply-To: <2026120242-corridor-chase-3d79@gregkh>
References: <2026120242-corridor-chase-3d79@gregkh>

Hi,

Thanks for the response. Here's the patch.

-- >8 --

Concurrent enable-mask updates in sysrq_toggle_support() can both
register the static SysRq input handler, corrupting input_handler_list.

Serialize the mask update and the corresponding handler registration or
unregistration with a mutex. Both callers run in process context.

Fixes: 97f5f0cd8cd0 ("Input: implement SysRq as a separate input handler")
Cc: stable@vger.kernel.org
Signed-off-by: Rahul Priolkar <rahul.priolkar@asu.edu>
---
 drivers/tty/sysrq.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index f4571d05b..882d7ae43 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -1100,11 +1100,17 @@ static inline void sysrq_unregister_handler(void)
 
 #endif /* CONFIG_INPUT */
 
+/* Serializes enable-mask updates with the handler (un)registration they imply. */
+static DEFINE_MUTEX(sysrq_toggle_mutex);
+
 int sysrq_toggle_support(int enable_mask)
 {
-	bool was_enabled = sysrq_on();
+	bool was_enabled;
 
-	sysrq_enabled = enable_mask;
+	guard(mutex)(&sysrq_toggle_mutex);
+
+	was_enabled = sysrq_on();
+	WRITE_ONCE(sysrq_enabled, enable_mask);
 
 	if (was_enabled != sysrq_on()) {
 		if (sysrq_on())
-- 
2.56.0

