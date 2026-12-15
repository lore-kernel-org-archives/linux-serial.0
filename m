Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316947;
	b=1qAcxJvliGT52dhsdBV6Z2K0E0Ecnr84y3b1iqvp2VmjtrrKEcgozHWpoYsSFxBgs67S
	 GBmczw/YVPxr0uqfsEYfK5RGN78LQ/HaZA6ZCUTFQwAFytlcUw0hTuubk81tZ8d8OCBBe
	 STVS9+xhlKf7+jkwYe8b9DRh6jQm6q5QYJ/YYe/+Tx1vsIBEQzpLJCSZvePqESTy3C5oo
	 nvEMl/IT99N6ISAKROT4qiMPyyAZVxJnjP0gyY/4+jTKyRSk/fbWbe7VtYUFAKC9u2Wsr
	 2vSCrvX90K9+vE+3zFNbM0Myex3ttKitmQbzNy5LbynIzQk7XFRnXV3fYIe7ndcELbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316947;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pnenRR3G3O10q/gb2USFg0DqZTithGLSVO4XCFFBsRk=;
	b=jVUhvu+6hjqlWzIrJPA4OxwLvwh4pcEEBXl6Mt5eohswVQTTEwt0kF5Abe0+foZp7yjJ
	 Sc4DtNhNf5tXLA9VS1Gs9ubiK5tsTPDFerw5krgU6eJVuB0M26RbupCg2bFVCe4xT25xR
	 GggFjyNPWqFHlrOgG7ShRHpmkoDmmN/vLyYpNYB4EBSKxhV2JefhUKee2jYTepvkcgAfX
	 bqt0F/Tz091JDjNlVVIvru4j6KbGvPYAKwRx5Q1zKR4aAdRisM9Cbv6rcjQOsZguoU9rd
	 xiX5TmJgg8VYFxyp9T47edfGtrk811hh+UEWIzrnR32WSJ/e6L3L8ylNW1ffaEjLRww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhsR4+qj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67EF606A32E;
	Tue, 15 Dec 2026 06:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhsR4+qj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797316947;
	b=Y1KhkS2TvV//lJE1vfx39KgV91E248pGbwI3RL7abL74YFBJWYJSPM6AaHhVJZv2r8G9
	 WJLAQ8nG0lK90QP362t4+mcU1Q/7ia3EdfLbjURsIlpwDOSAYD+jeas7aJjjmXkJpDkF5
	 sCq1aZoYEwhILgf7S5r9h2b03X1+3cR4wMm/a6O7ZXsQ7OPNzV/hi6+tZJOqRtE9uNkyf
	 ncZ7P2VHdVlHMmsK3p18NiWHMgKNk5L1jM1S+Evte0jmZ/4lu5TqXSI8/CzjfegVXSe1k
	 O35EDQotl3Olu6TJdIGX5jT6ZGw6CqN3mHIgkCp4gEEDYyPm6g+2BL9T/neftAU0Y1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797316947;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pnenRR3G3O10q/gb2USFg0DqZTithGLSVO4XCFFBsRk=;
	b=1mggJStcsaVrorM423lA2aVmWH1VPD+sYfSMegI2XKnfrLvG8/mDcUr7w8DU9xCvBirv
	 dN0ItmFJDy53EkVjW0ynjoV3+tsrxrq1Ae6nAWlbhjNPYjxDOg0s+t82U/kLIjhbdMZl2
	 mfSzsV9AoeUP+5QeTXJh9yEnXAk3r5eqW0jF5aONKPro/Sm+HvSwcc35tqet/ndIYpSfQ
	 08Cr4nlm2MFvcDLnOE35nKWYGygO95D0qXa+SlT0zgUDHIcyDJFNCIMR4jssWlUgjja5x
	 zHWTfOZeTEnqmm+c8/5c4oawjwMsqawUuQulQZoxCxNDawkIt8gbaRg/iTyOrGaEgig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD3751F01564;
	Tue, 15 Dec 2026 06:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316947;
	bh=pnenRR3G3O10q/gb2USFg0DqZTithGLSVO4XCFFBsRk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nhsR4+qjidStJ7tCDaesCjHcUowFXSfJCI+juDlUc44O0aV9bmBxUeW9RVmUqu6f7
	 hUbKG3wgZLzv0adP12oyl5zr3dElAgHwFeAvxY5XWm/mDBBrshfOU86eJBC/kSlpfH
	 eBy+kI81OYtf6lDqgJz9RgfV977JWVQfkuoKQe2CVqzLJA9+L/sXTaU7S63lrXf57g
	 lUllg+Sk65WORsGgdlfCD8gxOWNX5p4gTsPpaHFJCI0HrbfnmJt9utSqFCrcb/rF7I
	 NlSaMNlf9E1kD0zcyzh2Ai1sGa/q56rvv7QSKiQhq6/aW4FbSPJlYt1Ft6XkawNxay
	 3Wr3YOKHcntRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1767B53FEC;
	Tue, 15 Dec 2026 06:42:26 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Mon, 14 Dec 2026 22:42:21 -0800
Subject: [PATCH v2] tty: serial: samsung: Use clk_is_match() in
 set_termios()
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-samsung_tty_enable-v2-1-60286f850444@tesla.com>
X-B4-Tracking: v=1; b=H4sIAEzhIGsC/32NQQ6CMBBFr0JmbU1bDY2uvIchZCgD1EBrOoVIC
 HcXcO/yJe+/vwBTdMRwzxaINDl2wW+gTxnYDn1LwtUbg5Y6V1pdBePAo2/LlOaSPFY9CXuzEk0
 tc2MkbMN3pMZ9juiz+DGP1Yts2ku70TlOIc7H66R27+/BpIQSzSVXjUFtsDaPRNzj2YYBinVdv
 3OuuZjGAAAA
X-Change-ID: 20261214-samsung_tty_enable-c9c0a7d06770
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Charlie Jenkins <charjenkins@tesla.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797316945; l=1984;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=7+ru4MaMr3+tOoSuepcuBnsKD0vhglfBNjEeDO1K5BM=;
 b=25df87LXSMpH0I8LDY1II3SZ2q27nnQMLYLXJUplFGVz4ZEUb5uqz3e7lCM2Qq1n6QgHewuGi
 NwDSC5zMjijDkp0cvpLWTqOSEHObSxDvF4m14ToLfA240OPvklUTzn0
X-Developer-Key: i=charjenkins@tesla.com; a=ed25519;
 pk=UcHY2MxMlGrG4OWEpbHAPZ2iB7xhVAktL8U7+7y1MhU=
X-Endpoint-Received: by B4 Relay for charjenkins@tesla.com/20261111 with
 auth_id=1484
X-Original-From: Charlie Jenkins <charjenkins@tesla.com>
Reply-To: charjenkins@tesla.com
Content-Transfer-Encoding: 7bit

From: Charlie Jenkins <charjenkins@tesla.com>

Each call of set_termios() on this samsung serial driver ends up calling
clk_get() to populate the value of clk. clk_get() always returns a new
struct clk. ourport->baudclk will never match clk since the clk reference
is newly allocated. As a result, every set_termios() call needlessly
prepares and enables the clock handle again, and then disables and
unprepares the old handle.

Use clk_is_match() to compare the underlying clocks so this is skipped when
the clock source has not changed.

Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
---
Changes in v2:
- Fixed up clock setup when the clock doesn't change [sashiko]
- Link to v1: https://patch.msgid.link/20261214-samsung_tty_enable-v1-1-f361f7a27ad7@tesla.com
---
 drivers/tty/serial/samsung_tty.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 782d0175cfe5e..76da9bd065ff7 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1494,7 +1494,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 
 	/* check to see if we need  to change clock source */
 
-	if (ourport->baudclk != clk) {
+	if (!clk_is_match(ourport->baudclk, clk)) {
 		clk_prepare_enable(clk);
 
 		s3c24xx_serial_setsource(port, clk_sel);
@@ -1506,11 +1506,14 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 		}
 
 		ourport->baudclk = clk;
-		ourport->baudclk_rate = clk ? clk_get_rate(clk) : 0;
 	} else {
+		s3c24xx_serial_setsource(port, clk_sel);
 		clk_put(clk);
 	}
 
+	ourport->baudclk_rate = ourport->baudclk ?
+				clk_get_rate(ourport->baudclk) : 0;
+
 	if (ourport->info->has_divslot) {
 		unsigned int div = ourport->baudclk_rate / baud;
 

---
base-commit: c1bfad76b83cd66f588688f3bed274c497bd9677
change-id: 20261214-samsung_tty_enable-c9c0a7d06770

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>


