Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079164;
	b=eU1LUqLIeFYCy8MgeN+KA2WBPcimX3JDbqO+LXHCQDtkrT7R+qOAuW7aKxYrZPhl6O4B
	 fhrHdiETxV7thHkLc7gIdxkcEz2sTS76NlSVRNKU2ioqAgKDKwNJFVJ2agOBIliKS6ac8
	 yG/TjV84NiKFRxW/2jCEJ7b9ioLb1ZVO+IRrvdxFnNkEd3b8wIa48XpexECkgsbFrYDOf
	 G5gelyzE4N95krSx+CPdypvfzu+z+zbIScTA+E62/3P7m4MAyReUbYM0yOLqVeIeyRV8+
	 zNor5zFLREbZlJBRaIgttFPSJrqa3k49Tgqem/sKYpw6O6zVQ2bcyXz2kDOCDHjxs+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S4j68GoTrOBxCy6mH8q7MJA4+CuAtIai2LlZprsDoI4=;
	b=szHiA30p6ybtuIHus+5OZ8nzz1L+dsKeO36f3b5+QGKPpC1UdC4SaNYHwy9TftshpSAE
	 oUtEtYpnSa5QRRIR9bLJ+CfOC8WUlai6BKaGqr8d22ZcOl1TxNXldK9/9ZeMt7RDPLrJj
	 WQsE1YxpAwxFrN9pG45Q1+hBQakO3wmxToUOyY9AspxaIBr+zBs15y1mr5mOipBvn9IvQ
	 1qlzY8olBRCJDR2uvu5c5mamvb7w9yuh3U86Gpo3ufhN7a8pcoNHynpkdHlCw+tiC68Tc
	 ykRTRlAUd4u2aUXEeBr1Pc/+F7xQdpcQD7OWWYSaNZ5tciAUXsQIqykjXMuvKbVurBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MT4glvSW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FCE606A31A
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 12:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MT4glvSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913C21F00936;
	Sat, 12 Dec 2026 12:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797079163;
	bh=S4j68GoTrOBxCy6mH8q7MJA4+CuAtIai2LlZprsDoI4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MT4glvSWh8sq6k8+VPQP1K+KFw9+DeHY7gw/M2iwXPXm2Tr2kHXGmV052LL4DC6N5
	 5QtNC+YF1igbjjHTvO6Sl+Ukd/jmHfFCtrZx4+mj8ESkurMM3euQc64P6k+1wAMadg
	 s/MTXz/gaHrSIST6gbgEtVcZK9l9AqO7gglBK8GJiyE2jmMx+GbZq6EfK7SBPCrpRR
	 b8dhhkGeOWmNr4QRn0ZOgIyhJqXMQQZ3dfT5aT1sis73KNiZJJ/5GC7FIGP/AGJ1WV
	 idkcIkDiOodDxz5EHynwJ9sWBXeeAyDbhJkQD5MGSAA3EE0HrPNI/UpGoGmfJdC2en
	 QcY/3/5scu5UA==
Message-ID: <sashiko-outbox-265543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: mps2-uart: unregister the UART port on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
References: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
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
Date: Sat, 12 Dec 2026 12:39:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] serial: mps2-uart: unlocked ports_idr access in remove,
  probe, and console
- [Medium] serial: mps2-uart: console re-registration race in
  mps2_serial_remove()
- [Medium] serial: mps2-uart: race between uart_remove_one_port() and
  idr_remove()
--

commit b4d6a45add91a784e15b726251ed6d3ed18acd67
Author: Lingfei Cheng <chenglingfei@foxmail.com>

serial: mps2-uart: unregister the UART port on removal

This commit adds a platform_driver remove callback to mps2-uart that
unregisters the UART port with uart_remove_one_port() and removes its
line number from ports_idr.

> diff --git a/drivers/tty/serial/mps2-uart.c b/drivers/tty/serial/mps2-uar=
t.c
> index fdd4984080e96..40e211a0d8991 100644
> --- a/drivers/tty/serial/mps2-uart.c
> +++ b/drivers/tty/serial/mps2-uart.c
> @@ -608,8 +608,17 @@ static const struct of_device_id mps2_match[] =3D {
>  };
>  #endif
> =20
> +static void mps2_serial_remove(struct platform_device *pdev)
> +{
> +	struct mps2_uart_port *mps_port =3D platform_get_drvdata(pdev);
> +
> +	uart_remove_one_port(&mps2_uart_driver, &mps_port->port);
> +	idr_remove(&ports_idr, mps_port->port.line);
> +}

[Severity: Medium]
Can concurrent calls to mps2_serial_remove() and mps2_serial_probe()
corrupt ports_idr?

Driver core only serializes probe and remove per device via device_lock(),
so two mps2-uart devices can run idr_remove() and idr_alloc() or
idr_alloc_cyclic() on the global ports_idr at the same time.  Because the
IDR helpers take no internal lock, concurrent updates race on node->count
in delete_node() and can corrupt the radix tree or double free a
radix_tree_node.

In addition, mps2_uart_console_write() and mps2_uart_console_setup() call
idr_find(&ports_idr, co->index) without rcu_read_lock().  Under
force_legacy_kthread(), a preempted console write can traverse a
radix_tree_node freed via call_rcu() when idr_remove() shrinks the tree.

Protecting ports_idr mutations with a driver lock (with rcu_read_lock()
around idr_find()), or converting ports_idr to an XArray, would close both
races.

[Severity: Medium]
Is there a console re-registration race between uart_remove_one_port() and
idr_remove()?

When removing the active console port, serial_core_remove_one_port()
unregisters mps2_uart_console and releases port_mutex while mps_port is
still in ports_idr.  A sibling device probing concurrently sees the shared
console unregistered and re-registers it against the dying port:

CPU0 (remove ttyMPS0)              CPU1 (probe ttyMPS1)
mps2_serial_remove()
  uart_remove_one_port()
    unregister_console()
    /* port_mutex released */
                                   mps2_serial_probe()
                                     uart_add_one_port()
                                       uart_configure_port()
                                         register_console()
                                           mps2_uart_console_setup()
                                             idr_find(&ports_idr, 0)
  idr_remove(&ports_idr, 0)
  /* devres frees mps_port */
printk()
  mps2_uart_console_write()
    idr_find(&ports_idr, 0)        <-- NULL pointer dereference

Once idr_remove() completes and devres releases mps_port, the console
remains registered with index 0.  The next printk() enters
mps2_uart_console_write(), which does not check idr_find() for NULL and
dereferences a NULL pointer (or freed memory and unmapped MMIO if the
lookup raced before idr_remove()).

[Severity: Medium]
Could mps2_uart_console_setup() re-enable a dying port before devres
teardown frees it?

Because serial_core_remove_one_port() leaves mps2_uart_console.index
intact, a concurrent register_console() from a sibling probe calls
mps2_uart_console_setup() via try_enable_default_console() or
try_enable_preferred_console().  mps2_uart_console_setup() finds the
port in ports_idr without checking for UPF_DEAD or PORT_UNKNOWN and
re-adds mps2_uart_console to console_list right before idr_remove() and
devres_release_all() free mps_port and unmap its MMIO.

Note that simply moving idr_remove() before uart_remove_one_port() would
instead trigger a NULL pointer dereference in mps2_uart_console_write()
while unregister_console_locked() is still running, so probe/remove
serialization and safe handling of dying ports are needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_07BB8FE7242=
EFF8704B2050C5A2751740305@qq.com?part=3D1
