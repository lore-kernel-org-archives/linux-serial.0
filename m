Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553997;
	b=qMQU7EcYaN8+PjTdShOq7OTaXPdsPsR1UKOzvNadYGJeKpyjJ5FP2Zaa1IzPoqUSDYHS
	 KwVzMVIoVBeu746/o0sSu9eOn0mjRrzVRrF41luKEcdZO3QraPX0coe4KvRzsc5lOwMkw
	 tWfm4X12+mE8lxBEWuaFZBFWYS+18SWkT17TeaCaIriLZZ/imxzhTnaGyL4fngkGbTBL5
	 iOcikiMrK3bJyavi4dRtpzJSASG0tSdp9iMqD0/293Ux03RUrnQth3iXHHaHOrb+3YGVZ
	 XclirdFTGbfpqjX2s7Hg0FlLQrefo9t+p9q55/Hutltoko9k2xrll+wEvRqajhOraYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
	b=PHY7g45dyfiFVWLpmgzf7Z8msp4mK0jSgx3hRmdYHdNInpUCcYOXNc4OxLaC5Gc5agwJ
	 KLiRJZfDDj2Wyk5XX3yWqQmzTyW/FfDRLROhVd3qbTdK+ypLlXdvN34MLlAG5KoZzWvnz
	 aQN4UUlIpzBizYU63G22bsDtG89RETvnfEXmYuJNXsgmIaV8lv9n/1tfXcJ9v3VCDo7qm
	 QtZVXd8SiMybqou/P35ZTUody0kZKR18xsG8U+2stPr1N0czLwWVTeIZhNdaD9TyBLgNj
	 2atVgjSow0t2LHD6d/3eqyEFfPAN2Qsc0dhlQduag0XyXmg55Ww7PIuWuW0Xgs8KpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJZ4bAw2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862B0606A684
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 14:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862B0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJZ4bAw2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so45813255e9.2
        for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 06:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553996; x=1799158796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
        b=cJZ4bAw27SGl2d1L4mtaL7Liew2jr6stjcN9HBB5+5nx/Ayg/BZX9+PlRRx4dIznvp
         M1XbQqoQa/e5RDoWGEfQo7ByGUCeNnoziU/lf6pcEZ8YNO/f7p424aNde52b6+d4f5ik
         hu8GQfUZCQA5iPfwdOM6eMEtZNBaka58ntSvZy4w2DdFfRrjVQb3ySfJ9oVb/QT+Lu2q
         Jaj6yqhJcn4wjMck6494APvdsdyUk8vuf9MMffwtR5mz7rFrJeywpRr5XgIT0mr2AHWo
         1N5DA3jvu65yL/5yV3eG12KlsGW2qWeAlheXdssGOxmhxuo19dXrM7JXwS5JQ8WR4I3E
         wVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553996; x=1799158796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
        b=Y5WdOVQzFk2LIoLRwctwhti2c8T00sDzwrPnqo4k2yQO2bK2c7QXgZ3mEsZvda2s/G
         eRQgZLZgE4yHkBf0AcIBpqqxsnMRoGKkBnrQYBXDzsc26GF+k9zk8LIcAyAxgaADh3tn
         a/ta2cu8NWNVoNh9VhkvT56PgcxhH6ak0ZOe1/LGNnprp2UCYYwB4RRTbaKgNN8Wub4Z
         IeEYXsydB/3IEqHLxvqZ4V1kzhszj97IVBkW2iKQrj+mmwnduXOcZMw0ycfzv2k+ttxi
         gWVxXQM88TdRoy52ih6pwGx15P/wtpGVpJpbiyGOfgdAIx+NVp7tqlK+MLnPDCzYNXaz
         XjWw==
X-Gm-Message-State: AB4q+uFN1YUhAEUo3k+6qGPpSRX9CPc+RugDHlgp8SYIGL9rjLR/XkUe
	19PoeoUbqicDY541rKSIhU901egUlsOrpMGQTCJUm5FKJI5JV16o83gs
X-Gm-Gg: AZFdTZeG6Er7OIi5+2fMR2HDF1vSYG46j4uMPrpmnC7lSRVI0TvbajQzcen+JcPaT9L
	uqAlhNFQckjwRvM63mncni4BLL1yhSQK0NUwdHSz7wtlugKj71QVy6qbbWB7jr6nzX4aLB7cYRT
	HDYjVBZFhH1nMcNZN0B1jVyr7mgcaWZpoYGmaOEbxGY6FJybemxCVp05ck+fRBqj0GUVz1/mfpu
	E5V8oSL6ohkGgY4oBVeVGkSBw3ex0V4Y0Gv3hK9qvJsFtD/Fs4WTMxsR3lXdTkrCxUy6ncuekyl
	3ynp0e3z++gMFIYiXnM8Nfbj2X8ckvxr9qb7cRC16/xcqLfUlvMCJ7u93AQWD/hyJQ1SgCm74YM
	qBunIf/ySDHRMwQ34Jk463L99UA9cZfLCNaXDq3cSxck5+HmVTpNBcATnohR0Z3ZVTvlO+A7R+u
	51XNEOLDqDTenlKI16X+4/xpeaN6+/u3hBXk234LLs2hBVGfKcHPdQ2MJx7D6YBRcBHDfixrxv3
	dIiEWYgsmKC0IQNJOMJU4zYDW/+jU3SCbYTskL36tPXqIJdJAK75ATUfHCglH/r/7CHqCOmmwEj
	PITxCoacttrrLYWVyD8MthO+mNSzUIp9ClOalQSPBOF341lEImNQllsq79/1c5sHEvwL1jQvBvY
	Eah0nCKAuL3NYdcQa2knF0c0EEONll+gkIDPYL0EFsfx1YpVpFm07v0YREV1XFrvssvqJ2WPAby
	qxuFPC/HTgx4qnL5/19y0UrRA/o7y//c6RM+D4lrgGMH4FpdJyyb9Lzwo66BU=
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr340223035e9.1.1798553995957;
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm953391565e9.2.2026.12.29.06.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org,
	Michael Uray <code@uray.io>
Subject: [PATCH v5 1/2] serial: 8250: add serial8250_type_capabilities()
Date: Tue, 29 Dec 2026 15:19:45 +0100
Message-Id: <20261229141946.941129-2-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229141946.941129-1-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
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

serial8250_set_defaults() applies the capabilities of the port type
only when the driver set none. A driver that wants to add a capability
to the defaults before registering the port cannot do it today: setting
any bit drops the defaults, such as UART_CAP_FIFO on a 16550A.

Add a helper that returns the default capabilities of a port type, so
such a driver can start from them. It is used by the next patch to set
UART_CAP_NOTEMT in 8250_of before the port is published.

Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_port.c | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..283e55b91f2a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -187,6 +187,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       struct nbcon_write_context *wctxt,
 				       unsigned int count);
 void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
+unsigned int serial8250_type_capabilities(unsigned int type);
 
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..685ba9331422 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3272,6 +3272,23 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_set_defaults);
 
+/**
+ * serial8250_type_capabilities - default capabilities of a port type
+ * @type: port type (PORT_*)
+ *
+ * For drivers that add capabilities to a fixed type port before it is
+ * registered: serial8250_set_defaults() keeps the capabilities set by the
+ * driver and only applies these defaults when none are set.
+ */
+unsigned int serial8250_type_capabilities(unsigned int type)
+{
+	if (type >= ARRAY_SIZE(uart_config))
+		return 0;
+
+	return uart_config[type].flags;
+}
+EXPORT_SYMBOL_GPL(serial8250_type_capabilities);
+
 void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       struct nbcon_write_context *wctxt,
 				       unsigned int count)
-- 
2.34.1

