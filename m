Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465735;
	b=SjHbMW11nwLzdI1TOzrsqLRHP7L7hxXSvyEp7CWF05LSdYKgPMK8faLfkxw7RmLugUj5
	 1MOucUOmwYLOWyK25sqIvUDeUQhPs1wuhzRyrvv/CeLX4ErEdEx6DIby0GiGDKv4VubmE
	 LP2qPqPYEIfRlM6VoMBdj0Pow0K/cEhLhzqS5aY0HgVvUxY81qXaVfySqBWCgoJrFdJEc
	 Dp7JfmBXBRz9T0nDs+0mImZIZVwM8o863IZtav6sTto4tQAn1MvySxRXjyunm+/JLyuUX
	 p06wyYcG1CUfl2XHhWZc9+C+zeKG2B9BB+EyBFu4HzRgPOiApX4CMwH3kBot6Xig3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465735;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=FaWH9m8hBQLkhHKj2F3XNgTrOsmZUZunaxKnAvK6IIo=;
	b=tjWmVzUu5a0eHjAI9TzGF+5jsRPeS0R/nXOX4PqYYz+2UnVubfVsRpnXbdF+05xM9WC9
	 3u/AlghCf0krb7F8PTLWMLiQT8ktEZWlFr866AkD8L7Jqn5v0MdoZhExVyTTcjueEC35j
	 3YcSeGavJ9+VC9ZuAkFw8Rp7ibY6LfP8+lqwS1eSZK6fmAy7wqbQ73VS/nAJNK2FtFehQ
	 /HIKpiQyaJ35Ur4XVgOWX8R6qi16k4fyRyv1Sr/KI9P///p/g0cYVJXbZIs7P01R+Bn3d
	 m/6HIzpvMoT2Cs7QjGmnEnnyOXrCNLY75dipkA/dBfp2u0q0kRm/yAEQrvfwjHTcNXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXEzjSxL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57CA606A682;
	Mon, 28 Dec 2026 13:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXEzjSxL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC631F000DA;
	Mon, 28 Dec 2026 13:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798465734;
	bh=FaWH9m8hBQLkhHKj2F3XNgTrOsmZUZunaxKnAvK6IIo=;
	h=Date:From:To:Cc:Subject;
	b=uXEzjSxL3L4NSPVNzdU1lqr6BuSaUTu6V1ZioYMlqHIoVYKLuvh23lm1Oyxrq92oN
	 qYPTJ0uIgJqnXbAOAsllhKpXKVrfaPHYuvCmMw9dEYdKox7wZri9msUUrUvId/OYM8
	 ENlkEB7eD75KYBmeNz2UavfiguPhzb9ohrvFj1kY=
Date: Mon, 28 Dec 2026 14:49:28 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jiri Slaby <jslaby@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [GIT PULL] TTY/Serial driver changes for 7.5-rc1
Message-ID: <azJo6H6vYmw1nzN2@kroah.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tags/tty-7.5-rc1

for you to fetch changes up to c8b3ebc879ac946457c9c316eec02c249f79c07d:

  serial: 8250_dw: configure RX trigger thresholds for Octeon (2026-12-17 20:27:36 +0100)

----------------------------------------------------------------
TTY/Serial driver changes for 7.5-rc1

Here is the big set of tty and serial driver changes for 7.5-rc1.
Included in here is:
  - kiocb work on the tty layer by Jens to get rid of some old
    O_NONBLOCK restrictions that we have had.  Included in here are
    tests for one of the first major changes we have had to the tty
    layer in years.  Seems to be holding up under testing so far.
  - locking reworking in the tty core and many drivers by Jiri, driven
    by the static analysis tools that are digging deeper into our
    callpaths, always a good thing
  - many tiny bugfixes found by Sashiko and flushed out by Lee Jones.
  - James Hilliard's relentless use of LLM tools, while annoying and a
    pain to dig out from the reviewer side, due to the many different
    changes all floating around at once, produced some very good fixes
    and cleanups for the 8250 drivers that are included here.  Hopefully
    more will be coming from them in future kernels, and they learn to
    make patch series simpler to apply :)
  - Hugo's relentless work to fix up the crazy baud rate handling that
    we still seem to have in the serial core and some drivers.
    Hopefully one day all of this will finally be resolved, but given
    the fact that people are still coming up with new UART designs, odds
    are it will never actually end...
  - Johan fixed up even more tty hangup bugs that we have always seemed
    to have, but always had a hard time to reproduce.
  - rust serdev bindings finally landed from Markus, after a zillion
    different tries.  Even then it caused some merge conflicts that I'll
    discuss below...
  - lots and lots of other smaller sets of tty and serial driver updates
    and fixes all over the drivers/tty/ and device tree directories.

All of these have been in linux-next for a while, with some merge
conflicts in a few places, that I'll respond in a followup message for
how to handle.  After the merge conflicts are resolved, no runtime
issues have been reported.

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

----------------------------------------------------------------
Alexander Letuchiy (1):
      dt-bindings: serial: mediatek,uart: Add compatible for MT6895

Alexey Charkov (6):
      serial: core: Add uart_console_port()
      serial: core: Allocate a free line for UART_LINE_AUTO ports
      serial: vt8500: Look up console ports with uart_console_port()
      serial: vt8500: Drop the port index bitmap
      serial: vt8500: Use devm_clk_get_enabled()
      serial: vt8500: Handle uart_add_one_port() failure

AngeloGioacchino Del Regno (1):
      dt-bindings: serial: mediatek,uart: Add compatible for MT8196

Anubhav Gupta (1):
      serial: 8250: always disable IRQ during UART_BUG_TXEN startup test

Arina Kharlamova (6):
      serial: owl: Disable the clock when uart_add_one_port() fails
      serial: uartlite: Undo clock and runtime PM setup on probe failure
      serial: uartlite: Disable the clock after the port is removed
      serial: pic32_uart: do not free an IRQ that failed to be requested
      serial: pic32_uart: do not disable the clock in remove
      serial: pic32_uart: unmap the registers in release_port

Arnd Bergmann (2):
      serial: 8250: remove hub6 multiport support
      serial: 8250: remove obsolete PORT_RSA support

Au Dang (2):
      serial: sh-sci: Skip TDxE clear when hardware clears it automatically
      serial: sh-sci: Toggle TE when restoring SCSCR in console write on SCI

Austin Schlegel (3):
      serial: tegra: fix RX DMA descriptor use-after-free
      serial: tegra: fix TX DMA descriptor use-after-free
      serial: tegra: ignore stale DMA completion callbacks

Biju Das (2):
      serial: sh-sci: Drop TE disable at end of transmission on SCI
      serial: sh-sci: Keep TX enabled on TEI while data is pending

Binbin Zhou (2):
      dt-bindings: serial: 8250: Document Loongson-2K3000 UART compatible
      serial: 8250_loongson: Add Loongson-2K3000 UART support

Birk Skyum (1):
      serial: qcom-geni: Set the serial engine up again after hibernation

Bramuel Barack (8):
      serial: 8250_pci1xxxx: remove unused linux/circ_buf.h include
      serial: ip22zilog: remove unused linux/circ_buf.h include
      serial: pxa: remove unused linux/circ_buf.h include
      serial: sdio_uart: remove unused linux/circ_buf.h include
      serial: sunhv: remove unused linux/circ_buf.h include
      serial: sunsab: remove unused linux/circ_buf.h include
      serial: sunsu: remove unused linux/circ_buf.h include
      serial: sunzilog: remove unused linux/circ_buf.h include

Bramwel Barack (1):
      tty: serial: mvebu-uart: use device_get_match_data()

Breno Leitao (1):
      serial: amba-pl011: touch the watchdogs in write_atomic()

Changyul Lee (1):
      serial: mps2-uart: Remove the ports_idr entry when probe fails

Charlie Jenkins (1):
      tty: serial: samsung: Use clk_is_match() in set_termios()

Cheng Yongkang (1):
      tty: n_hdlc: fix duplicated prefix on partial writes

Christian Brauner (1):
      tty: don't spin in set_termios() when a signal is pending

ChunAn Wu (3):
      serdev: handle devices without an ACPI or device tree node
      platform/x86: dell-uart-backlight: Bind through normal serdev matching
      platform/x86: lenovo-yoga-tab2-pro-1380-fastcharger: Bind through normal serdev matching

Cunhao Lu (1):
      dt-bindings: serial: snps-dw-apb-uart: Add RK3572

Daan De Meyer (2):
      tty: n_tty: don't fail IOCB_NOWAIT writes on signals
      selftests/tty: test that io_uring doesn't sleep on a pty

Dan Carpenter (1):
      serial: amba-pl011: Fix divide by zero in pl011_console_get_options()

Daniel Palmer (2):
      dt-bindings: serial: snps-dw-apb-uart: Add MStar MSC313
      serial: 8250_dw: Add MStar MSC313 quirk

Danish Khateeb (1):
      selftests/tty: tiocsti: expect the privileged parent to succeed

Diogo Ivo (4):
      serial: rsci: Enable transmit end interrupt in rsci_stop_tx()
      serial: sh-sci: Do not kick TX from sci_er_interrupt() on RSCI
      serial: rsci: Simplify rsci_transmit_chars()
      serial: rsci: Clear TDRE once per TX FIFO refill

Dmitry Baryshkov (2):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

Emanuele Ghidoli (1):
      serial: qcom-geni: allow the console on any serial alias

FUJITA Tomonori (1):
      rust: serdev: use Delta<Jiffy> for timeouts

Frank Li (4):
      tty: serial: amba-pl011: use dmaengine accessor API functions
      tty: serial: pch_uart: replace chan->device->dev with dmaengine_get_provider_device()
      tty: serial: 8250: replace chan->device->dev with dmaengine_get_provider_device()
      tty: serial: use dmaengine_desc_set_callback()

Geert Uytterhoeven (1):
      coccinelle: of_table: Update Keywords for SPI device ID tables

Greg Kroah-Hartman (2):
      Merge tag 'kbuild-mod-devicetable-deprecation-cont-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/kbuild/linux into tty-next
      Merge tag 'v7.4-rc7' into tty-next

Hugo Villeneuve (7):
      serial: icom: fix off-by-one in baud rate table lookup
      serial: core: fix division by zero if old termios is present but has invalid rate
      serial: core: clip out-of-range baud rate to min/max, not min+1/max-1
      serial: core: always return in-range baud rate even in case of failure
      serial: core: avoid redundant baud assignment without any UPF_SPD_* flags
      serial: core: refactor uart_get_baud_rate() for readability
      serial: max310x: simplify clock management with devm_clk_get_optional_enabled()

Hyunjung Ko (1):
      serial: pic32_uart: don't enable clock with interrupts disabled

Ian Rogers (2):
      pps: clients: ldisc: Fix uninitialized info.echo in pps_tty_open()
      tty: sysrq: Fix missing SYSRQ_ENABLE_DUMP mask on 'q' and 'd' keys

James Hilliard (27):
      serial: 8250_dw: preserve BUSY-safe fractional divisor programming
      serial: 8250: stop at the first unused RX trigger entry
      serial: 8250_dw: allow port setup to report errors
      serial: 8250_mxpcie: bound the RX trigger by the hardware FIFO size
      serial: 8250: clear divisor callbacks when removing a port
      serial: 8250: replace both divisor callbacks on registration
      serial: 8250: clear RX trigger callbacks when removing a port
      serial: 8250: replace both RX trigger callbacks on registration
      serial: 8250_mid: lock RX DMA timeout flushing
      serial: 8250: account for partial receive DMA delivery to TTY
      serial: 8250: check DMA channel configuration errors
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block
      serial: 8250_omap: let serial core shut down the port on removal
      serial: 8250: ignore stale RS-485 timer expiries
      serial: 8250_dw: select port setup through platform data
      serial: 8250: widen RX trigger byte counts to 16 bits
      serial: 8250: share the RX trigger conversion helper
      serial: 8250: expose RX trigger controls for custom callbacks
      serial: 8250_dw: derive RX trigger thresholds from the FIFO depth
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner H616
      serial: 8250_dw: configure the Allwinner H616 UART
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner A523
      serial: 8250_dw: discover Allwinner A523 FIFO depths through FCC
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
      serial: 8250_dw: configure the Allwinner D1 UARTs
      serial: 8250_dw: configure RX trigger thresholds for Octeon

James Lee (1):
      tty: Correct tty_operations @remove description

Jens Axboe (4):
      tty: pass the kiocb to the line discipline read and write ops
      tty: turn the line discipline read op into a read_iter
      tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write
      tty: set FMODE_NOWAIT on tty files

Jiayi Zhang (3):
      vt: drop console_lock before calling __do_SAK() in vc_SAK()
      vt: keyboard: take a tty reference in fn_hold()
      vt: let the console port hold a reference to its tty

Jiri Slaby (SUSE) (31):
      tty: amiserial: do not start up a hung up port in set_serial_info()
      tty: speakup: release the tty if opening it fails
      tty: tty_mutex: drop unneeded includes
      tty: speakup: do not call tty_ldisc_flush() in spk_ttyio_release()
      tty: amiserial: eliminate tty_lock()
      tty: introduce and use tty_close()
      tty: vt_ioctl: use list_for_each_entry()
      tty: introduce and use tty_kopen_finish()
      tty: rename tty_lock() & co. to tty_lock_ref() & co.
      tty: introduce tty_lock() & co. without a reference, add a guard
      tty: use tty_lock() where no reference is needed
      tty: make tty_lock_ref() & co. private, drop tty_lock_interruptible_ref()
      tty: introduce tty_current guard
      tty: serdev: use guard()s in ttyport_open()
      apparmor: use guard()s in revalidate_tty()
      selinux: use guard()s in flush_unauthorized_files()
      tty: audit: use guard()s
      tty: hvc: use guard()s
      tty: tty_buffer: use guard()s
      tty: tty_io: use guard()s
      tty: tty_io: use guard() in tty_kopen()
      tty: tty_io: simplify __tty_fasync()
      tty: tty_jobctrl: use guard()s
      tty: tty_ldisc: use guard()s
      tty: vt_ioctl: use guard()s
      serial: 8250: use guard()s in do_serial8250_{get,set}_rxtrig()
      serial: 8250_pci1xxxx: use guard()s
      serial: kgdboc: use guard()s
      serial: lantiq: use guard()s
      serial: txx9: use guard()s
      s390/fs3270: Use guard()s

Joas Antonio dos Santos (1):
      serial: 8250: fix use-after-free of IRQ action name on port removal

Johan Hovold (4):
      tty: n_hdlc: fix missing write() hangup check
      tty: n_hdlc: fix read() hangup race
      tty: n_hdlc: fix read() hangup check
      serial: core: fix use-after-free after driver module unload

Josef Bacik (1):
      serial: 8250: don't report a wakeup to a closed tty

Joshua Crofts (5):
      serial: 8250_omap: remove redunant pm_runtime_dont_use_autosuspend() calls
      serial: fsl_lpuart: remove redundant pm_runtime_dont_use_autosuspend() calls
      serial: xilinx_uartps: remove redundant pm_runtime_dont_use_autosuspend() calls
      serial: port: remove redundant pm_runtime_dont_use_autosuspend() calls
      serial: uartlite: remove redundant pm_runtime_dont_use_autosuspend() calls

Joshua Rogers (1):
      serial: 8250: pericom: validate port offset against BAR length

Kohei Otsuka (2):
      dt-bindings: serial: 8250: add Microchip Core16550
      serial: 8250_of: add Microchip Core16550

Kryštof Černý (1):
      dt-bindings: serial: Move rs485.yaml reference to serial.yaml

Lee Jones (10):
      serial: ma35d1: Validate serial alias index in ma35d1serial_probe()
      serial: ma35d1: Set and validate uartclk for port 0 in probe
      serial: ma35d1: Hold port lock across IRQ handler and fix sysrq
      serial: ma35d1: Remove __init from ma35d1serial_console_setup()
      serial: 8250: Clear uart->gpios on unregister and registration failure
      serial: arc_uart: Implement remove callback and clear membase on failure
      serial: arc_uart: Avoid storing ERR_PTR in port->membase
      serial: 8250: Hold hash_mutex across serial_link_irq_chain()
      serial: fsl_lpuart: Serialise lpuart_ports[] lifetime across probe and remove
      serial: 8250: Annotate hash_mutex helpers with __must_hold()

Long Zhao (2):
      dt-bindings: serial: snps-dw-apb-uart: add ambarella,cv75-uart
      serial: 8250_dw: add Ambarella CV75 quirks

Louis-Alexis Eyraud (1):
      dt-bindings: serial: mediatek,uart: Add compatible for MT8189 SoC

Markus Probst (4):
      tty: serdev: Add mutex lock
      tty: serdev: Export functions to pause receive_buf callback calls
      rust: serdev: Replace `active` mutex with receive pause
      rust: serdev: Simplify callbacks

Michael Glembotzki (1):
      serial: imx: disable TX interrupts when already stopped

Michael McAllister (1):
      serial: qcom-geni: Set UPSTAT_AUTOCTS for hardware flow control

Nicolai Buchwitz (3):
      serial: amba-pl011: end an RS485 transmission when TX is flushed
      serial: amba-pl011: finish a transmission still running when RS485 is enabled
      serial: amba-pl011: keep RS485 transmission running on reconfiguration

Nicolas Pitre (3):
      vt: don't make VS16 widening depend on earlier screen contents
      vt: add DEC private mode 2027 to control VS16 widening
      vt: add DECRQM support to report mode states

Nicolas Schier (1):
      Move struct cpu_feature to a <linux/device-id/cpu_feature.h>

Olivier Louvignes (1):
      dt-bindings: serial: ingenic: Add the X1600

Otavio Salvador (1):
      serial: imx: keep the CPU out of deep idle while an RS485 port is open

Patrick Fischer (2):
      serial: tegra: Fix overflow in tegra_get_tolerance_rate()
      serial: tegra: Fix overflow in tegra_check_rate_in_range()

Pengpeng Hou (2):
      serial: pch_uart: allow DMA channel lookup with modular PCH DMA
      hvc_vio: fix CONFIG_HVC_OLD_HVSI ifdef guards

Phil Rosenthal (1):
      serial: core: Shut down a suspended port on removal

Rob Herring (Arm) (1):
      dt-bindings: serial: 8250: Allow unconnected interrupts

Rosen Penev (1):
      serial: arc_uart: Use platform IRQ helper

Rui Cao (1):
      dt-bindings: serial: mediatek,uart: Add MT6833

Rui Wang (1):
      serial: 8250_dw: Handle fractional divisor rounding carry

Samarth Narang (1):
      tty: serial: samsung: use dmaengine_terminate_sync() in release_dma

Sasha Levin (2):
      s390/pkey: Include <linux/device-id/ap.h> for struct ap_device_id
      Fix build failure after merge of the tty tree

Sebastian Alba (2):
      serial: sifive: fix NULL pointer dereference in probe IRQ window
      serial: sifive: avoid division by zero in the clock notifier

Sherry Sun (5):
      tty: serial: fsl_lpuart: fix the RTSWATER field mask
      tty: serial: lpuart: deassert RTS while reconfiguring in set_termios()
      tty: serial: lpuart: disable hardware flow control in lpuart32_startup()
      tty: serial: core: fix synchronous external abort in uart_tiocmget() for runtime-suspended ports
      tty: serial: lpuart: Add port lock for registers read in lpuart32_set_termios()

Shubhrajyoti Datta (1):
      serial: xilinx_uartps: fix runtime PM race during probe

Tapio Reijonen (3):
      serial: max310x: do not advance the TX fifo past a flush
      serial: max310x: re-check the TX queue before the after-send hold
      serial: max310x: release RTS when a flush leaves nothing to send

Thorsten Blum (1):
      tty: use isdigit() in tty_find_polling_driver()

Uwe Kleine-König (3):
      serial: sc16is7xx: Drop usage of <linux/mod_devicetable.h>
      serial: sc16is7xx: Drop unneeded __maybe_unused
      serial: Drop __maybe_unused for device_id array

Uwe Kleine-König (The Capable Hub) (2):
      devicetable-offsets: Include the needed device-id headers instead of the catch-all
      file2alias: Include the needed device-id headers instead of the catch-all

Xiangwu Lai (1):
      serial: sc16is7xx: Fix clock leak on invalid clock frequency

Yadu M G (1):
      dt-bindings: serial: Add compatible for Qualcomm Seca SA8787P SoC

Yige Jiang (1):
      tty: serial: fsl_lpuart: avoid releasing DMA channels twice

Zhan Xusheng (1):
      tty: sysrq: clear the old reset sequence when reset_seq changes

Zhenwen Liang (1):
      serial: core: take the port lock when setting DTR in uart_set_options()

liutong (1):
      serial: earlycon: bail out on zero progress in SBI DBCN write

 Documentation/admin-guide/kernel-parameters.txt    |  10 +
 Documentation/devicetree/bindings/serial/8250.yaml |   3 +-
 .../devicetree/bindings/serial/8250_omap.yaml      |   1 -
 .../bindings/serial/atmel,at91-usart.yaml          |   1 -
 .../devicetree/bindings/serial/cdns,uart.yaml      |   1 -
 .../devicetree/bindings/serial/fsl-imx-uart.yaml   |   1 -
 .../devicetree/bindings/serial/fsl-lpuart.yaml     |   1 -
 .../devicetree/bindings/serial/ingenic,uart.yaml   |   3 +
 .../devicetree/bindings/serial/maxim,max310x.yaml  |   2 -
 .../devicetree/bindings/serial/mediatek,uart.yaml  |   4 +
 .../devicetree/bindings/serial/nxp,sc16is7xx.yaml  |   1 -
 .../bindings/serial/qcom,sa8255p-geni-uart.yaml    |   8 +-
 .../devicetree/bindings/serial/serial.yaml         |   2 +
 .../bindings/serial/snps-dw-apb-uart.yaml          |   7 +-
 .../devicetree/bindings/serial/st,stm32-uart.yaml  |   1 -
 MAINTAINERS                                        |   1 +
 arch/loongarch/kvm/main.c                          |   2 +-
 drivers/accessibility/speakup/spk_ttyio.c          |  25 +-
 drivers/bluetooth/hci_ldisc.c                      |   7 +-
 drivers/input/serio/serport.c                      |  10 +-
 drivers/net/ppp/ppp_async.c                        |   6 +-
 drivers/net/ppp/ppp_synctty.c                      |   5 +-
 drivers/pinctrl/qcom/pinctrl-msm.c                 |  63 +++-
 drivers/platform/x86/dell/dell-uart-backlight.c    |  18 +-
 .../x86/lenovo/yoga-tab2-pro-1380-fastcharger.c    |  25 +-
 drivers/platform/x86/x86-android-tablets/core.c    |   2 +-
 drivers/power/sequencing/pwrseq-pcie-m2.c          |   2 +-
 drivers/pps/clients/pps-ldisc.c                    |  12 +-
 drivers/s390/char/fs3270.c                         |  60 ++--
 drivers/s390/crypto/pkey_cca.c                     |   1 +
 drivers/s390/crypto/pkey_ep11.c                    |   1 +
 drivers/tty/amiserial.c                            | 103 +++---
 drivers/tty/hvc/hvc_console.c                      | 188 +++++------
 drivers/tty/hvc/hvc_vio.c                          |   4 +-
 drivers/tty/n_gsm.c                                |  15 +-
 drivers/tty/n_hdlc.c                               |  85 +++--
 drivers/tty/n_null.c                               |   6 +-
 drivers/tty/n_tty.c                                | 258 +++++++++------
 drivers/tty/pty.c                                  |   5 +-
 drivers/tty/serdev/core.c                          | 118 ++++++-
 drivers/tty/serdev/serdev-ttyport.c                |  96 ++++--
 drivers/tty/serial/8250/8250.h                     |  36 +--
 drivers/tty/serial/8250/8250_core.c                |  48 +--
 drivers/tty/serial/8250/8250_dma.c                 |  33 +-
 drivers/tty/serial/8250/8250_dw.c                  | 204 ++++++++++--
 drivers/tty/serial/8250/8250_dwlib.c               | 158 +++++++++-
 drivers/tty/serial/8250/8250_dwlib.h               |   6 +-
 drivers/tty/serial/8250/8250_hub6.c                |  60 ----
 drivers/tty/serial/8250/8250_loongson.c            |   7 +
 drivers/tty/serial/8250/8250_lpss.c                |   6 +-
 drivers/tty/serial/8250/8250_mid.c                 |   8 +-
 drivers/tty/serial/8250/8250_mtk.c                 |   3 +-
 drivers/tty/serial/8250/8250_mxpcie.c              |   5 +-
 drivers/tty/serial/8250/8250_of.c                  |  12 +
 drivers/tty/serial/8250/8250_omap.c                |  13 +-
 drivers/tty/serial/8250/8250_pci1xxxx.c            |  27 +-
 drivers/tty/serial/8250/8250_pericom.c             |   3 +
 drivers/tty/serial/8250/8250_platform.c            |  15 +-
 drivers/tty/serial/8250/8250_port.c                | 144 ++++-----
 drivers/tty/serial/8250/8250_rsa.c                 | 209 -------------
 drivers/tty/serial/8250/8250_tegra.c               |   2 +-
 drivers/tty/serial/8250/Kconfig                    |  26 +-
 drivers/tty/serial/8250/Makefile                   |   2 -
 drivers/tty/serial/Kconfig                         |   4 +-
 drivers/tty/serial/amba-pl011.c                    |  97 +++++-
 drivers/tty/serial/arc_uart.c                      |  36 ++-
 drivers/tty/serial/atmel_serial.c                  |   8 +-
 drivers/tty/serial/clps711x.c                      |   2 +-
 drivers/tty/serial/earlycon-riscv-sbi.c            |   2 +-
 drivers/tty/serial/fsl_lpuart.c                    | 112 ++++---
 drivers/tty/serial/icom.c                          |   2 +-
 drivers/tty/serial/imx.c                           |  45 ++-
 drivers/tty/serial/ip22zilog.c                     |   1 -
 drivers/tty/serial/kgdboc.c                        |  29 +-
 drivers/tty/serial/lantiq.c                        | 132 ++++----
 drivers/tty/serial/ma35d1_serial.c                 |  33 +-
 drivers/tty/serial/max310x.c                       | 101 ++++--
 drivers/tty/serial/mpc52xx_uart.c                  |   3 +-
 drivers/tty/serial/mps2-uart.c                     |   8 +-
 drivers/tty/serial/msm_serial.c                    |   6 +-
 drivers/tty/serial/mvebu-uart.c                    |  11 +-
 drivers/tty/serial/mxs-auart.c                     |   6 +-
 drivers/tty/serial/owl-uart.c                      |   4 +-
 drivers/tty/serial/pch_uart.c                      |  12 +-
 drivers/tty/serial/pic32_uart.c                    |  18 +-
 drivers/tty/serial/pxa.c                           |   1 -
 drivers/tty/serial/qcom_geni_serial.c              |  62 +++-
 drivers/tty/serial/rsci.c                          |  37 +--
 drivers/tty/serial/sa1100.c                        |   2 -
 drivers/tty/serial/samsung_tty.c                   |  17 +-
 drivers/tty/serial/sc16is7xx.c                     |  20 +-
 drivers/tty/serial/sc16is7xx.h                     |   2 +-
 drivers/tty/serial/sdio_uart.c                     |   1 -
 drivers/tty/serial/serial-tegra.c                  |  71 ++++-
 drivers/tty/serial/serial_core.c                   | 242 ++++++++++-----
 drivers/tty/serial/serial_port.c                   |   1 -
 drivers/tty/serial/serial_txx9.c                   |  45 +--
 drivers/tty/serial/sh-sci-common.h                 |   4 +
 drivers/tty/serial/sh-sci.c                        |  84 +++--
 drivers/tty/serial/sifive.c                        |  32 +-
 drivers/tty/serial/sprd_serial.c                   |   3 +-
 drivers/tty/serial/stm32-usart.c                   |   6 +-
 drivers/tty/serial/sunhv.c                         |   1 -
 drivers/tty/serial/sunsab.c                        |   1 -
 drivers/tty/serial/sunsu.c                         | 102 ------
 drivers/tty/serial/sunzilog.c                      |   1 -
 drivers/tty/serial/uartlite.c                      |  14 +-
 drivers/tty/serial/vt8500_serial.c                 |  89 ++----
 drivers/tty/serial/xilinx_uartps.c                 |   8 +-
 drivers/tty/sysrq.c                                |   7 +
 drivers/tty/tty.h                                  |  26 ++
 drivers/tty/tty_audit.c                            |   7 +-
 drivers/tty/tty_buffer.c                           |  25 +-
 drivers/tty/tty_io.c                               | 345 +++++++++++----------
 drivers/tty/tty_ioctl.c                            |   5 +-
 drivers/tty/tty_jobctrl.c                          | 183 +++++------
 drivers/tty/tty_ldisc.c                            |  38 +--
 drivers/tty/tty_mutex.c                            |  48 ++-
 drivers/tty/vt/keyboard.c                          |  10 +-
 drivers/tty/vt/vt.c                                | 121 +++++++-
 drivers/tty/vt/vt_ioctl.c                          |  75 ++---
 include/linux/console_struct.h                     |   1 +
 include/linux/cpufeature.h                         |   3 +-
 include/linux/device-id/cpu_feature.h              |  23 ++
 include/linux/device-id/serdev.h                   |  19 ++
 include/linux/mod_devicetable.h                    |  15 +-
 include/linux/serdev.h                             |  19 +-
 include/linux/serial_8250.h                        |   2 -
 include/linux/serial_core.h                        |   9 +-
 include/linux/tty.h                                |  35 ++-
 include/linux/tty_driver.h                         |   2 +-
 include/linux/tty_ldisc.h                          |  16 +-
 include/uapi/linux/serial_reg.h                    |  51 ---
 net/nfc/nci/uart.c                                 |   7 +-
 rust/kernel/serdev.rs                              | 217 +++++--------
 scripts/coccinelle/misc/of_table.cocci             |  16 +-
 scripts/mod/devicetable-offsets.c                  |  64 +++-
 scripts/mod/file2alias.c                           |  67 +++-
 security/apparmor/file.c                           |  19 +-
 security/selinux/hooks.c                           |  41 +--
 tools/testing/selftests/tty/.gitignore             |   1 +
 tools/testing/selftests/tty/Makefile               |   4 +-
 tools/testing/selftests/tty/config                 |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c    | 296 ++++++++++++++++++
 tools/testing/selftests/tty/tty_tiocsti_test.c     |  17 +-
 145 files changed, 3226 insertions(+), 2318 deletions(-)
 delete mode 100644 drivers/tty/serial/8250/8250_hub6.c
 delete mode 100644 drivers/tty/serial/8250/8250_rsa.c
 create mode 100644 include/linux/device-id/cpu_feature.h
 create mode 100644 include/linux/device-id/serdev.h
 create mode 100644 tools/testing/selftests/tty/tty_io_uring_test.c
