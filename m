Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001975;
	b=DGuWmyAtLsB6QaKBcTHKMmBPbFgumcDRLMR50Er+vxix5HQZgcf9yf6KU0AHYSkxqqYx
	 NO7l7zxGDsumSmRgYZZ0LjnlespyzVwDKmJmnNGS0fftJrPm9M4a+0ydNl8xBVnBdFXuD
	 bka1od9CF3kzmgiNRwhJCuZTLapZazU9Y3hnkEJB/om3NUxo0sdYorpW3WzZR8BMRFRRW
	 yRBmzRvEwXPN9B3jlg8NAqIaQYThDKLW1ZKWpHRQ5JF5uFIGvIZxwqMkCz2n1n5ix4hOc
	 QPBtflX025BfYQrAkWGs4SdOqNOYJIIgEtnGNef8VLp7cYoZBUZaULSfJUqX/D7QvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
	b=Vh8WUqSkNmgwkuCu9nh+lbLeaUvLic+7cQFCwOoVnSGHyqYYL9vM7e5K7ItiQVlp4LsF
	 /yp+ZcBP4tBt/iXpihk22y4Gj4h7ypHJAIo8uxgtVWyjyKVa6AhWcLqrbxYQOOdZtGalB
	 +E/409/rKpavaLHOAwAiEmkjRmiWykoUrtvieh6IdmCTPVbTHa92mqjhDowqViin5Hl1G
	 bKBtSl1sytSxP+1TQ5iboUqv1uubt2cvCExkt4spVSK7EEHye3nxJ5F6FNMbvbbAdZvrT
	 b0Ns3qJQCFvC1QwLG93Pa5MKDTxlGrtL4TUMmgCfv59/baUxuC8DSF6SpvOOvN0Dmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YABdevbg;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECA6606A33A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 15:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECA6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YABdevbg
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so6009465e9.0
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 07:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001973; x=1797606773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=YABdevbgMOMUe1u4Nb+39fo6oYPqlGo+AoQ75FxU7BQbNj6I+cUF7Xx+YdCFnET+U6
         E4t4Kd1LdQNgOwxbg6ZHy6Ypab/FKCiMb7D7EGe9jZusBiEvoIJJmdR81bJ1UmkBtAuM
         /W5OUu+j6YywgQE8Qo7yFU+ZjSp8/s/iAkDjnZXB6fOMp1IUhI8yTUrEdkj1Tx/ERaNJ
         N1/pw9HpSGC3R5pB9LJ//uOEHbKoed8IdYUymupyfClNkvh+ouXvxQunVB/TEusJr3SW
         TlKDksge6umWVwVUb8qP/Dz5BZFufdvhSYPrPlkVjYkD6Ho4KmLjW/ny0uve4lZxdTrT
         +RTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001973; x=1797606773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=VypUqhDGyWq04uvCbUOdAG+EAPJEWKASpWxCjlyoZbfRc+qTFPlw+Fs6wWRRH4ZxJo
         xYEjTIyhT3yKMrpmPxDft9YDAr8OTdQySykTd1p+gub+EStmG0XG9+z+vaQHddj22ZqT
         jEh/67o3+tpyEDZvwpx2etoY92VB2U8K8XVTEh4pgPPl6DV9zaW+qpcjmUJ6C8OqC0QA
         QCXJyzvKVxSymcnLhX0GIUlm++dcOPcErHTDE2SwC6H2XbEhgdJ6JaqXwUnidJZK7iyV
         bHpv8s720g1AVpaS06+folHAhKnsDmG3muHY+ax8RKJ08cr9CVhsZ0d193O08gKYXu21
         2i/Q==
X-Forwarded-Encrypted: i=1; AL+hErErl5eu95Cr3PB9jc2THTbrkTSEc9WwgmSR/UdZBSJ42fKvTKzb9Po/uqbl8THSxsFg1OEcSsq3+PnCyz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LltRRlt1HMowgdELNGAGZ9/dmzwQgEZdcAWl2OEUVhc3e2sgI
	Ngm2NOwhHx2UwcvzVxX8xou54SeBJUhV+ZpGp+UHKAGdpkE36mBrNI6f
X-Gm-Gg: AZFdTZdl+CbuMJ7bzVTsJBUgtldlKhy+czbgYFpPtOkkGsCF1JfSpGpVit/k/ai87ys
	qMOv3100JcqRdOiw8RDPJv5QJW+DKvmZ/TeYcDqZIZRsmChT3lJVjssrMMiupwW+yD/hvS1QlQE
	Eytxb9IMdHo8QmLgoOAn4DKHLIX4A5jxXvnSVaB/IxuEFmr9pmKFRCFCZAx/o2WyL0GO2FtD6iH
	oXnC4GgVt2SupcQkvrpIF7+0i6fha06PwSBKZ4TlJrQAyV/4X7rVFOaRUdRIUB91Xnbcf4rtvX8
	QNbvVarxmiyE1y3zGQIdY0QxAngc6i/QhohHl/x5/bgsn1EHzt8aLHFBH1nSGYktgBAabf8pTcj
	OIK1/Y8EKIQWB0/imIRCdt8F1pZxUaxlIHJGyQvZdxPSUYPWTgV7Vw7RrFqpmGq4PlD+yPknqWg
	RQ+biK3O54hSlc/xPZpjL1hCCrV18Vz2xoUnZqR3lil1ErlIzWTZGdDH/H/SklHERwxNuSo8ElH
	0XQT5ErRr1bX576CZ9HcLm4pzlIXVKX9owhFG38Z1rF/C85LsgVEb36R327lNd9i/BsmYGqhLsS
	j7Cm6gSgX8fAS5OA3PRqBvhVHRqtgM6qCGAR7vcSUDcHF38/Bv4=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc27a20152mr66544875e9.19.1797001973370;
        Fri, 11 Dec 2026 07:12:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Date: Fri, 11 Dec 2026 16:12:47 +0100
Message-ID: <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The MStar MSC313 and the later MStar and SigmaStar SoCs use a version
of the DesignWare APB UART with these differences:

- The USR register is at index 7, not 0x1f.
- The CPR, UCV and DLF registers do not exist, but the CPR offset does
  not read 0. Skip the port setup that probes them, and set the port
  type and the 32 byte FIFO directly.
- Gating the baud clock while the port is in use hangs the bus. Do not
  change the clock rate in set_termios(), like for the StarFive JH7100,
  because it gates the clock to do that.

Add a platform data entry for the "mstar,msc313-uart" compatible.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Rebase on the platform data rework, as asked [Andy Shevchenko]: a
      dw8250_platform_data entry with usr_reg and a quirk bit, instead of
      of_device_is_compatible() in dw8250_quirks().
    - Set the port type and the 32 byte FIFO directly.
    - Do not change the baud clock rate in set_termios().
    - Rewrite the commit message.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e459593..5f90a3b4edf6e 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -34,6 +34,8 @@
 
 #define OCTEON_UART_USR	0x27 /* UART Status Register */
 
+#define MSC313_UART_USR	0x07 /* UART Status Register */
+
 #define RZN1_UART_TDMACR 0x10c /* DMA Control Register Transmit Mode */
 #define RZN1_UART_RDMACR 0x110 /* DMA Control Register Receive Mode */
 
@@ -53,6 +55,7 @@
 #define DW_UART_QUIRK_CPR_VALUE		BIT(5)
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
+#define DW_UART_QUIRK_MSTAR_MSC313	BIT(8)
 
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
@@ -601,6 +604,13 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 
 	if (quirks & DW_UART_QUIRK_ARMADA_38X)
 		p->serial_out = dw8250_serial_out38x;
+	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
+		/* No CPR, UCV and DLF registers to probe */
+		p->type = PORT_16550A;
+		p->flags |= UPF_FIXED_TYPE;
+		p->fifosize = 32;
+		data->skip_autocfg = true;
+	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
 	if (quirks & DW_UART_QUIRK_IS_DMA_FC) {
@@ -864,6 +874,12 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
 };
 
+/* Gating the baud clock while the port is in use hangs the bus */
+static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
+	.usr_reg = MSC313_UART_USR,
+	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+};
+
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {
 	.usr_reg = DW_UART_USR,
 	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
@@ -906,6 +922,7 @@ static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
+	{ .compatible = "mstar,msc313-uart", .data = &dw8250_mstar_msc313_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },
 	{ .compatible = "sophgo,sg2044-uart", .data = &dw8250_skip_set_rate_data },
 	{ .compatible = "starfive,jh7100-uart", .data = &dw8250_skip_set_rate_data },
-- 
2.53.0

