Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797307716;
	b=CIq1F0E3zD93a7R6AkKfi5NoYD3ddPMS3zkdKwsMi/y04p22arJ+zZMGlOl4EStoVMgj
	 1kWsax/ywm6p6M6nopB4bttXcd1j7AQ5XN3MjSrIy9B0QHsBqOWT8O26TBkrtkmVlI3cp
	 IVcGGWPdAFtUmJO53GCCnWqwDavZVftnKFH+PuvvLM6YriyDZL+DpW2md/PJL1Do5kZcr
	 mV7dCC/Cqw1hJ9crX1bDDvkJKjkeulbaPhooh9sqJ/yzN0B3hVluts6ZOHgKGFFZr4Kb7
	 zNI7A6Rl8D8R9xcVjThpPVfsjLZsRSUgGSdXMowyTRRHyScmIgaDdhmhXMmikelq22w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307716;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S6WLUKNuJkBz35B7QL9OHN+t5HX4eXWjZ7BLa5QMG9g=;
	b=MMASWcBrH9mrQf6cxlaT7lDRNVrKJbUxXUnSEuW4IV4ZhXDntmEOTppnxvgwE1L+yBfP
	 cR6eHx5zQEtPH7gR5Y+wsLVmlM8T9VGc7iLwQ4O+5nylJTDCLqcGilaCbWQ53UOSC3w+W
	 8HL8Au6jbkuUbk9lmhAcS/QBJkzo+mS+oXZybQ9U0mw9zdMD45L+2tht3cJlHpTekX4e6
	 CQOkwhysOws/5ZH0SFGd71uy8TFklxPlllTDtfPnCQAw/QMKUPnBjnjnyUOLC/eDmM3TK
	 frj3X7B12Cy+oc/vH9CEV3FBBzgCR3ROgN3CiYtFS4yyAyMHl5dmeo+sJSyWcH/NUBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkLmz9KN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D9C606A31D;
	Tue, 15 Dec 2026 04:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkLmz9KN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797307715;
	b=MQuRIpu2uYpCGEvNo2mWCOzr4mss8Pz2n6e7+BKEYaa+COHfoOto9s0KkWozS+5yyNqF
	 P7FfHTLgVQIQH1dHmvEWEVvDVwtzePTEwfTyovUNHRsw6Ar+JGc/nJ2sw8LKu66OzIkYi
	 XHYKc2byoLnQGGoelaJ+uSzG9R50f8m9OvlK3jcXSQjNUyJSTbiVbJzo68LyAO5C6ze5F
	 6mwcLPyBBhSb+Ctq+zGMCtdW9z4FCS+S/Di9r7u3TCBRWKHij9uCNjAzZmF1f8lMdw+nw
	 Y6FEjBaT627bTNoJ8G58SohXF4tr7ATas9EahWIFBERFwA9wSnIdeyTxFBFtgt0D38A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797307715;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S6WLUKNuJkBz35B7QL9OHN+t5HX4eXWjZ7BLa5QMG9g=;
	b=yQamv5K9eCU4LChRGlKKInYlJrW/+pkBDL6QrxEn7mezFBJBcspCGzoxImFYl2u8NwyF
	 xFVcxX/dlDrOh0tkiEPFUV/yfqtXSvQYYQCmXyqAPNqTSNmDI5kjat41Yc0OjRcw+X4lR
	 IAE8D5FUOfjpDPju40WqV+VpOJS+vfGH0DM1C+6MDLW5ym38gtRX5XhamvguoMie4UtEO
	 gMgejpfJ2DUTwX1EVaSaGIO49vSaVleRWq5beISfUpdP8iM6hWdzKmQrzX7diSnaFMNOH
	 /BiQlx9FA1t7EyRPvo2bWmqGiPcwzzvuQWT34OVO3QS1urcgDc/SXsyo686GWXrjjdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E400B1F00936;
	Tue, 15 Dec 2026 04:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307715;
	bh=S6WLUKNuJkBz35B7QL9OHN+t5HX4eXWjZ7BLa5QMG9g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OkLmz9KNHvOwlJFC4pLClNlErJPUN503rPIZjs5oD/BHpYsBASwMhwNWXmuT+oj/A
	 MCKDKPJb/4zNeD3gYVDNIBTTeWjXMt4dCn5LVdMyYjnXmy6xphBrgymas4tCxXYcZu
	 /0vx6QJbh4zOrEeZNd5u09e71pF30ny7O+HnRmHUb+DFrJsPgmwl9FXFSRaG+I5vch
	 iCrsufh/biS1BgK7DujWa3vlbVqM+6E5/SMG0mPziTIWS5AT7+wrC/ACZOR8Nltc/5
	 5XMhAsKRLzsqqm/CwLBftzrFJum0QlN7EQ2zWrB4VqO/6pSzHRVg5pnmOU0ADLdnuy
	 /MqpbLVYiuY5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4624953F6E;
	Tue, 15 Dec 2026 04:08:34 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Mon, 14 Dec 2026 20:08:33 -0800
Subject: [PATCH] tty: serial: samsung: Use clk_is_match() in set_termios()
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
Message-Id: <20261214-samsung_tty_enable-v1-1-f361f7a27ad7@tesla.com>
X-B4-Tracking: v=1; b=H4sIAEC9IGsC/yXMQQqDMBBA0avIrBtIQjHoVUQkxlFH2lgysSji3
 Y26fIv/d2AMhAxltkPAPzHNPkG9MnCj9QMK6pJBS50rrd6C7ZcXPzQxbg16235QuMJJazqZGyM
 hhb+APa33tKof89JO6OJ1guM4AQPgBGZ2AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797307714; l=1369;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=nS0MKt1nk4K37sUdWp30YtUCf2yR4dANDbwKyD3kZgQ=;
 b=tzy9dqwH8N2dt55NzJzM8EIu+r/PLjlPitF++jGjB3xEaKF5n6gguLbxabRg4at5IyNk9idqh
 lQSkwvYLLNaCO8KB+FVFcrNr/M9qoabTYrCa8nMQQ6Au3VOKtrRe8eZ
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
prepares and enables the clock again, reprograms the clock source, and then
disables and unprepares the old handle.

Use clk_is_match() to compare the underlying clocks so this is skipped when
the clock source has not changed.

Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
---
 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 782d0175cfe5e..8ab30074b0e66 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1494,7 +1494,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 
 	/* check to see if we need  to change clock source */
 
-	if (ourport->baudclk != clk) {
+	if (!clk_is_match(ourport->baudclk, clk)) {
 		clk_prepare_enable(clk);
 
 		s3c24xx_serial_setsource(port, clk_sel);

---
base-commit: c1bfad76b83cd66f588688f3bed274c497bd9677
change-id: 20261214-samsung_tty_enable-c9c0a7d06770

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>


