Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763966;
	b=AN8fg6W6M1HMKbellk7e8ULidltuv34HgGHOEWlkOz2JiCsBfkF6qtrTmWxBZTtN8Xcy
	 5zk8nCQ8qNA1B2YlA9+qYPqbpHJCq6AY3xbKvySrBfHo316979goJyPzZ1uQlGKbebf4M
	 zuwXmUdRg9pKm37GjdVgosRnyHdbxBoPTcVs75F/pLM7UNfpaecjR0+tt0nTfwIqRvVHO
	 Jr5tnSK7AltJcL9AfCxs5n0VjyQLMeW5Q5Nn/Rh2wXVGMaorS/EMQ5J46nCcq8xbb6N2H
	 uqPqXwlZRJTbifJIdaiKuNogOhJyFkn8RFQR51BNWv1KPldnCMnxhyD9l9rlhPOv5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
	b=GOkVI3y7a8tHxQg8/t5bLMis1QG625Ph5cmrTrirGhnv7OPqTeO+arfgaJAet4tknZ0n
	 GaxS9QbABdYwBUqS1iFGJi5vwxhqGMABcCPQPkqHlZo73rQUdOTYAHxtDg8v4czyGJI7m
	 WaTNB7cE7BQMA51WXUziZCqxseb89yhdgoYHKRHEVH7ed52FLNut5Tvok01SL+drDpoTs
	 75xV0j/n9tLDsom/PNAAeiwHuB+k23XYNwrg7KyVRR1NoGv1eUzqoYYtshbIJsYdAnoEv
	 OcKpmhtYVQWYkSbhXZxZuK/bbWRTnqLmifW2LWTiLOdzX5f2jIjO3AH6GVRVH2Rgd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="d/J3KZB7";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF83606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 21:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d/J3KZB7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso1350945e9.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 13:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796763963; x=1797368763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
        b=d/J3KZB7pS31AfY6x/R0t/kPzRFwp8WuZ5WCQzcuUxHiRY2ZHckqh/a2IuUk3lgflg
         p//Zm19I1X1CGUCq37b+Lk0H372Wazx+MbxpvzfC/Rbw3FR06cuOZ0JvUQaQQLICgeUj
         czs1qn+sRV0l66/OA0ZtFuihicVea3/mYnhswl03uf3GSxOsa+JEtgnq+VzYO5ToSAuA
         B0tRVu5rqvZ4q6jtrO5mIX1i1XEt7f18WI/iagasiBfkVoy8NB0HiF7qQzsixWdcFQTc
         rLursBvtJUww1ByZdyss5q4Sz4P8xMUk4ccIMKEyIaauQHTjELLWbCAmujxvQbPPfWcJ
         ayTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763963; x=1797368763;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
        b=F745ZUfGU+q8Z8tYxVVgC9TBRVZnQGCXEc7Z8JVkPFMtgBP8PwAwzQbPyde0gSg4jP
         w5uBsCFQ/eGfQOjGKDMaa2lfKm1/NvWSZFRhxCb9SBEgdvsZ6kJ8sVwGNvBl+J1ekCUz
         auPGm6jpYA6LIpFEiz0N323ZaWPYLOGKtvCNuxZ9OAY78O+YCkrSfQjijOi9wychJtoq
         tuFhUdArjedfBK7Zcv+imvYTcw0X537KveNn12xHg9I3K+tQ6QyELm8ZBt1dMYHqKJG4
         eDBbMeCCJEQqMZxBjPQTrEDiEK8mI8/6soQ6ZTm96MrBgGslFLDGz+Ui3Lvkq/4S87B3
         Ehwg==
X-Forwarded-Encrypted: i=1; AL+hErFimEUZlnVj6DX0m/HQ1D5cRDBOvwdBMjfA7xxDpwdecD1I4GsZmqqVe8ZfK/IHZrsKrFnb+cQ13gnleM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vKlHQ9jQNEjmoSxAHN3NYtCoi+ED0cAo3X+gzQWQVv7mGu6y2
	1xylzYe41KrcbaLBZ6PilOyFHPBaTOEit2uKEvmVQem3aN6YquU/nWRRvRJd+9AWoN8=
X-Gm-Gg: AZFdTZempDLxlX7yXKWavWSgHHxL8MDEZFg/Qo1xQ08tz/Ademq7fY1wHJI3NQC1rcb
	mLIFqhgmcGA/O4SYYJJnHCAI9MAs7YE0Onz5hPB+OVDgYJZzbv/vl2UA35Dm7t+qVcwjwbxm0O4
	CPinzUdR7O4Tl0yoHzhI8HQxKbPGaiQuGyzLOO/CsQm4t+DKCJgUe5+8rZ7fA5Tv9liqTrrIk1v
	ZHNn9SelofKve7SOohBt42dX6QiKFBC4z3yYyeP8apUNWy43g5WV4n7ayJrDKHgms4jX9d3/7xV
	q7yL4J/sIxrvYkdk0gupldGoqGmDceh7aLmX1UnJKBG2+RrmEOPSkUjuGFbVoVSWXvCvbLo2zXZ
	+T53I+zwQU5Svmkw8VJZwmC8U0s7rhkX3tjjt6dCr1wyMuchWLFkyrHv+HkFRWF7avfo7Jcu6+3
	Q7FMLt42CVd/RQQ+XescvQWvMGyMqKbX8qdT9VjBGJMEVhjeWdCKG9GgHI3a0uIjpVNN8qpk0uc
	h8s34nsrSx8Nqu4323udHuQmT3HqXoHKtQ4Zqs3fiFAYgdmYArc4Gtblyl9bQpu/jSSqmA9+nQB
	YC16PgrAYnY3SI3pJq+FuOqpj6K5SCyyDQ==
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr15313845e9.4.1796763963230;
        Tue, 08 Dec 2026 13:06:03 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02a338d12sm1456068f8f.56.2026.12.08.13.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:06:02 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>,
	Tapio Reijonen <tapio.reijonen@vaisala.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Frank Li <Frank.Li@nxp.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH] serial: Drop __maybe_unused for device_id array
Date: Tue,  8 Dec 2026 22:05:49 +0100
Message-ID: <20261208210550.4155398-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=3410; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=4gQDpWxOurdm1G2J+znLkLmjPXIJBzipYN8PL+jKka0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHEu7n/PiiNf+xt3PE3K4mkKqncgVTpyVxyyj ny7pQH0LlOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxhxLgAKCRCPgPtYfRL+ TmRCCACBGbVF9E6aEiL8Y5/0b7608DkYPOn/LZmXoEYJSilyth/cgj+k+PPDdAjddcmln9mCYsR v/1MJ/8ZdqU7bXGPVeEUZrILSQN75KNI0AsquYZF7bKTo+jFKx9KZ1IBiEF6gJdaN0+lNvvjnpJ 55/tmSAWUTHJPSwRn2lbPP10rbvJPsxzA0xuKp9bWfmX9546ixUakme+xCXHx+34QlWqRvtsJMy cUfPHBgNwth6eGdxgPuX2tPBnbonKuuR2eRbaPHNFn8DH8WhmFOSHk6FN82SUIG18vvxzDsqQLy jL12LASznEYiIWzlKlcS+8BB3YU8ryo/eQhO+hO9A2wzIkmm
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin
modules") MODULE_DEVICE_TABLE uses the 2nd parameter unconditionally. So
a __maybe_unused marking of the respective arrays has no effect and can
be dropped. Drop these markings for four serial drivers.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
Hello,

there is another driver that has such a __maybe_unused, there is a patch
for that driver already on the list (see
https://lore.kernel.org/linux-serial/e9ebc84efca3b347bde38e6134669259edddfbbe.1795601260.git.u.kleine-koenig@baylibre.com).

In reply to that Hugo pointed out that there are a few other drivers
where this fix applies. I found another one, that Hugo missed, probably
because the array has a different type (struct acpi_device_id[] instead
of struct of_device_id[]); the situation for that is the same however.

Best regards
Uwe

 drivers/tty/serial/8250/8250_tegra.c | 2 +-
 drivers/tty/serial/clps711x.c        | 2 +-
 drivers/tty/serial/max310x.c         | 2 +-
 drivers/tty/serial/sh-sci.c          | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_tegra.c b/drivers/tty/serial/8250/8250_tegra.c
index 1e616b6d1a1a..6657375c19c2 100644
--- a/drivers/tty/serial/8250/8250_tegra.c
+++ b/drivers/tty/serial/8250/8250_tegra.c
@@ -170,7 +170,7 @@ static const struct of_device_id tegra_uart_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, tegra_uart_of_match);
 
-static const struct acpi_device_id tegra_uart_acpi_match[] __maybe_unused = {
+static const struct acpi_device_id tegra_uart_acpi_match[] = {
 	{ "NVDA0100", 0 },
 	{ },
 };
diff --git a/drivers/tty/serial/clps711x.c b/drivers/tty/serial/clps711x.c
index f0f19481ce1e..a3f3b304d736 100644
--- a/drivers/tty/serial/clps711x.c
+++ b/drivers/tty/serial/clps711x.c
@@ -517,7 +517,7 @@ static void uart_clps711x_remove(struct platform_device *pdev)
 	uart_remove_one_port(&clps711x_uart, &s->port);
 }
 
-static const struct of_device_id __maybe_unused clps711x_uart_dt_ids[] = {
+static const struct of_device_id clps711x_uart_dt_ids[] = {
 	{ .compatible = "cirrus,ep7209-uart", },
 	{ }
 };
diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index de8a1f05cf30..ef60d296f7f4 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -2109,7 +2109,7 @@ static void max310x_remove(struct device *dev)
 	clk_disable_unprepare(s->clk);
 }
 
-static const struct of_device_id __maybe_unused max310x_dt_ids[] = {
+static const struct of_device_id max310x_dt_ids[] = {
 	{ .compatible = "maxim,max3107",	.data = &max3107_devtype, },
 	{ .compatible = "maxim,max3108",	.data = &max3108_devtype, },
 	{ .compatible = "maxim,max3109",	.data = &max3109_devtype, },
diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index abaab62971b0..352aaaa43070 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3648,7 +3648,7 @@ static const struct sci_of_data of_sci_sci = {
 	.params = &sci_port_params[SCIx_SCI_REGTYPE],
 };
 
-static const struct of_device_id of_sci_match[] __maybe_unused = {
+static const struct of_device_id of_sci_match[] = {
 	/* SoC-specific types */
 	{
 		.compatible = "renesas,scif-r7s72100",

base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.0.rc1

