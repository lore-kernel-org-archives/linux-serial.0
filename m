Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501696;
	b=5rqNbsRMPNu+MJd3INT5YYxajbZlyeIkq/GpHVQaA9rZaC11DzRvvX33Jqoh8ysxZwNV
	 YsN85Yk1XUEqjPzRjjem/8Nf0sM+LMuiTJYhcHey8QaG7XV2EjL4iE/Z/iIFFrABarC/Q
	 eE6b9UY+n2Eb1/FqTWodHCMzIFDjFyfMZDDCSXUCAJM6r1lHA6AQCEWeJi9nJrEUpnGle
	 WqzG/2eEyriQ6DrInymTRMlb8r6zH56RGbWajhnScjPZeIf5foxiffb+dDBIoJkJSV9dw
	 rVkKTm9vdHbCAwpTX4RfjUnSoJnnuoyi0L2S/rmG25bUqo4LK4AdaWpj9gzK/BZ7NmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
	b=LIHpS/6KbgmWaaN65Vc+ydDsPmi0Eg0IflB6pR16emY5hsEMJd9asmw1WmDXxo8LahJz
	 7z2QgVuytbIzqApkmt5lmL7Lq8lYvy9Mjv9OY62CZuvesOf9l/FLbe+EPOZXuilE9B2CT
	 Py21pE11aL7W7Xw+kWudy8OovWRDSeJsNEuPX7fWWJw7azuMnztBImdjxUwbWdykKE25Z
	 uOzS/XmEj3clu8rC7gGi2yxlnZk2xJpUnjkF7Ydr6q7eQJipuHOiP3DpQvhbtC8eyqRjR
	 OCSRGeycEHQ3Ka9HXJVwCyekDKXKO17qk8GYSw1s1yF0SGdpRC/TUE03YCjKT0ZVpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upizhslg;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4D6606A32D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upizhslg
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so5545185e9.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 02:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501694; x=1798106494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=upizhslg04UnIthSvNCXQRp/w72mugcGUQOh7eLhZAkbEPtUAY6F2W3G5L3fnt4gBF
         xdGhT4V5tDw+iyrzkY1dN2ap1s+wmWrQ4L0GKF9knkwxswsHrE74sL4/z7fdSaCoPx/h
         YjuGJyrG3ry6dx5AnJXcW4/KpDsFmBjNXOzPuGKrV5U0DJyHBDGIV1q5OP9K2B0Yf3xG
         g8s4Oos+o7aoTUQWI6b3yO8GAkjlorAoU/BnQOOwi70acT7+DnbtaRGQBnt39DTwcvGR
         FEAgJjZZywj0McWyzeyByOs+gdpRmZDGNZ4YdJuXLR/Aji07N6VuO913mEZkM5U3TYAd
         iIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501694; x=1798106494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=eH7ABzUKN8woMNLai9X3y0IHo2HlUH53xFIB/ZX/tLbUu+/gc3ndDl8Q9KKzXEzjtd
         gg422gayKxMNe1voFutR3fb/OIc9QIKRKysJsVKWnotOnib9aV6laV0QJnq7iPZF85IX
         ilmTy9W6ffKnhmK0Dn/Pv4aP1zs1yItBAKqlJ5BkUDfbooUVoNQeQ1biBuobWHx1eRqJ
         gRqAKL8cLcxs8D/cEFbTmHd0e5nNPOmxQ460CkYFMx218n4+jSOOgv38yTaxvhGwDgwW
         Z066sfxCmZsFndaHGH98sIuVNtTNSmdDlEI7E9cgk33uHakZ2mWcwnObf68c+hEskCxt
         KahA==
X-Forwarded-Encrypted: i=1; AL+hErFZmPH1Gy58Qo4GobfRHKNAhhfI5gGmfzeJ0sbQnDzO9inhaYKy6MuHyiC85DoUXwK47UsXDA7i5YqSWso=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwilNW3CdP4NmYtHOnreiZHJqWmnLFSihkQwg/T2SmLKprVVeY
	sxCSYPZDlcvUZfbV4A5g7KmlLh+vn4T5LzUVoLWBk4widMDIorOaY8Mo
X-Gm-Gg: AZFdTZeD7EKJJOkmO6dVLGiXN8CuoCBJqV0f0qAsvyVdmC7Dq/1nks2vtvweZaJ/0P2
	FJJkRHHL3SrRShu79RYJ0qvCzIcb7it/KpxYeYuxQSrCaSQLcB+c06rv8wiI3YfreqgW0U4j3oT
	AWqiQMboPKkrL0lQVzWseEiXUwplk32TpqlSa9hQotS07q2Xs1DQp7eron7TYoHolHMo4a+hTeY
	9qGrXbFjzqDE+EMo4GqQp7NYSW3U3QbzlmSgC2473gt2Qm4kfLaYR75J7JDTYrXZUobbz8Y6r+o
	kcMCKm5FM4n3ym9CYZwQpkAQgf5D9iENorkHmzF5yu3HlWhtsIc7+naz62ibM7MN55JlyfLjVWa
	V+mbc5t+0R7d13FDwyvD4Dosr0lWHb7F9GzxVN49vkRUlNVSxK3gT3PU03HNn6zXBgJpzvoF8Z3
	T8FlaPCJjdZUjnT0/tz3W5GwIXl623N2ss4lK7bFkU42FpoKvYEq9Wn/3P4cWDqsrvcP8SRwPUm
	lr+SHgi7Ev39Rm0B/lJqACmXAHKXtWt4wle3cthg6ptrvnEJMoIBG6ZK/fDR/6AV6tc9al1nlKF
	Syzn5fXAmfd0LXPyYVDQTv0Q82pnhUAe0sYvMphHBif67uXRsXM4k7D+dTBsuH2HxIVCo5QJ
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr23867065e9.3.1797501693673;
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:27 +0100
Message-ID: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register, so 8250_dw takes them for 16550A ports with a 16 byte
FIFO. Their real FIFO depth is 64 bytes on UART0 and 256 bytes on the
others.

Like on the A523, each UART reports its depth in the FIFO Clock Control
register. This series adds a D1 compatible and uses the A523 setup of
James' series [1] for it. The ports get their real FIFO depth and the
RX trigger thresholds that go with it. They stay in PIO, like on the
H616 and A523.

It applies on top of [1], which applies on tty-next with patches 1-5
of [2].

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

[1] https://lore.kernel.org/r/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com
[2] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Read the FIFO depth from the FCC register, with the A523 setup of
  [1], instead of a fixed CPR value with a 64 byte FIFO for all UARTs
  [Chen-Yu Tsai, James Hilliard]
- Keep the ports in PIO: v1 turned on DMA, and the sun6i DMA driver
  does not report a paused RX transfer, so 8250 drops its data
  [Sashiko]

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add the Allwinner D1 UART
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../devicetree/bindings/serial/snps-dw-apb-uart.yaml |  1 +
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi    | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c                    |  1 +
 3 files changed, 8 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
prerequisite-patch-id: c1aa5ee913301e746afecb6ff3d083cd62f67351
prerequisite-patch-id: 99401a13f5c91a3e1a785eded1488c1d07248d3b
prerequisite-patch-id: 7b9f7e053253af698ded5f5a55435353ddfcb35d
prerequisite-patch-id: 70ea245e79607da155b6b6b7a61a56c3c3fbccee
prerequisite-patch-id: 636f59cd05673dee0810da9127177307b13fd48b
prerequisite-patch-id: 49d0798ea5d414c232b5e9d7dc437861d95d33e4
prerequisite-patch-id: b045b718508b28af65a4339576477ab4e5f494e6
prerequisite-patch-id: c3b9620f2b5058b29c89046443dc98c92bc9c60d
prerequisite-patch-id: 693455c616e4cb5955cb774302abfcd7d263b613
prerequisite-patch-id: efbfd5e01f6e18f4e5e5693e6857bbd239b56d79
prerequisite-patch-id: 5145c7bf195abe42d253921ccf99a2aee4f9faf6
prerequisite-patch-id: 4ca9b93d4030f1677683b281ca4272c2a4d9b4d1
prerequisite-patch-id: 604f65ba0efee20863d84e69485cae0d2c561c8f
prerequisite-patch-id: 463b5327388bc4304fea789b6d6dd2eeab841332
prerequisite-patch-id: 4496c7c796a3e559cae2c5d31554e4dc6b6f1fcf
prerequisite-patch-id: 79aae106d8b7512438d5916ee23982fbe79f2cac
prerequisite-patch-id: 5a2646c71b1d11f22a8f7759cc43a8cb75f8367c
prerequisite-patch-id: a69c14d72ec7a71e94f23f1910bbd0fcbfd9ac4e
-- 
2.53.0

