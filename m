Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796100858;
	b=xvm6HExa10xdlLl1mHnJUncWZTvDgnXG28idGHt06qBCzs7EM1YdKXiV8CRMG1mSjbpt
	 KDhCCxWUpsJ1EhgZEy2zIeMGsqV+V9UIsLvMFzfeodXbqEmHgnM361xKGimNU1wAHZ1dF
	 xF4laax30r/tcLlnxUdf942Fm6DyrgvzNHKMpz1g67/0rPJzR/Yug2AQemG4V7ooDPCJg
	 j2lwJYxjyh/7vSrGX0IQpuSFQvBrOtAqcHONhTFvK4wKbZS3KtghGq7G4ZJ+vAGaIEIrV
	 pR4mYjD8N2QB0zFlo/IkQ3rAQi18XVAkdrrThuk6XFWtqRQLT0at+p8nFov1gdZFlMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l8+JcNGJBQlcgIXFw5dblb+IRznAUmSMHpQEFpHcOqI=;
	b=GYvyFXrHf5cHctli0uWh2dfhfhjKvOYirHHT5RQqYiRFgRN2F1MqD/8ZejmImQXRrx2B
	 mWwT3T5IoMsxNWL4a4DylzMZvsyGbExQa0YTyaFM/MgdQgn3M7vcJn59LnE6WVDGm/9nT
	 0Ufal0ItKc7/tk550bMwkvzRs4KgUVzTzH6IcOqgWlp76kEso+wo/tB2kH849u03TmsKo
	 IA2F4kPclCAmIjNW5pIlVIzVYIM0DB40X7Zc6g6Nj0HyLvSBkrfdKK1MU5w64naFN8YOP
	 tblT2dqC4R0b8l/CdNvaoFtpzUedK1b1dExWC5H3MnpSuknUU/T6NqoTlICh9E0syvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4kB7RUs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA21606A32A;
	Tue,  1 Dec 2026 04:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4kB7RUs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796100857;
	b=gnbf1kOsI2TRpmh1uV9K0wH7x5aBSwmgfsiEH4k75G7i284UMdsXZOaelqbZiM0VdAC3
	 XiLJsvCaUv331wwFe7wNM4OpNaDZI63K5AyuBViDavUzt8IICYQhcfgrJop17WAZvogQY
	 nfo06ONDbiUmEZFdQH8PchFMmsACy/wNsDt7rmxxMo4835J0apD+UxDyd9Jda1vMomlyv
	 3+Fu12T71p4QKdviHRC2Wq5OaFS3FIdFgkKMpQv8GNaZhXq0iJJKp3YoPqdfqmMNc30QW
	 muwdD9vIQHs9BnyqG5Qf+zcZje/CsCC6PoPJphZp5nkirN2TSg+pL04R0u+3kDbn9PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796100857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l8+JcNGJBQlcgIXFw5dblb+IRznAUmSMHpQEFpHcOqI=;
	b=Oa3BbIURTj1RI6S0VAaBDozaztx9t4cWfh1iVtrZ+OoAMfmtXxghu+kn0xiB6HwzvoQL
	 8eGc+DmHasi/ipyNylF5duhrghqW71P45tyHLlkQJexbin1rUpyVVsw4fWsip5w+9+Zpm
	 vs0kXBKgsLCWdpzA+SZFLm5omYjUiY3ZRaYR+eGQvUYQ5fJOJwzSH5Al/adNrt32Ht3Ya
	 Nz5yvBFV03QikZJ/BEn9hjnUD2z+ijqINBH+xIQir71qkmF6etb3+N4OLi4XGCnlVviqK
	 O1EIdRKL29yamXwttZZ8S6/JatI41DIlZqBrCP3HzdGWQkyFBbXw6F8Zcku1uPp6sMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22EF11F000C1;
	Tue,  1 Dec 2026 04:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100857;
	bh=l8+JcNGJBQlcgIXFw5dblb+IRznAUmSMHpQEFpHcOqI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a4kB7RUsOPuYotAGSgT2tOttxB3HedYWByX/qRQ+Q0YNEpaEmve+9kwM1uDok+DWI
	 Pk3o48U3jvd1/wfRAXw7ACBZvELgHzqOp9MPD9YqQqCoto8Gg3skvcxI+f6v3nCASw
	 iiqfpnsgq3jtSY+1hCGJsIUUztA6vUC0CcHB0YvinroDa7YWhvDlmE1FFdJAo0Cv+b
	 6/48gv8Jfp9EzKqpaREpGI0K63OvpUJwLMJNO/XN0izx/27zLlGI5GugT2kr0LeM13
	 6jSKyZb6DV+IvX4u4k0zhWWJuZkgejMJDRjRVaHEcwjnydzo5ebEtzkhbZ85HhLsWK
	 ple/zXuSElTJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A156A4EBC3;
	Tue,  1 Dec 2026 04:54:16 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Tue, 01 Dec 2026 12:54:09 +0800
Subject: [PATCH v2 2/2] serial: 8250_dw: add Ambarella CV75 quirks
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
Message-Id: <20261201-cv75-uart-v2-2-12a661f9555e@ambarella.com>
References: <20261201-cv75-uart-v2-0-12a661f9555e@ambarella.com>
In-Reply-To: <20261201-cv75-uart-v2-0-12a661f9555e@ambarella.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>, Linus Walleij <linusw@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796100855; l=3394;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=r8t/FG9wW+i95rGWMVag4aWVspLRurIpWPfr+INLVog=;
 b=QC76VrBV+YSTCyTHmMPRGux2VyMbPeitXSqZtI2+c1Vppjk05AeUIzT9ToMT6WjUOw/SjOMuT
 eTyW0D32AzED0Tu2hJIo6t+BUI26IAX9GUOaPY/k/pXf5aHPABrqVM7
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 8bit

From: Long Zhao <longzhao@ambarella.com>

The Ambarella CV75 UART is Ambarella IP, not a Synopsys DesignWare
licensed block. At the register level it is close enough to DW APB UART
that a full custom UART driver is unnecessary: reuse 8250_dw with a
small platform quirk.

Quirks:
- keep IER ETOI (bit 5) set for RX timeout behaviour
- skip set_rate; baud clock is managed outside the UART block

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 drivers/tty/serial/8250/8250_dw.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 5fba913f3301..06f03e893346 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -43,6 +43,9 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Ambarella IER: receive timeout interrupt enable */
+#define AMBARELLA_UART_IER_ETOI		BIT(5)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -60,6 +63,7 @@
 
 struct dw8250_platform_data {
 	u8 usr_reg;
+	u8 ier_mask;
 	u32 cpr_value;
 	unsigned int quirks;
 };
@@ -572,6 +576,25 @@ static void dw8250_prepare_rx_dma(struct uart_8250_port *p)
 	dw8250_writel_ext(up, RZN1_UART_RDMACR, val);
 }
 
+static int dw8250_ier_mask_startup(struct uart_port *p)
+{
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	ret = serial8250_do_startup(p);
+	if (ret)
+		return ret;
+
+	/*
+	 * Ambarella keeps variant IER bits (e.g. ETOI) set for correct RX
+	 * timeout behaviour.
+	 */
+	up->ier |= d->pdata->ier_mask;
+
+	return 0;
+}
+
 static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 {
 	unsigned int quirks = data->pdata->quirks;
@@ -606,6 +629,8 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_in = dw8250_serial_in32;
 		data->uart_16550_compatible = true;
 	}
+	if (data->pdata->ier_mask)
+		p->startup = dw8250_ier_mask_startup;
 }
 
 static void dw8250_reset_control_assert(void *data)
@@ -879,6 +904,12 @@ static const struct dw8250_platform_data dw8250_intc10ee = {
 	.quirks = DW_UART_QUIRK_IER_KICK,
 };
 
+static const struct dw8250_platform_data dw8250_ambarella_cv75_data = {
+	.usr_reg = DW_UART_USR,
+	.ier_mask = AMBARELLA_UART_IER_ETOI,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+};
+
 static const struct dw8250_platform_data dw8250_ultrarisc_dp1000_data = {
 	.usr_reg = DW_UART_USR,
 	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
@@ -890,6 +921,7 @@ static const struct dw8250_platform_data dw8250_ultrarisc_dp1000_data = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.34.1


