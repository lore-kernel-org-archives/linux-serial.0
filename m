Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121560;
	b=aLtc9ugtewIT0+ejXpzORw/5klQ5oXKxUVvlzVBf6rkZFs4PtdNYyM9uzU6x6AwI7u9W
	 jkDbBf8QNOt6YPSg+AA91NveqKg5X886ultwlj/vvq7DGKvWO4GH+nU9X2i97P6ZShqVK
	 WUEgNAI6B13LChCsreS95CF3vKk0ZxbPj7NR/OF7VvN9ZfyUmU2OTsbpeDhyiE+NICrbf
	 U5VOgHJ8n7gapnzSV4uhiBkAv1MTyuMCnByOnisdERppSYZW8DNrzHSJ2QXl+cbFk5cIv
	 McfD6iFQoCvbCviWg8sXXT8hJNt45Tkcd5JYYlu3QvOAIDWbiZQp6cPW1jCkwdbgcqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
	b=x3NWNIxAe9CkOSH5S/bydKjiOunXnZi52PKjrxc41w8YWfuJL9Uz0DSJ3xxuZDSWdjFP
	 pfe/3TbHcYdMGCgei1MDvpBKU2oMIgiDoazDWorbrhLnW7T4CbtceN1RjZBcNqR3OqWau
	 ZDJDZf6gCC1WRoBd+96X86ROB3Xc5ccht/gbYXvzgsoeXXU0oNpNEzamx7k0j0E7lVVlv
	 Op4C8sPjIuU7mGsFFS1WPXKD3wwBx9aQf0dXRlpTm6TmU694u5a9LAMDyDxZ7cQPUckMT
	 TrKSfT5Rqd2MDODoSVcklk3xu2kDrMMbZFxJ+3r2lB/HnEiMUFS08gua2AdxNmWBsJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JrWVuY/i";
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5204F606A325
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 10:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5204F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrWVuY/i
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso3565922241.2
        for <linux-serial@vger.kernel.org>; Tue, 01 Dec 2026 02:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121559; x=1796726359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
        b=JrWVuY/ilXFFC8lwKOtRp4zaK0DGolQITclPUrGUiXU760QW/oObhPYuNuJhW+rMYI
         vA/mrQ27zHamL/ysM8IQwqShV9xiQ2MIZbdJ9wY+RJMSlj394+Ec5g/0gO982J6sYL9P
         G0I4yUU+gtorP/a9dghokRhp303BaPfEe+OwhnzI3TrAN8q24Yctm5ck/L6AkaIKOsoF
         JRpE3pVncVLYhgvYp2SEmahd0/r+tyZ57kQ5ByzgAUnwYDAuhmykMZg2dPRQbY1fI+0M
         A2eOVO7uz7Mr3Z1YKkZFAs1RcexF+mMoKUFv1SBAloVi9M4dUz1zcKx9CTcXXQQNCJQZ
         Q+Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121559; x=1796726359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
        b=fkxwiPSWw3h6LGAiUqin3ACV4m/7JOenSIMBk7O2DffGXpEqIJCwor+sE0AV77sdYD
         XifD/QgfduO20FZIMntpTnvTm82IP0d56p9Jz+4xkT1+BO732N5aXJnvuRLmxOvUYqE7
         amHjayCwIb03MNDGF/KGzsEnUi2XXBvjRAdffW5wbDR5yqol2nQyk9GP6ReDIAFTVvCq
         uZaC0V/fwXtFEBWBrvSqPx0qC+fvhm063oPlESr6PKIxSnvbA/T3d/PqbKWWFcLgaPCG
         t/xzhGfIYayk2KY3mxzoP6TQr4w7I2EnnjOdHnGk2Q6QMReNGiDCXX6VXJktJK0b1MGo
         dz/g==
X-Gm-Message-State: APuU4Z+TyWcU4V71jFHxqJ7laF3L6ch8qMLg7ZrfAM2DPlTCU4rtrkXy
	3/3S79BuNKzpsvU0BtxuPdD1UxtnUSlNiovTmz6iTSI5h8bGsCVFkrCa
X-Gm-Gg: AZFdTZd99aAccJHikHvFrmqsbKheZmMb6cZhb6UJQzA1DLBh0IsiM/qy0f8DoZoxMQG
	Sbm4/ZWPU7Gv6c6kQp8o+OWMS0v5n4pIrHCXVEq1WKwYWSmMf0SK4L8uoskNom2s2e+uhYHXzzr
	mgMrYB1cyYTi3gwiBb1NNr/QStO98XFJkhhNf+l9IIk+xDEC44YSisTnBczRtJNPjWSeCnvQIIx
	hccyRUKEcvquR/xvgr+LpwN3SZggcdlTXSxYBRP79h7zPEN+Jv+rBf0CuFtMN66YGhr2qbUXYHI
	gf5UMiwSw7YMOiy6aE6cpaXbmbp8ZubvmZN2yYFudzUtEQyYsQ3fPJF3QJJ6td+vCitBq6+ZZYr
	njbo0awbI2E7jjV/dN4/7BbtrO2Q/OKjhwzooBz9a6EZuzQsUAc3IxlsDF56RBDnmjpClZX4Sfw
	dj1jlcH+yKbwjXMLb3gZAjwd732YirjIWA1iOjmG9nVTPIEsHORqLyTNZH8iNwDq0BqSgv1mGs/
	6qD3vHnjNE8DOLYM+/kH77r71iOSvev0U7AzbSeXfuQQuLlc4plQ6Z12tSadB5mutnDBuA6BSEQ
	IXxIjtSx+C1rqHc057lShdp5OrDqgzl0azNOlgafHOmjFX6nmoNF4JR717DPdPVo0jqpYh4apSP
	tPYAXvp/jEta3gjXVeLtRBMEivaVIwdD25PAbso3A/FLqni+s2tmFx00zDRMplp7drSEFQQ==
X-Received: by 2002:a05:6102:3f13:b0:7c8:18a2:f769 with SMTP id ada2fe7eead31-7d71e3723aamr22652171137.0.1796121559152;
        Tue, 01 Dec 2026 02:39:19 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:e1d2:86ee:e41b:f19e])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a28dsm37815863241.4.2026.12.01.02.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:39:18 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: linux-serial@vger.kernel.org,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	ilpo.jarvinen@linux.intel.com,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: Re: [PATCH v2 3/4] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Tue,  1 Dec 2026 07:38:54 -0300
Message-ID: <20261201103854.14229-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e4b340e0-b5ff-4612-9677-eac1e24a494e@arm.com>
References: <cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com> <09f3a181436e6f19317224e583c2fdaa787797d7.1792439398.git.vinicius.eduardo.pedrosa@gmail.com> <414bbb7a-1018-41ac-a580-cd41708c6a78@arm.com> <20261021175822.318717-1-vinicius.eduardo.pedrosa@gmail.com> <e4b340e0-b5ff-4612-9677-eac1e24a494e@arm.com>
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

Hi Andre,

On Mon, 30 Nov 2026, Andre Przywara wrote:

> Thanks for that, looks simple enough. Now I'd just be interested what's
> your use case here? Are you driving something through the serial port
> that needs some runtime adjustment? Because normally I'd expect the
> serial setup to be done first, while no transfers occur, and then never
> change later again?

My use case is the serial login console on the Cubie A7Z during mainline
bring-up. I wasn't trying to support an application that keeps changing
the serial settings.

I found the problem on a normal boot. The console stopped handling
interrupts after the first userspace termios change, before I got a
login prompt. That was the false DLF detection: 0xc0 is UART_485_CTL on
the A733 and its readback was taken as a DLF. It replaced the BUSY-safe
divisor hook, and the IER restore ended up writing DLH.

The clock gating is a separate issue. The A733 DT provides only the UART
bus clock, and set_termios gates it around clk_set_rate, which can cut a
character if TX is still active. With the CLOCAL test, five runs were
corrupted without SKIP_SET_RATE and five were clean with it. The test
forces termios changes during TX on purpose, and I haven't measured the
corruption on a normal boot.

> Just want to assess the urgency of those fixes.

Only the stall hit me in normal use, and it broke the login console.
The corruption I only have under stress.

I agree the A733 binding shouldn't wait for the driver fixes. I'll
retest the remaining patches on the current tty-next, with James's
divisor fix applied, before posting the next revision.

Thanks for reviewing the binding.

Vinicius
