Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286006;
	b=4qJet9DsLaL7Hin0EhoFiSCYRGw0CsEtbvcSPyLP3oT1mnS4FXqN8NsH6thM3PzXaxmX
	 VxrxH6RaQ9mEfIJ787eZ65+N2dhjbq8nOpsylR9qZRF3W5L94mTLlrg20ZGC7zj0dWui4
	 dfC0bIfUZmItohIWNIM8mBusRukIZ+i9zSfnByJIO1NToimtyOG+foM2LWoG/Z6cVWVXP
	 UTSuh0Wj2nZJZdW1xCy0MD7JWzMsn3GrOXqyFG1lPbwEKntHBAXV6GrtQFjcCLLO6GAOX
	 Ofn5BCqQL1mO+ciZcRnStRwWRF/KMrqbFQeTBG5bL2HGRHj27jx8UL+fg/0Rw8NOBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286006;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uYi2mKb1l3VXTpmP0Ld7pNmCoTw8mKqngurbEZimAlo=;
	b=VZ+SWBcZwsl3LLLI9SuuPVTnDKDFdrRdYMBddLmN6YthfhcyF5i4cGtLYAzoaAsiHLrY
	 KCilySqlTIWiVUD/2VMeaa2EeRiPSyTrfyoQlV9LHwbMwRQi5AgDRkZzMSI+ajfIMBQ6Q
	 b7CXNiYargtdxh6v52esn7wpg7zformB3aCk0I+5RoaUgWidJUC06BmGR6vJvHep9jsdW
	 5pzGFD9OSS1cUh/vbErXIeYbKoXcUwoJxFcHMt74NqMS1bjPp39oeITUL8fcDvM2I0zJB
	 ns2Bc2tMtEuVTK4EEJ7vpk8zPuvzn6ncKZvuDsrz38bI6bSSKmGx516r7nZpVeDnaGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1234606A326
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 22:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1234606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c93485068so10611985a.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 14:06:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286004; x=1797890804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uYi2mKb1l3VXTpmP0Ld7pNmCoTw8mKqngurbEZimAlo=;
        b=ATCfjDpeX6p1E7SHv1fl2VDZfYzdsm9oLeyLtLHsUr7JkEhriz5b9f7LsTQSHOqUE0
         1kMa2OkQYhWyer5nEwWUwhrXo0bizr0iX1kY2EJYUEBHD4AINGKUQQliYxd1CMWVfozz
         s2Zcpf2gh5jNb9XrBdG6Ugu9CzQoIfkeuPhgbBNtyxiB1PxA/IRpeXURmHuBXskFfsKM
         zFLYlMkgBRjHWWcplgoSwDKIR1Wqizjh8sn1aOFKrr/Xfj+ZprbWfpt7A/LsvFOvO2v6
         9KWZ2CmxH0uqSuABBDI+JIA9GQTEREMyTOn3YNr4CLGBJJ+GrdC1JTlMscre/1WEp/XX
         OG3A==
X-Forwarded-Encrypted: i=1; AL+hErFdofpONSCj8R5CXKM5LiADEJF2m0EiXuozF9DNEtbFIpS86WlXu9TlxOtQMjrsaLRH2Q6tKoXuNacZ50Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bppXgLoc8GtzmUUvPpn/O19BeFzE6iS2OAEdDrCLFctwRN9QX
	Wf/k9d4cqRMHcM3dBl+miTK6MyTIgQprMJfysnCK0G9fHjNa7aZPHFOw
X-Gm-Gg: AZFdTZevhBzEjzffGrRUoRgvlAqQEkAwGX7KgSj/Ap41fmb+GRyPhf9z7c91jfMLpu7
	khdrnMEAozpNFg9bW3bSOClgpKuScumi7Ic9KhewNZWFOMxvuumwbO5vnOIUvnQhfDgO2aEFfgU
	tyNPpwABtPbo+vjQyhHYgGPIkPE+qWRIKCbtYIr60TOpOxl+0uj5pxmLoZfaxMJhkOLi5F1hDH9
	jgs7/Oj3hqz71AKgNwabrEHxXjpWlGWROP0FKB8evmq9FsdYMGKwMqgmZkjneVyS2+Dzsca8FFq
	tYMNIIVdAfQ+jiGoaV1bgKC3mQfXhC2nPUcdk1pYTDtpKqvjE3wnhjk4oW3n9huQ6O11Mmu2tDK
	VaS8cO0Xv4wW5nTzHbVoeE38JjzgrXF4Lm9VEVJB/4Pnnz6ceshD9ciLn4M8lWqMnRbYAAEb50r
	wvO7F4vpKfg3jpV/bOWRP+biyy6AOAu3JyLhiSX0+XWZZPo7sZCgqiO07fA36CpmwdGNXh3mBA0
	Q1fuKVXuDB1l4FBITOvkH0jUkxzDU24zfKCAm8WifpxFsaDJ+NgZtHadiR64TBBI71I3UiuiDvG
	4A4AfSYA62sg/8/3cXMOUBbUqgFn+cY6AILKNMMRS+nBUsKkJjglwiIBC/5La2PF2KJVrtipU7t
	AJqZcsgvkZs/VsDrxmXRxm47sEtLj+XtLZ0AqWwqyDJSurb+fAUPDIw==
X-Received: by 2002:a05:620a:2913:b0:94a:d48c:440d with SMTP id af79cd13be357-94b0030b095mr1601658385a.29.1797286004506;
        Mon, 14 Dec 2026 14:06:44 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad735400sm24956585a.24.2026.12.14.14.06.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 14:06:44 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Mon, 14 Dec 2026 17:06:41 -0500
Message-ID: <20261214220641.21664-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayA0ToQoWc7K332G@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local> <20261213212818.21672-1-joseph@telaak.dev> <ax-ygBnSd5hm7Uy9@ashevche-desk.local> <20261214093152.59086-1-joseph@telaak.dev> <2026121420-ice-parcel-6020@gregkh> <20261214171951.84166-1-joseph@telaak.dev> <ayA0ToQoWc7K332G@ashevche-desk.local>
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

On Mon, Dec 14, 2026 at 08:24:14PM +0200, Andy Shevchenko wrote:
> If it has an ACPI (as far as I understood it does) I may help you with crafting
> the missing bits.

Thanks. For now the ports work fine through 8250_pci with their
interrupt, and I attach the device on the other end from userspace.
