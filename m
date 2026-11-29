Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980963;
	b=isDdtf+eJrJD4RcsARYbpFIMuo8IqWuawG43Hra8qnA+DE4UN5nuoKLfrwA4O67wlG/o
	 +MNxn2t/9UF7HbpXnpxukUoNnPbDdH9xg/s3fSgeA2ug5gUfPheVL67plDVrDbnOsqjiI
	 k14dJdvvf6sulw0sOsIqNpvQ84awskhoMLRi4D1rSFMvQCsXFxTkMV9SB1cbaOVM6P4Fs
	 UOPmzYbu+t7ibdPVcBGHqI0YH3pl3Go2DlYViaBQXehrxc8BFclmROUiSAMLdMUeXN9Zm
	 Y+Ptbww7DtTc9ydWK3zhJLsgGz8TUe3CaieQ6AOrISXL+EW9WENXDpPeFRRuYGSut+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
	b=RKmDPddYlVjJsaRETgzQv+Ai8XosQK49DjOY892EeygZDUUrb5V11HweePaFh9GqXi7k
	 fETaOK+qGWbirLKb99Kd3vIEYi8yOcLgmPar7t2f5DiYeVEPYh046+oAkB26qiHPLKbpW
	 bJDCX61r8X/j4yDh7EgHjHPn5sSahqK7cMYyXdHnarcO1i4+liI81dwECJSDGWugko0Yd
	 sF450AUqzS4hLEhjLajQwaiINCnrAaUPMhYnFpohNC3yfKZiKl7VwqtRCbNxDqh+QsdR5
	 ShEdKWW9pF+FBIL9J2sPUb/vL+fNyWgZd3zUF2Fdzd41JEmYpNqxV5x0OFe72qnIALg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MttnD0Lk;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C173606A31C
	for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 19:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C173606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MttnD0Lk
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5bccecba199so9454914e87.1
        for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 11:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980962; x=1796585762; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
        b=MttnD0LkiCwQf2YZMxO6nMqUaMKHEMCicWHM/hbnobvXlryHGy+Qo7OujIM2VtfQcH
         GatKOLIWFS/iOwNvrFXK4WkoR3cyvZvs7Rwf2vZwTiSLVNgOY/X2XZU9ZK8tEtjX158/
         ysGt0nS5fJ2vqRc0vmCmwiBF1F35f2mtSfB4JZ3uZrroysDNHpOZnmoFPwadnf4VX2j6
         PUjBnvKGbqmxAWuZkv0IKWBxidCqOTiBM2hXUou7Jo8MjBNDDnDdq4l2IdADOpw1FCBt
         DYWDkyky0xmMuKj9zcosHeKO/+vVr3QQHjZ1DB0LGQAKxB14n95jkXzezPF7bPZXl7fe
         wSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980962; x=1796585762;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
        b=aA3MLwIYdqSIf3RIRZi045ESvSSgY8YI6BDelkWR0GCtUUl6JXHuWtnsWEPXqmVkwD
         V1B+5aRzCzvbO4iTJgsuFNvkp5sFvpXN8IYy6hYuRCMurhpTd2yYaV3nd8FlbemfEplP
         P1qJeOgi1HaJmQ3npiyfyofTVRfme3Mioj811IvRIIGUUQ9G+sJwE1oDI2RgNhJNS0nL
         x+jsfcjCsLVo+4TiA0zXnUc2+4OYC/908Uoaa4Hk73L917jrenSxSe6VOExgFCHRBivq
         jb1RdFnJBvQHR5ZNRsgzNH2HrTofpvUc7W4JI0dOgsW+q6K2ch3scTjut7VsIWQFrctU
         4iUg==
X-Forwarded-Encrypted: i=1; AL+hErGo44flXdvCl2FGc+bW2L9JdoalTDfwqVQcXX+RGA7DFsgYp08TjBs15N/sKR0AdpjZsPxV6I1LjI+6kjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M6ipS5CVPzI5whOWCF5hv6F7UOuKt8kmwA/Msx8Th9Q+FhbxD
	14QuZufvaS/qzzHq53wnXsBIWaGdafXJBLSXNGKtbsYvxhBQrFFO5Kvs
X-Gm-Gg: AZFdTZcqGpmq3ONLsB75pbjAOC67v5V4XJcf9z+zlPH5HsTyLoWOjAJaojv2ZU4914i
	6f7voj9Rl1jVcGBZq1I64P9hsOIpBjkK1Od1Zh4NN8RrEaruK9oxdwACLGpq2fyq+H3pSEIw3Gw
	WivfNXdHRo78+sgeZrNY5BECWaGa1hiLcW7San+S1VSLmCuDsy2+vybJ4Q0VICKNBHGutyQiC1F
	hCSPoPColZAF0x/VtreTbtQACNyTj2ZPeuqcMe5AKw+MhZE14caQEIuRdu6ggqi69BwRC3i/GJS
	uvOjigZ+p0HKn9/9pTv4g1qAqT09ygSgnqP6j8IyTb1iWHRjwaGtbLKiyOtLCKaNfz/3lSq2G9S
	PLxEd7O/R0tDaRncYbNSXyPdaJtJQiAeXveY5gHorqX5J8nIIq8L9Vz7YJeSEQwnxWoDqsQa1Uv
	FvOI1lnX2yIgtSShwmd7g2Loxmb4S7ZlYHtiRaanH27PD++mHSqvvUZeoMxmrMFmfwKxywILyqa
	yihtwT3O5SBpjO7XjLrAyzwPugBN3Vj9vAEPto1Eu2OZKnIxnTYvsq830LoZMojLgMZvuYq+c4K
	rVXbEyieRy9Q+JmMqfNsKQGMyCIyIg==
X-Received: by 2002:a05:6512:1384:b0:5c1:7da5:7171 with SMTP id 2adb3069b0e04-5c1bc844a07mr10352910e87.56.1795980961531;
        Sun, 29 Nov 2026 11:36:01 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:36:01 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [PATCH] serial: samsung: Handle clock enable errors in noirq resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034086.2.8243056622030752053.pattern-ext-118.18@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Exynos5433 TM2 and TM2e, the audio UART gets its controller clock
from the audio CMU. If the CMU is runtime-suspended and runtime PM is
still disabled during noirq resume, preparing the clock can fail with
-EACCES. The S3C6400 resume callback ignores the error, attempts to
write the interrupt mask without acquiring the controller clock, and
releases an unacquired clock reference. The clock framework warns
when the enable or prepare count is zero.

Return the clock error before writing the interrupt mask. If enabling
a present baud clock fails, release the controller clock before
returning the error. The PM core reports the error and continues
system resume.

The drafting input was the source
review of the noirq clock failure. Verification included source
inspection of the clock paths, an ARM64 Exynos driver object build
with CONFIG_PM_SLEEP=y, checkpatch, and git diff --check. No runtime
or hardware reproduction was performed.

Fixes: a8a1781b8726 ("serial: samsung: enable clock before accessing interrupt mask resister")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/tty/serial/samsung_tty.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f993e21..72018a1fbd87e 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -2103,14 +2103,24 @@ static int s3c24xx_serial_resume_noirq(struct device *dev)
 		switch (ourport->info->type) {
 		case TYPE_S3C6400: {
 			u32 uintm = 0xf;
+			int ret;
 
 			if (ourport->tx_enabled)
 				uintm &= ~S3C64XX_UINTM_TXD_MSK;
 			if (ourport->rx_enabled)
 				uintm &= ~S3C64XX_UINTM_RXD_MSK;
-			clk_prepare_enable(ourport->clk);
-			if (!IS_ERR(ourport->baudclk))
-				clk_prepare_enable(ourport->baudclk);
+
+			ret = clk_prepare_enable(ourport->clk);
+			if (ret)
+				return ret;
+			if (!IS_ERR(ourport->baudclk)) {
+				ret = clk_prepare_enable(ourport->baudclk);
+				if (ret) {
+					clk_disable_unprepare(ourport->clk);
+					return ret;
+				}
+			}
+
 			wr_regl(port, S3C64XX_UINTM, uintm);
 			if (!IS_ERR(ourport->baudclk))
 				clk_disable_unprepare(ourport->baudclk);
-- 
2.34.1
