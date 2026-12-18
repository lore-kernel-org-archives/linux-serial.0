Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592908;
	b=hIpFjjLmblNAvM9oHHFjClCxom0SrC+nSkYsfDaK7BLx5YJwEQbRVH2kWFe8wj82xiqA
	 vpvmM7ZGZgRRgTsFzyjjXAahWk901VE2lIPZ6STjfQFmyzexY0/1CLyaSV7igCgJMsraK
	 kCBOOE6kiWRgxfqDt037jPtM9id7ftVoI/wZ9mfAstmu0Ncd0CMIKBfFGszdfGWlnguWk
	 uYSVEERrRNU50dnKcGVhJq3RZWOhmgATBS2Val+fDuYftINwz72Ib3VvAf8JbBSFzq5YJ
	 Z5cPgTbX2NBMK1oVmSCxkSOxCus9WVyUGgMKHRFsI30vqamxEt5dK8TOIYxrgk0Xmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
	b=cCp7Zvbm6zQcsu6VU45VKO5hSClPdTCtJjtac2fLwcbbfYAYtDksYPf78/nStTduzva0
	 M9iw6ysN+wbC0kYY3fYne7ATsOw07gw9kDFOxEdqLqvxOz0H9Xm+N11wfFZQKn1Kr/xZK
	 5U7/VZj1HWJsDL6wsXxw6BizgjeiHR0LUEQRZuwOtABPIO383cEWDEIe6wuQxYSBKmMqm
	 9Ljsav0w/gn0XFSB6/wHzCYcS49l6benFyvwAbspgdRaZUqR8PZlr4HAH+/wDuTaEMcdc
	 6AjIJhPtUqy9ElXepA1XlZNFKkepB0Q0Wnl+wh7rlKBhViZrYim94dW2He7f7uPlUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u65l/3UA";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EB1606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 11:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u65l/3UA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4637275e9.0
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 03:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592907; x=1798197707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
        b=u65l/3UAle+oZLc30atWETfcJLFjUkQ2WooGbKpceDeY6s30D4aCJI/XblluyvqJrT
         J9XBD86l8fo73Y/3SRlLZ3UQ3f1aarmgKRfTme5+KjgxXLKcQIbfWpLwCbe9mej+JRJr
         /g9CMXqvDl2UoCRM0x0fGVVnbGkgiCPWWEdw5PCOrtSOXbDX0KZgZlco6Y8D+OJXKtgA
         05vRKrRvu9ZbIbh/0abr3X2HKBw0ZhvsKjCTrhGTQhr1cILKBK7E/uOTc/gn/0TdLTs/
         TO4/Kh3eGUzxNuV98nbYMrM1yOhT4oyVvJE69kVy4kMEV+PutyS2ovf1avlMTOBDLG90
         Cv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592907; x=1798197707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
        b=SS7g4YhQjnvh256GkNexu60GpglJAiu+hqz+2MH7GDa7UJSf5KiszUSZMM59rEddtL
         XM6ufXJYaHa6GWDI+9IMqxKc2vKKKTiemgTeyi8Cl0CMDDsKNCwU9bhmLJevdMQTI4mm
         0FeloBbYnUxa8I7MGIYyVLgQ03LhN7yB+dovw6CVcYlXD8iyKgmOGg3/gKmoZZFgl3Rk
         uNFRNNocFEFP5MzBZ1u71LjyyVEw4n1m4geXJ7Cb898lajtwVWhdGGHgRQ0GxRL9GTPQ
         k7LxAiY41A5XfTvugYWG6IKyJyE41gQJ/mfoD0ARH8QSzP+z+mGGv54B20g+8PQZNBlo
         +sAQ==
X-Forwarded-Encrypted: i=1; AL+hErHZDLx8b1TezpP81Tn5/p8zhyixSTQT8OXtTmP1iO/BZoZd2OF5h8isov+xGkIfNO5lDNsSPSpixuoOgE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpdOtQWuREQFFnVt6N0tM72PFQdfp4xPAKCEJLjTDRlQvwbjkA
	vueGf+MK6damaxvA5IkbaVj4BAQ2tdPPwR6A3mlVqn/8kmW074ydfTJh
X-Gm-Gg: AZFdTZd7QPmuRRtjRnY+RZU9MJg5Uojsoijfjg5rN/R9O3z2IRZQlGAm8AgWzjxJfMJ
	XjyPn5gWN84fnMh0NmcqkLAPIJEqpm57F0ErA50v9lalibPY6RE1jkpcfO92Un03m6ElNy4Avmk
	48ee9aMMdlbOZ2/eo3wa6LQW5B7iELVL+odaom6lEz8UvZh2BtDaLUHbhsm8Gk9/eAmXnKAufpq
	QLzAZc6u9GXjof6BysMtCNKOFBYzNq/fcpkdBGcfO3Fy36p8HFu0mw4DphIv6j8riRRk1350ZZc
	Y2eaM9bd1cXOaVVsK1ciFfeCFAX+R0Hbl62dIxSQ5PQiTqARUa6Kf9Yel+wr9AH0qOZ/4NbBhn3
	sofM3aLPLUge1PpzF2oLXeyfe1dSTkFB04Vv/Vd8HBIT4eGzPothh/lW6/vcuEX2NV8D4s7brv3
	pY3hbEf8xDwmr5mIJ93Ul2dso2ERyqANTlyaPJWMj1U0CGrt9a+RhGy+/SF6ljOIRpjsGb7h05C
	hblftUXH3NYRzbmAvaOAMILTbSQQo1RE5HtgoRixlilSeIkneM3MSftJqltL8Mbzh7sP1r8I8eD
	NPIzb7Wn7yA95Wn8K7fg8xve6XgaGaAb/pq6wMG2CXYae/krQw==
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr89821235e9.6.1797592906569;
        Fri, 18 Dec 2026 03:21:46 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm282628965e9.11.2026.12.18.03.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:46 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Maarten Brock <Maarten.Brock@sttls.nl>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 08/16] HID: ft260: uart: add modem pins control via ioctl
Date: Fri, 18 Dec 2026 13:21:33 +0200
Message-ID: <20261218112138.31569-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-266077@kernel.org>
References: <sashiko-outbox-266077@kernel.org>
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

Hi Linus, Bartosz,

On Sat, Dec 12, 2026 at 10:18:14PM +0000, sashiko-bot@kernel.org wrote:
> Can ft260_uart_tiocmset() hijack GPIOB (RTS) and GPIOF (DTR) from an active
> gpiolib consumer?
[...]
> Acquiring the modem lines through gpiolib (for example with
> gpiochip_request_own_desc()) would prevent conflicting ownership.

Sashiko reports the same thing on patch 7: CRTSCTS takes GPIOB and
GPIOE from gpiolib without checking if a consumer holds them.

I see two ways to handle this in v6 and would like to know which one
you prefer.

A) Keep the ownership as it is in this series, and only make the
   errors consistent: ft260_gpio_set() and ft260_gpio_direction_set()
   return the same errno for a pin that the UART uses. The real
   arbitration comes with the pin control driver in the MFD rework,
   after this driver is merged, as we discussed before.

B) The UART claims the lines with gpiochip_request_own_desc() while
   it uses them: GPIOB and GPIOE while CRTSCTS is set, GPIOB and
   GPIOF while the tty port is open. A gpiolib consumer then gets
   -EBUSY, and gpioinfo shows the UART as the owner. If a consumer
   already holds a line, CRTSCTS is cleared or TIOCMSET returns
   -EBUSY.

B adds code to patches 7 and 8. Unless you prefer it, v6 goes with A.

Thanks,
Michael
