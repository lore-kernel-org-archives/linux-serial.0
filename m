Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894635;
	b=hT0yPhTz4yIbst8lhn9JOkb755dVm/BcH/Gu/n6NSkFUKEo1LjWd2OA927Wix4O151e7
	 +K8X/bXSZ2tofQU/+RGs0riDngUteAS/HHnd7dAwiVpCn+29TGVDb4vq3I7hgboPfII32
	 vaXaxtDLRfzq6kf/0o2QDWvHHd3d3gtHY3dd55gVPEXSg+vJ3laNcp9CRRs7fUrGSDRDO
	 W6C7G/Qn52KxYRR3wzjT36MXgAyhE5Ig83HQaOsxWAFnLYE9VKbbZr2C1GRMSE06H2zHF
	 wzw6RsJBs4AlHS/dq7Tg/UP8yTyS9xJY2GG25szcX6hsh4OkDxjl99p9gW8ee0NV2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=R6gtTgz+arO1yc++/VVX1B72sbrmd+Eb4fZKrIy/FBo/BHIEidZyDFosARpvUzwssTOl
	 i8pze6xiwe1vTljVIGcGVQFOCU2NQBBu4LYlAD2zN+EUPGWwaLFAWhPuejQCcOrGHmgmM
	 ETiiImuQSVXW22XtmAA938cewGO/k27RqqRsv0ExY3Tw5JKwkeZ8ZDPFQKKRLSeyUv9XL
	 c0D5tnVVjbR4YUc+V8i3jwHUW1zoClPWmYB5r4Jco48i6yKPeCMydV87YFlYK0Ri2I/tu
	 6s7IM7F3FMgQ3h4Zg6XnohvhFQYK1jLYpD18odSl5ztXMxGj7QIqa1Zu680N3stJbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX2imDYg;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413BA606A689
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413BA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX2imDYg
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b3a39d0dso1036661a34.3
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894634; x=1797499434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=hX2imDYg5Cl11I8w17Z6xTE0fOTA3D4ETKTA4Pxnn0CNYhmSBsL4bI+Qa1RrNIu42K
         1MfjLg5N7v02eZTgaEbirOxuWsSMeHAIZXkC8WGwIpQWcj7phAV7lJeRYdgXEP/PDd/z
         qaV+KK/6pTtcCyFyVbHp55CGf3r+G2aC3fys6yeePYGE3dO8GgE1FNPlGXU9pfVhsx7g
         qopibqEYfbS+bHqVHwaXUUP47R4uyHVAKq2w6IJU1WKaWZoem8qviy1o5zpwetQjVRGR
         hhKdEM97TgKmFkS9NtLUM/9W3N83WQWwNBfoYS12p8eRPigSPgMnKtn/oUULaGBfd6kW
         XHWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894634; x=1797499434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=ScfL/o0FsX12fzvZUAGjFS/JzJpCCmRF1k+abjFKV6Gzlks1GxD9r6kbiZNCa2KjQ6
         HIID7+vpsNjd6Rt+TVLdbQbGTpj0wwoWNeBFsn8gy6ui5Hl8xfaF48NuxmjDRwvt3Us3
         O4RwFh7kHfRDs96wXGCb+zT7RfJ/Kbi9IpJo66BgSXumTbXB6NCahW2YPGrNvt/SAq3r
         KPzPpYV1kVBwUaFPRphWy9dgzeAooH26CXJFVPuTyH/kRg2QaUXFO09E430m6xmPYj6i
         Cumnbh0+o1V41UzrG//EpabNieOcxbSndPLWY+53/74q5KTh3MEdCKHc773ovlmRYjdH
         spFA==
X-Forwarded-Encrypted: i=1; AL+hErHxu/YeGwBOeLVhlAJzrW2HrK3nnQDymBE53HHq358FBaQ7AnAUC/iGFOzrgl2Ha4rB40Me06lwP/eTU98=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MvU3pft5yU77XFNscVE3f7pGXegaWj5RPFk4Qn5rUKlnsDXD3
	izXJToLL0yujW9G4oAUnINXyPE68mcVOBupvrt//dy8B9GascFZTPxnW6OLPEu5P
X-Gm-Gg: AZFdTZchNiHdkRrUgHa2K5bvnX68o5kZz4Lm+8W29SWm3HdthIYJc1cYM/bDie6Zl/n
	D99A4dh7vPzGjgiEyU8ivPPqzIPGL7Q+vvN06WX/bjm4UzIeAvPuiKOAFXHrDYZybJYAbBu4uNq
	5XeGrQ+nM/5mCOjxz8hvBU8VYipVFq6KtGsRVxuns/2ZaJv8AZWfmGFtpQpNVXnJHXBAzSwTnM/
	tMPpsq7mVSWxX8YuLG5OBWlcWpatdX6rg6lof4Ml712PsXtygc6se5YAvOpC9VKWriJtsElAu1g
	5nSpKTgdnU28c3iSs7sYUOl0GbihVhiBIZFxZjZ91NsggyqaP9SaSkblEQCipgHWyqBgP0JrCYk
	EcPgLIednzV9y2RwDM7VKUb9RWeMq7p1SLm1ZS/5e4OIjnU/KqDX9/5snGjuexg0wbE/eNeM/e+
	4v8dYL2YC9xndfrHpofC76SvM78Og+hXUFQM7XfIlUjC7MpYkbv0ZxOGQSC8Cna7kEdEoNQ8Nbb
	JcIZWZUweOmuE5ej+itSMDHmCYneVpwSAEFSOAD1R22Iyez9infYVpbYzeTUu9/qVoWDrQHArkT
	YRvXFHaU/iq+YXib/TnTd9RZf7bdTgRpy72eZef7opAtsjzbVltW2fwHKz1xUrs0xtYO8B5NgSW
	gI98HcbFeM79qLxDLtgkQU1+x/9HpVucnG5h/xGUWLCORkAxid1P7CrrXh4cxfKRociRg3XUITW
	6rIkWYxQl7QmHiNaXxS0HXpDjRJ1Qexa4+wHF+EgxxZx0c0UKmC8FrE3/JRsa7u1XqgPB4rPd+c
	mA=
X-Received: by 2002:a05:6830:6815:b0:864:5046:a40c with SMTP id 46e09a7af769-8645046a4c0mr1336632a34.30.1796894634363;
        Thu, 10 Dec 2026 01:23:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:03 -0700
Subject: [PATCH v11 04/11] serial: 8250: share the RX trigger conversion
 helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-4-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

