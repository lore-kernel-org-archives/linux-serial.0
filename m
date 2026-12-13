Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154391;
	b=iETr70th9kzCEZ4r9DcIzkVol2et5WSYWZbQUEINd34ryLZLqd45T50g2KzWOuXpm+79
	 dEGJViyTqZ2wAL/QWAmwTbZhxex2AAeVQvZ269LgBA95giCoa5uXly5Z4ejVIVRIzDYgf
	 Mnn0Yf0Fp2MZDTb+HO2TUFbgrLwmMXUS8D1zTyHJqL9Id/Whmdv8ay+RDkaM1qx3ihjGU
	 gQFnjJjPjpvmfvuweWqGkP3c9dsfiEsOKd44j6UoH4L06uuH32/Qd5I5y9hAsPPmY8dGg
	 DXQAfqIUUkHMV9kDE1v3wxnjZPZscJe3u+py7v8OtrUT+7x73epBQWGD7DtmpMaxSVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154391;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=GR7i/ZolOZF+dwD189zuEsMnN+aOBdIv29fXw4+ZQYs=;
	b=3MfVYnwgFkwa8sYsOWBt/cBfYsP8ilJXd2uNWAmbvoaktIrIYmjDzRUayjjZf9UkVa1E
	 Yj4hXUgw2yIBdXhpXicWHf7yFtHlxHCwg3WbNHHyGW5o+hk3rY7GioZ7N2vuSb1QVsoqN
	 xU225mF43lY5VByZYPb2tlW3c4RkTZM2ChjUFvHl6EwSx1vP0FN8D6fYv/MIUorPhORFq
	 zytJjaLXsV9vggP8fxb9DYYxr714lQq7b5RQjZIvW06D8F8mreN5X9jnLU5f63TsUAN0Q
	 hnq11JKfaoufKhP+4gOXggh35PJeQtzGawrMrH0NdAeJ8IE9FtBW6HXE6juCVMUCLUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxjHMMEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6E6606A327;
	Sun, 13 Dec 2026 09:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxjHMMEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67D81F0156A;
	Sun, 13 Dec 2026 09:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154391;
	bh=GR7i/ZolOZF+dwD189zuEsMnN+aOBdIv29fXw4+ZQYs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dxjHMMEf4N/j4c2ExXXh2jXGZlKT/J8E5kY3uGGYDz8xcm+Jmynco4Ld7+Q6zYmzi
	 uPGbr197SD38ZM/TYHURFl9DfO6Q+IU8fwdJm6qxbs8UCllcEYaYyJPzRyyM8bVd0P
	 wJ52co9QFkepvOxUzUdOXW7GUV7vwY5wCuGOKkdKi0tV+0dLYtP/rsLYP/4pe1KEgj
	 7YdQES5erPAfO5CLsvnSRUQOCFEg2IKsdcc6pcahXlJGmQF/ELsRA7xC4qJpbGSSZZ
	 aBDC0KmXnz79TVf8cHwrTTISDA4zJNGtwhQd2Kf7NNUaztBgvoXcf+zK4GLr4PdCTD
	 vpj1fezGiaOLA==
From: Chen-Yu Tsai <wens@kernel.org>
To: linux-serial@vger.kernel.org, 
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, andriy.shevchenko@linux.intel.com, 
 ilpo.jarvinen@linux.intel.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Enzo Adriano <enzo.adriano.code@gmail.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Alastair D'Silva <alastair@d-silva.org>
In-Reply-To: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
Subject: Re: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add
 Allwinner A733
Message-Id: <179715438763.448095.13950257552533071561.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:33:07 +0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2

On Tue, 01 Dec 2026 07:50:34 -0300, Vinicius Pedrosa wrote:
> The Allwinner A733 UART is a DesignWare APB UART, but it needs
> SoC-specific handling so the driver can avoid stopping its clock during
> termios changes.
> 
> Add an A733-specific compatible, with "snps,dw-apb-uart" as the
> fallback.
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
      https://git.kernel.org/sunxi/linux/c/beb5c3add70d

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

