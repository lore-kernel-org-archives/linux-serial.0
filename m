Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249169;
	b=YfiVMFFLeY67lZuaMo5WlJlg+bGFTA55JVjLHLHBT5b4/8xturwSCqvlm46Bfxrpirid
	 Aq1Ye5zYZPdz3I5GawMj4rIrzGeJ3V50vpvSKaEmHYCoKUVyIS/GU51/NzvOgvrJk2+lS
	 ZIgrIdPxSuk7AF+AM1hxvGme59HWnQcCamL5oP30Aq5jMZRGyxdt6AHyKPzKquUkO37qj
	 SMkosY+kiXGvn0oAu2XPi917oq+eqo1EYCC1JHMEbG0waSU/CtOPfO5hSgAhiK/xlBbtY
	 r0tY1B+byybW3VEGD9L9g2JvfP2jg9umQxwvjay8iBNRlcnsSBpbeglrSK90ohNw+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WEzEdEsKReY1UNERaKw4lHd0jSwAg7asQsIaVJCU0ns=;
	b=fhxBzXX3T5Xmp314i5+qqf9jQQuZCicTxi+tgO7Qba5W7ZS+7AMUEbZzT9f/PdlVdSKM
	 XH+fj++uf0tUfHEQV/doprWLRd03GKslSeZ/cjUR57zggQOlNxH0p51J5Km8mD8bLBgoi
	 2eKD1WsIuw4GQ68/2qS8aLK6MCjM8Q5IcnwcWDJOsRbwKtctgtEavuOtsyVvUmhz8IaqG
	 qClzTdq9GISKnr+nsEwDThNiATPJXOHr64jjsVmpHfKO0NOMxw9xCcAKdcnie6CPIAvQm
	 c6yn3SREs1tTMBdksEWM8Er6JQHLqMjjWv/so0L5k4AcvpeurcqbUZeUrgLlC4dZzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih7ThFx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984F6606A31D;
	Mon, 14 Dec 2026 11:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih7ThFx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4558A1F00936;
	Mon, 14 Dec 2026 11:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249169;
	bh=WEzEdEsKReY1UNERaKw4lHd0jSwAg7asQsIaVJCU0ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ih7ThFx27QV0K/ew7q0QAl+PdNd79RKgbNbI+NTMClPchHR5yHoHLUeTsvop5/GfJ
	 mBpgniTrDrMnjP6QIki0AFYlQoMb0iLnUouTp164immH8HrFSp74Lr8UEsE9NOxa7H
	 8VcL7Hq9MKq/Do49XfoNrG6VRhgKqfotk9FwnsU8LGncEP88/exUBvKj6tpQ8A4zCm
	 FaIDDmFi55G9BEgS4a2NHchVrDXSTPRNFdn08x9EyzbMeb+iWhKGZSowPub5V/kFri
	 mBMEirzKeT23TS7wpKOQQHJjnrlWju1rPeHZI6NE99IjXLt3f/OdG11EZ/2rNshdoo
	 eMfHLf53w6qHA==
Message-ID: <sashiko-outbox-268488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/12] riscv: dts: zhihe: add A210 core support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-a210-scmi-v5-7-11697f355c38@iscas.ac.cn>
References: <20261214-a210-scmi-v5-0-11697f355c38@iscas.ac.cn>
 <20261214-a210-scmi-v5-7-11697f355c38@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:52:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] riscv: dts: zhihe: missing TH1520 mailbox header, binding, and
  driver support
- [Low] riscv: dts: zhihe: use generic timer node name for CLINT in
  a210.dtsi
--

commit 55ae447c181c100103a081cc3af64c59d3aef97c
Author: Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>

riscv: dts: zhihe: add A210 core support

This commit adds the core devicetree include for the Zhihe A210 SoC
along with its SCMI clock and reset ID headers.  It describes the CPU
clusters, PLIC, CLINT, pad controllers, E902 mailbox, and SCMI firmware
interface.

> diff --git a/arch/riscv/boot/dts/zhihe/a210.dtsi b/arch/riscv/boot/dts/zh=
ihe/a210.dtsi
> new file mode 100644
> index 0000000000000..ea80728b53156
> --- /dev/null
> +++ b/arch/riscv/boot/dts/zhihe/a210.dtsi
> @@ -0,0 +1,463 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Copyright (C) 2021 Alibaba Group Holding Limited.
> + */
> +
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/mailbox/thead,th1520-mbox.h>

[ ... ]

> +	firmware {
> +		scmi {
> +			compatible =3D "arm,scmi";
> +			/* E902 takes no ACK interrupt. SCMI marks TX done itself. */
> +			mboxes =3D <&mbox_e902 0 (TH1520_MBOX_REMOTE_POLL_ACK |
> +						TH1520_MBOX_LOCAL_POLL_ACK)>,
> +				 <&mbox_e902 2 (TH1520_MBOX_REMOTE_POLL_ACK |
> +						TH1520_MBOX_LOCAL_POLL_ACK)>;
> +			mbox-names =3D "tx", "rx";

[ ... ]

> +		mbox_e902: mailbox@320000 {
> +			compatible =3D "zhihe,a210-mbox-ap";
> +			reg =3D <0 0x00320000 0 0x4000>,
> +			      <0 0x00311000 0 0x1000>,
> +			      <0 0x00312000 0 0x1000>,
> +			      <0 0x00313000 0 0x1000>;
> +			reg-names =3D "local", "remote-icu0", "remote-icu1",
> +				    "remote-icu2";
> +			clocks =3D <&mbox1_pclk>, <&mbox0_pclk>, <&mbox0_pclk>,
> +				 <&mbox0_pclk>;
> +			clock-names =3D "clk-local", "clk-remote-icu0",
> +				      "clk-remote-icu1", "clk-remote-icu2";
> +			interrupt-parent =3D <&intc>;
> +			interrupts =3D <336 IRQ_TYPE_LEVEL_HIGH>;
> +			#mbox-cells =3D <2>;
> +		};

[Severity: High]
Are the prerequisite TH1520 mailbox header, binding, and driver updates
missing from this tree and series?

dt-bindings/mailbox/thead,th1520-mbox.h does not exist in the tree, and
TH1520_MBOX_REMOTE_POLL_ACK and TH1520_MBOX_LOCAL_POLL_ACK are undefined,
so compiling any board DTB that includes a210.dtsi fails in preprocessing.

In addition, thead,th1520-mbox.yaml only permits compatible
"thead,th1520-mbox" and #mbox-cells =3D <1>, and mailbox-th1520.c only
matches "thead,th1520-mbox", so dtbs_check fails and no driver binds to
mbox_e902, leaving SCMI and its clock and reset consumers deferred.

The current mailbox-th1520.c driver is also incompatible with this node:
th1520_mbox_probe() subtracts 0x4000 from the 0x1000 remote-icu0 size,
th1520_mbox_xlate() rejects 2-cell specifiers and channel 0, and
txdone_irq =3D true blocks SCMI from marking TX done itself.

th1520_mbox_send_data() also dereferences data unconditionally, which
would fault when SCMI clears the channel with NULL.

[ ... ]

> +		clint0: clint@1c000000 {
> +			compatible =3D "zhihe,a210-clint", "thead,c900-clint";

[Severity: Low]
Should this node use the generic name timer@1c000000 instead of
clint@1c000000 to match Devicetree node-naming conventions and
Documentation/devicetree/bindings/timer/sifive,clint.yaml?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-a210-scmi-=
v5-0-11697f355c38@iscas.ac.cn?part=3D7
