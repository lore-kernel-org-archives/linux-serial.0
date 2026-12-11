Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004702;
	b=KvYkUBJKJ4jH/wPiOIgFKgXDAa7+fSUKEqzpq+JIQ58jtkWWtQOYOapPQoO9jADtYNQl
	 C1g2CYYnF2V3KzWhsPR9XjFcxF5iDY6/77deKtGI8YyytVEJg8+/3jtuBTQ+5quV9lkTB
	 yOqWlyyqLZ4DCA8vL3q3DjhhkctgbaaK7pCbvpzMZ8tDKyDfCHBKSmJZNitXk4vQ63XYD
	 3NrNrjeCOla2jfa5UhHJyec9zUjRuUa8nTLforeqvbdKFK3xiELsVxV4+/HgvE7T5cG/P
	 ceA7UlA4BnBIqIstBj98UasSd3ujdpig61QElpGC+0PD9PbcQk8Lpt7urmqC568UMow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
	b=hVRzg7S58jczVO2q2ctEgJNjKp4cxK5H2xsR+C5K7DO8R7sl9jakRXao6x/J17fe+v6q
	 cK9yUMMIYMUnvs644GPk8opagwrVJpqWgGhMUokMBlgfCyKdiP0rMflBbHr50zLN4m2LH
	 Wp06TgEBM2+i4Ej44EmpnqbzPfl8vUUnqXSHYtmlQAt6JxUCxEYhKewNaA54+oM1LWJS4
	 CWyIWtc6D6kn07vymavul0ZZAEDuLPIWRP2/qioqUO0Ts7JFD1KpjL/dVmKeQY/EnEnHS
	 9GG5ia2Nct7+Ev88t04In0t/EzL0AbuWxkH66tP2vKv+P2bVaLq99e98JItcXjslNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rh2+mujC;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E441D606A327
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 15:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E441D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rh2+mujC
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc20334795so10109665e9.3
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 07:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004700; x=1797609500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
        b=Rh2+mujCziqFpNbQ0g50vpdEw33DJWUK8ai+m2QdA3jNiuie3sRSehI1VPXKDYDN1q
         jhg4l/Rtzze0xXret/ydx8718P50Ntn4KEE3xxhuW3XFyRtv1mcPnwmTWYhqMuMldOW5
         cTmrA/XjoKHWi4Iei2mZto+46MgxFD3SdmjvdZflUlLu6FPIFsJDW5lF8fx4sBVS480i
         TLLp9tHKqIIPAFCdxewNGcsow0EcTol4m14SBWIujT4jpXPvWBZYG6fmE56LtApMr882
         gLkwxrfYtUrguk+lWneH4eJiGH1YRtQo0p4oukwOZlkeHDGQ94HhfnNnfGI4150izXN1
         5vXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004700; x=1797609500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
        b=gOO8jAu7s90FE2fWOFUYzGd18eX1J6D0l94ygOe140GcYZsHHT5SKXjE8umg0UcDd0
         jMOHVKdp84kA2/iGSV17D0a/G+WBcP4BSyxlFeIt1SXeVKegAKkuWCXba5cuzqj0ZYX+
         EOZxiLCkDr/AwbIo22mksdvKN3k8yhCv9Gu23K3fCMXcmMPCNYeStgZLCMFrpnGdfD6H
         q2ePE7BPbRSS+bz09+K+9MPUSyRZNX/lnAX8pPLHiOLAg69g8bl+Hrc9HFGkkfTwAP5r
         sgZ9InuEViFyFLeDqJpSdOMJFIIxoNOHtY1G941OaEfYh3gLb3n69BqnAc4SPSV3kSou
         ii6Q==
X-Forwarded-Encrypted: i=1; AL+hErFmrFObbSPAmkZOrbfIubLMkxiuEWGOK1CGF29oCaZYZxQ97MiztgryXd9rgqRN8dlg8DzZlAbOe0n/K2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bkRZpgPOQsjH84/dNgLZCj4414DlTURabhcikY2hqeuTGqpAt
	n4Sxl3Tqq5BA7Nxeuvgz2FRPZkqZ171tQomH4bJuZhzZ4fqBMbBkbzVJ
X-Gm-Gg: AZFdTZd8tnQnjqINwGlfHUkhk+ULGBKcg4i1+RCUvCwTNzV2euRRLTVC7UIgz7++MiE
	T3/b9RgQVt3fUyQnOMmgOjVS4kiY7cmd96ZNq5QiqEDZEVD03X56E7Kbib00/CGi794ZwFmO5E6
	U/yFefILxI3x3KbA8GN3dmPah3ulizj0bGHNfSXJabgq977MC+syjLcMp3fzxkuh2LseBH04bNZ
	zzWbfeqH8Bv7Rh1nxmBrcg+is9yaRx026C1x4Tk5zYexC3mk/52eEVTFl0QpXLBrLTXtQ20OOZq
	1jmEfGQyZ0RtPKR6HLPMpLNzz4CWHjamkLA4ZW8LkC1VGbf39xAozAXbRJJCpGPwYG5YfLsc4N9
	CYUtCUaA75yk/4oLh5ZKXKi4e3P936bl7kyyogKiWJTZtYiVrCJy/iYCove28yUe4oukvdE5eU/
	KZuV8GF4UQmY6dSWuk5eAY4RFKfDKbpdovGfWqOFumMHW3bwdmsNk1jfHM7Cb0inJ3ZlQ90dsqQ
	IwBXUR+kmNtZhzY9zfcfv4s7JIspPstca4drMHL04O20Ld+oeo+0jK/BuLkRxrUGLqZz1DOkGv0
	Ii+szFwd7Zq+jYDxkXVrR7MMb2s9Napy36nndXnaWnWpuEmIN4aK
X-Received: by 2002:a05:600c:19cf:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc27a58b05mr59891025e9.14.1797004700024;
        Fri, 11 Dec 2026 07:58:20 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm44077555e9.10.2026.12.11.07.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:58:19 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Date: Fri, 11 Dec 2026 16:58:17 +0100
Message-ID: <20261211155817.1788751-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axwZlCfK5b-sNO5G@ashevche-desk.local>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com> <20261211151247.1591079-2-angelo.compagnucci@gmail.com> <axwZlCfK5b-sNO5G@ashevche-desk.local>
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

Hi Andy,

On Fri, Dec 11, 2026 at 17:41, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 04:12:47PM +0100, Angelo Compagnucci wrote:
>> - The USR register is at index 7, not 0x1f.
>
> IIRC the 0x07 is used as a scratch register. There should be no other
> (extended) register at offsets 0-7.

On this IP there is no scratch register: index 7 is the USR. Each 8-bit
UART register sits on every second 16-bit bus register, and the bus
registers are 4 bytes apart, so with reg-shift = <3> index 7 is at
byte 0x38.

The SSD202D datasheet ("SSD202D Smart HD Display Controller,
Preliminary Data Sheet", version 0.4) [1], table "UART0 Register
(Bank = 1108)", page 160. The index counts 16-bit bus registers, so
UART register n is at index 2n:

  0Ch  REG110818  MSR
  0Eh  REG11081C  Access: RO
       USR_RFF   4  Rx FIFO Full.
       USR_RFNE  3  Rx FIFO Not Empty.
       USR_TFE   2  Tx FIFO Empty.
       USR_TFNF  1  Tx FIFO Not Full.
       USR_BUSY  0  UART Busy.
  10h  REG110820  TFL[5:0]  Tx FIFO level.
  12h  REG110824  ...

The table ends at index 12h. There is nothing at the CPR, UCV or DLF
offsets. The FUART table (bank 1102) has the same layout.

The SigmaStar vendor kernel reads the USR at the same place:
drivers/sstar/serial/ms_uart.c in OpenIPC's sigmastar-infinity2m
branch of https://github.com/OpenIPC/linux, lines 86 and 728:

  #define REG_USR(p)    GET_REG_ADDR((u32)p->membase, (0x0E))
  #define UART_USR      (7 * 2)  // Out: USER Status Register

I also checked it on an SSD202D board (Purple Pi R1), on UART1 with no
driver bound, with devmem:

- idle: index 7 reads 0x06 (TFE, TFNF).
- after writing 0xa5 to index 7 it still reads 0x06: it is read-only,
  not a scratch register.
- with 10 bytes queued at 165 baud: index 7 reads 0x03 (BUSY, TFNF),
  LSR 0x00, TFL 4.
- the usual DW USR offset (0x1f << 3 = 0xf8) reads 0.

>> - Gating the baud clock while the port is in use hangs the bus. Do not
>>   change the clock rate in set_termios(), like for the StarFive JH7100,
>>   because it gates the clock to do that.
>
> It all sounds like a really broken HW (integration).
> Where is the pointer to datasheet?

The datasheet is at [1]. The clock part is not specific to the UART:
on these SoCs an access to any block whose clock is gated never
completes, and the whole SoC stops. I checked it on the same board:
with the hardware watchdog running, I closed the UART1 gate in CLKGEN
and read the UART1 LSR. The whole system stopped: the shell never
printed again, the watchdog daemon could not ping any more, and the
watchdog reset the board 20 seconds later.
With the gate open, the same read returns 0x60.

dw8250_set_termios() calls clk_disable_unprepare() on the baud clock
before clk_set_rate(). On the console port, a printk on the other CPU
can access the UART in that window.

>> +	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
>> +		/* No CPR, UCV and DLF registers to probe */
>> +		p->type = PORT_16550A;
>> +		p->flags |= UPF_FIXED_TYPE;
>> +		p->fifosize = 32;
>> +		data->skip_autocfg = true;
>> +	}
>
> Can't we provide a hardcoded value of CPR instead of all this?

Not with the current code. dw8250_setup_port() uses cpr_value only
when the CPR offset reads 0, and here it reads 0x00000001. Before that
it also writes the RE_EN and DLF offsets, which are not UART registers
on this IP. On the board those writes had no visible effect, but they
land on registers that are not documented.

I would like to keep the quirk: it does not touch registers that are
not documented on this IP.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
