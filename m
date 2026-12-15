Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334622;
	b=q8UPsSSX8YIQz1wbNlYPAIpYwTpJOHfWeHpjAGsdbAZoxkmUixDR5+z9zJv8dUg1m45V
	 zYJRh0KUw2mWEbJs+1xk/bxJDfAEO5OpDDrnaWUeOTOw6r7XffA2hwkTghpFsonMhhkx4
	 DZ0g3HOhAPdUmbsEcmFAlIQFC5UCFWU/fP9JTxbDLr8J6LtND7mcjkQwc7jm+4au0OgYX
	 Qx+yl2jAvkrqqT1+sZTSoEBsK/dZiKN/qbWMa7TaUISGfl4TFFkJprqooN9NRkLDxMIDx
	 eNowCspt0RuGQspPAkV3+VBU3Xvlhpk4+gCPmqyU8P0iGrlLWkJnQ5tjsX0i0jadhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LJ1GyZE6EE+qIViV+d//vFZsCPh4SC1wclvmoWSAtGQ=;
	b=ikL2g3pAmDDEnLblj/Vj/lZEAN1P74QpcH5S+9c+4HVuFyEdxcd6WBOrE0esCFN9K1na
	 tnba9egK7llsJNstjmjbErFitHqJcwa7XylBQy/ujMhEIsZmtJyd2zpx4Uj1Ob5ir0p8J
	 DJD/PuVN7obgABpsvzQ1fr4jv4g+X72/ThhtHzISJhfwSxbBW+hri8kifCMXDVxOBYFd3
	 +4JJDuF0AJ+FzGe9opMaFVraFaZy0K62AWfheWdKT9OfcX7jqT3UaIl9sKwhtPheU6yV5
	 Dvnd0M6PdRgtikZiB61w4s1mO9uQl0LLGBcf/g4EwlXzHXzyUr54QArXCmklJOZPLtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACJ4lZkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC72606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 11:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACJ4lZkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976501F00936;
	Tue, 15 Dec 2026 11:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334621;
	bh=LJ1GyZE6EE+qIViV+d//vFZsCPh4SC1wclvmoWSAtGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ACJ4lZkUh2WZ0XXS7mY42yn2zAivWEy3n44hfd9IrozM1EhvJT5pmravOYgutd4Sl
	 A5I/LFpC2eN++0P+bOF5qlmz2d3ipZe1tDWTewWvs18kI8g5kX9xEcpBrNS/vfamto
	 4Qvg+28oCrAmBiLDuo49Kr7WKQQBDUZOk/j1KATgGcAPaO/SOeWsyDhkNDT3aDtJgh
	 KzQw9lSOdOIAIUDdvI5mJ/fsGfHKGMCVW5SSrchHMqmiY0nqzBiyAGiWUDe+6t6ZNb
	 43RwKa33cL2VPRVXpQYoxSI90QFb2k97X/DQvKxQAicjzDFKUTvwOvBMDCUIgTCi23
	 7a5d325jTjC/A==
Message-ID: <sashiko-outbox-270513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: qcom-geni: Add tracepoints for SE reg dump
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
References: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 11:37:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] serial: qcom-geni: printk re-entrancy in
  __qcom_geni_serial_cancel_tx_cmd()
- [Medium] serial: qcom-geni: trace_geni_se_regs() violates RCU/nbcon
  rules on TX cancel
- [Medium] serial: qcom-geni: IRQ status cleared before
  trace_geni_se_regs() in ISR
- [Low] serial: qcom-geni: lockdep inversion from printk under port lock
  in RX stop
- [Low] serial: qcom-geni: heavy MMIO tracing in ISR delays RX drain and
  DMA re-arm
--

commit fd61549f8c9e87b35ee19c36b466690194a59089
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

serial: qcom-geni: Add tracepoints for SE reg dump

This commit adds trace_geni_se_regs() calls to several error paths in the
Qualcomm GENI serial driver to dump serial engine registers on failure, and
adds error logging when M_CMD abort or DMA FSM reset polling times out.

> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/q=
com_geni_serial.c
> index 123d1395c7ce3..aa1d6c4d06f81 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c

[ ... ]

> @@ -923,8 +927,11 @@ static void __qcom_geni_serial_cancel_tx_cmd(struct =
uart_port *uport)
>  	if (!qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
>  						M_CMD_CANCEL_EN, true)) {
>  		geni_se_abort_m_cmd(&port->se);
> -		qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
> -						M_CMD_ABORT_EN, true);
> +		if (!qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
> +					       M_CMD_ABORT_EN, true)) {
> +			dev_err_ratelimited(uport->dev, "M_CMD_ABORT_EN not set");
> +			trace_geni_se_regs(&port->se);
> +		}
>  		writel(M_CMD_ABORT_EN, uport->membase + SE_GENI_M_IRQ_CLEAR);
>  	}
>  	writel(M_CMD_CANCEL_EN, uport->membase + SE_GENI_M_IRQ_CLEAR);

[Severity: High]
Can calling dev_err_ratelimited() here violate the nbcon write_atomic()
contract and re-enter console output?

__qcom_geni_serial_cancel_tx_cmd() is reached from
qcom_geni_serial_console_write_atomic() ->
qcom_geni_serial_console_takeover() inside nbcon_enter_unsafe() with hard
IRQs disabled, where struct console::write_atomic forbids locking.
dev_err_ratelimited() takes rs->lock and calls vprintk_emit(), which can
run legacy console write() callbacks (taking non-raw spinlocks under IRQs
disabled, breaking PREEMPT_RT and raw-lock nesting) and appends a new
printk record:

nbcon_atomic_flush_pending_con()
  qcom_geni_serial_console_write_atomic()
    nbcon_enter_unsafe()
    qcom_geni_serial_console_takeover()
      __qcom_geni_serial_cancel_tx_cmd()
        dev_err_ratelimited()       <-- locks and appends prb record
  nbcon_atomic_flush_pending_con()  <-- goto again; re-enters write_atomic

That drives a self-feeding burst of failing TX-cancel polls with IRQs
disabled.  From qcom_geni_serial_console_write_thread(), uport->lock is
already held, so vprintk_emit() -> console_trylock_spinning() also creates
a lockdep ABBA inversion between port_lock_key and console_owner_dep_map.

From qcom_geni_serial_poll_put_char() (KGDB), dev_err_ratelimited()
bypasses vprintk()'s kdb_trap_printk guard and can re-enter
qcom_geni_serial_console_write_atomic() on the same UART without nbcon
ownership, corrupting TX MMIO state.  qcom_geni_serial_panic_notifier()
also reaches the new dev_err_ratelimited() calls via
qcom_geni_serial_stop_tx() and qcom_geni_serial_stop_rx() during panic.

[Severity: Medium]
Is trace_geni_se_regs() safe to call from nbcon write_atomic() and KGDB
poll_put_char()?

Standard TRACE_EVENT tracepoints use guard(srcu_fast_notrace) when enabled
and unconditionally run WARN_ONCE(!rcu_is_watching(), ...) under
CONFIG_LOCKDEP even when disabled.  nbcon_atomic_flush_pending() permits
RCU-idle callers, KDB invokes write_atomic() via nbcon_kdb_try_acquire(),
and KGDB invokes qcom_geni_serial_poll_put_char() while CPUs are stopped.

Under CONFIG_LOCKDEP, this triggers WARN_ONCE(!rcu_is_watching()) inside
write_atomic() or KGDB; when enabled, srcu_read_lock_fast() runs outside an
RCU-watched context and executes arbitrary attached probes inside
nbcon_enter_unsafe(), violating write_atomic()'s no-locking contract.
Consider limiting the logging and tracing to non-console, non-atomic
callers instead of __qcom_geni_serial_cancel_tx_cmd().

[ ... ]

> @@ -1006,8 +1013,11 @@ static void qcom_geni_serial_stop_rx_dma(struct ua=
rt_port *uport)
>  		qcom_geni_serial_abort_rx(uport);
> =20
>  		writel(1, uport->membase + SE_DMA_RX_FSM_RST);
> -		qcom_geni_serial_poll_bit(uport, SE_DMA_RX_IRQ_STAT,
> -				RX_RESET_DONE, true);
> +		if (!qcom_geni_serial_poll_bit(uport, SE_DMA_RX_IRQ_STAT,
> +					       RX_RESET_DONE, true)) {
> +			dev_err_ratelimited(uport->dev, "RX DMA reset failed");
> +			trace_geni_se_regs(&port->se);
> +		}
>  		writel(RX_RESET_DONE | RX_DMA_DONE,
>  				uport->membase + SE_DMA_RX_IRQ_CLR);
>  	}

[Severity: Low]
Will calling dev_err_ratelimited() here trigger a lockdep inversion under
CONFIG_PROVE_LOCKING?

qcom_geni_serial_stop_rx_dma() runs with uport->lock held (for example from
qcom_geni_serial_shutdown()), and uart_port_spin_lock_init() assigns every
uart_port lock to the shared port_lock_key class.  When a legacy UART
console is registered, vprintk_emit() -> console_trylock_spinning() ->
console_unlock() acquires console_owner_dep_map and then port_lock_key,
producing an ABBA inversion and recursive port_lock_key lockdep warning.

[ ... ]

> @@ -1223,6 +1234,7 @@ static irqreturn_t qcom_geni_serial_isr(int isr, vo=
id *dev)
>  	if (s_irq_status & S_RX_FIFO_WR_ERR_EN) {
>  		uport->icount.overrun++;
>  		tty_insert_flip_char(tport, 0, TTY_OVERRUN);
> +		trace_geni_se_regs(&port->se);
>  	}

[Severity: Low]
Can un-ratelimited trace_geni_se_regs() calls in qcom_geni_serial_isr()
worsen RX FIFO overruns and hardirq latency when tracing is enabled?

geni_se_regs performs 49 readl() MMIO accesses (each serialized by
dma_rmb() and a control dependency on arm64) while holding uport->lock in
hardirq context.  When the global qcom_geni_se:geni_se_regs tracepoint is
enabled, this stalls an overflowing RX FIFO before handle_rx drains it, and
delays RX DMA re-arming on RX_DMA_PARITY_ERR and zero-byte completions in
qcom_geni_serial_handle_rx_dma(), with up to four un-deduplicated dumps in
one ISR invocation.

[ ... ]

> @@ -1246,8 +1258,10 @@ static irqreturn_t qcom_geni_serial_isr(int isr, v=
oid *dev)
>  	writel(m_irq_status, uport->membase + SE_GENI_M_IRQ_CLEAR);
>  	writel(dma_tx_status, uport->membase + SE_DMA_TX_IRQ_CLR);
> =20
> -	if (WARN_ON(m_irq_status & M_ILLEGAL_CMD_EN))
> +	if (WARN_ON(m_irq_status & M_ILLEGAL_CMD_EN)) {
> +		trace_geni_se_regs(&port->se);
>  		goto handle_rx;
> +	}

[Severity: Medium]
Should trace_geni_se_regs() run before clearing the IRQ status registers
and before WARN_ON()?

trace_geni_se_regs() reads live hardware MMIO registers including
SE_GENI_M_IRQ_STATUS, SE_GENI_S_IRQ_STATUS, SE_DMA_TX_IRQ_STAT, and
SE_DMA_RX_IRQ_STAT.  Because qcom_geni_serial_isr() writes the clear
registers first, all four ISR error sites (S_RX_FIFO_WR_ERR_EN,
M_ILLEGAL_CMD_EN, RX_DMA_PARITY_ERR, and zero-byte RX DMA in
qcom_geni_serial_handle_rx_dma()) capture already-cleared IRQ status
registers, unlike geni_spi_isr() in drivers/spi/spi-geni-qcom.c.

For M_ILLEGAL_CMD_EN, running WARN_ON() first also delays the register
snapshot while printing the stack trace and skips it entirely when
panic_on_warn is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-add-tracep=
oints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com?part=3D1
