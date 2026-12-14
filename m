Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240716;
	b=dvL+ISKwkw2KZezfE58za6JbVS4QcfWVu1kwi8MU49Th08UrU5V7GqQ9UbDKCA/0DCC9
	 voY7JJLNIU1Y43cwwgouuA0XYoytV67FAha5QULlDb7xbeH2bOxyTChNwZDvsBDuPGhYN
	 usCcpcTMbYYxgE8OM5uZ+z6V2Dl8bwtrQhvhGLMS03Vvv/6ZKiyy+r65V012ubPTWnPBx
	 a6e6JjRlRPHY47tFyQl6xk8S92D1zhP0dA1XTxbovXL03YZCz+QVlh5XGCIx9w1zow9Df
	 /G1mMK4DKKxQOHU3BfC+bhq7H018HhNH9MHpGbSt5TIt6HR1Mwp0tSdmwRr8ZcK8aHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240716;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j6q+F65c69Jo3EMo97Vqe7ffAaQy5UORNzMiufBgg7g=;
	b=FdmxLe6AsY26nk1dE+TQnG8b5pGMEgn6vN2wPtfDbHtvujtPSND/d7PEwGHakmIIKOps
	 7bbWQ0kdVnMK2YyIYriDlelbXCTR/qNvrQUlTEDij8ubuFXsaFC2Mnhn1N9uAYWDhte3k
	 fjMuauPqprn1NrChUNXwzSwap+a/WsZXdyvZ/GUX+9a0hXiLK7Hhl/aHcK4ihvl6fFtQg
	 +ZpD7eRGJobTgwoFC9tfL1Rzx6M8kxOp/X/lkHFbrQyHEIshSKi0KZYDfbkn4Sf/UulDE
	 p0LMM+OugHNrppvgYHtjyJcTrmBgsb147nvcTqJ1SgLCc3FRN1X80ng4Ae/IBOV1ziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6312606A327
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6312606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94ca20396d2so11774385a.1
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 01:31:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240715; x=1797845515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j6q+F65c69Jo3EMo97Vqe7ffAaQy5UORNzMiufBgg7g=;
        b=m1Ah+iTtR4qKu1dl1RAFAuLY+dhE518TAvW8puDQe5h81W+uYuypB7hjKltM9ZX/bL
         OwT6mA5rGCK6Y+O2kFb/LLak+KXfjSlvAI7SD5xaOBoklwhGXAqNDpHlTqY9zv7LX9S/
         7B5Q+7NhLn2lPiUkiQ+vWXI1ZFbCIfYqFMF17HAEML1S6qRzO8Q+5ghVptJUyKO5HN1K
         n8xzv8S1mGXhX3KJOWtCUuGnlp7T6yxR9JmaowOVeAAfBUfztq880pqQ3ZK6zpkx1hxn
         Bc0kjbf/xcGz7yNSfCapOQUX5Hj9OtQAXRH10WiE+DX+bkRY09c5IIf7VpV7j+i8FKAf
         0z3g==
X-Forwarded-Encrypted: i=1; AL+hErFEixomqL0M0JOEp2ZOCh9zTNwFl8U2uPGiV9YdiOFdWY8iyqjzKpkVhhC9jFcnsvFS53X+q6gn4StSFJk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gFP45mOL7baT3wc/Kyev6Pd3NG2KePQLau3e3/WhF9A5YNMf7
	jIb+WkkfQvOhVI4u6lLyR+tgNlt+VbEpzR2OkiEuhznkR6ZRyukSvg43
X-Gm-Gg: AZFdTZcx6VoTO+s8vK0A9HTB0hLb4xiirL1MabdYjwVB1I2gbIH/FLoXBD9zVo8EWcO
	2OCmn6lAU+thUgs3rAm8GUUH0iE4M9IbfIQEaSZFkARTuGLM79lLtkK6AfCDSETN2gyly9KC8RW
	m558LY72wjgxSt/rvc92lw5qXQdbiqSxk0TK6IolM7yFd9P+iWhrye5KaL9oP+y1OOes42IArcw
	fnN6oiseGHkNE/nKO5LdiYSvecDsbJKsNTk7RiuIuhmSgU/K8xS6rAkyLvXc+QAagm/ZNOH5TVT
	QOUKh3Mw7drHhAw6NDYQs7k7qjGwiR31oWp/FlB8h87AAcY9h8aHdppdPSpeyyDqqwOQPo3nyf9
	XyiPuyMfXC2Mnw8OiTg62EuBKb2El9qZv/4PiLdIYh5yJXngdLNcFisWLvduRxAjwt3YUC7TxpY
	Xf85ZFJZY50xMnJz+5vUIAaqRUSMX+BMOYpgStJVhz0RQYMXE0Mj/P36qqG63VEqTgkD3fkKpGD
	Emb+r6Jz/SXOFwfnKRbGvAtuCGO4KxJ0RB2su1fKimRM9hbsPOIqny6xfvPpgdkKsBMexh6FeEB
	VPuqhCHMyBTXh/3x4OD0t/8k91OkKE9BK/KHoFvrJTynpApHlziVjs8K3ZIzu+/REcIGzEuN6Xg
	RxtrNtAJ0jVS8bKWO/ZFP+IXpA4btvv5NyjKZp38tCq0pu6WQheSuAw==
X-Received: by 2002:a05:620a:4544:b0:94a:d021:420e with SMTP id af79cd13be357-94b002298b7mr1076844285a.19.1797240714613;
        Mon, 14 Dec 2026 01:31:54 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c8d42sm356384685a.33.2026.12.14.01.31.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:31:54 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Mon, 14 Dec 2026 04:31:52 -0500
Message-ID: <20261214093152.59086-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local> <20261213212818.21672-1-joseph@telaak.dev> <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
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

On Mon, Dec 14, 2026 at 11:10:24AM +0200, Andy Shevchenko wrote:
> Wait, it has ACPI tables as well as DT? Or I didn't get the last part in the
> parentheses about ACPI.

Yes, both. The firmware's DSDT describes the PCI buses but not the
UARTs, so the UARTs come from DT, where a serdev device sits on one of
them. Their interrupt is a PCI interrupt routed by the DSDT's _PRT, and
a DT node can't refer to that, so the ports have no IRQ and are polled.

--
Joseph
