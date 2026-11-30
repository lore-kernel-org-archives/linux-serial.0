Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056079;
	b=l77v1O9FiZqYplz3yEKz6d2BNDifJUybebbWXi/ICqInNYIyzGddbHj8qE9nKbIMzJGU
	 jbXnlse7tArYcpUw4n2366D1vbqcpFUH4EXeqp+MF8nLbbbJHU+lGqoyjh8aYcrdq2xCd
	 2CY4J+Tz69dtKoyzlZ1XTR1P7YP4s3e7Wxi1NDdhBj+mUzjElKeaJSWFR8wLjdcVu6I9y
	 kAaf3OVR/lqys0m+y0LoMNLrkrZdRVCcdqZklzxSdti/gjN5l7f8s4I2rjBxjDmfxxde5
	 S3ETVmz65Ighqp6l1E3vh1qGXmD8g+ka5SZT0BChoOE+qJ/no/OjTLXgMehLL5iAPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056079;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Iitlsh8azwfDdFdprqhP7kwtckPuXCC/a3L/wY9CwsY=;
	b=KV7cfGQAkMmA0nTdVPh9PAmAgmU1USXijs516CxMWDdjo4VEft+PP1+5LrSC4bkHbut7
	 ZRwHbj5EFaGC3Kr7Jza4M58uCYnqknobipz4OQtLdZGQWr1ydMzws5sKjDVrbvTi6fQJl
	 H76JwuCodhsCd3K1yZrdgFiOjl2OmWBLU+ucznq1IUqkPYKrWyurwMGWOmvYGgwrm5ZIe
	 22weskThtfif6ccWXXLoSKR8BbGr4Xmu53Gl5UaPDjEHLf+SNGZVu9TWti60EyEHnLEV2
	 L+nlB4cLxxT3taT7qh0vdvb9pmiPeniiozUtKKcmncZxM5fkp4Sp94oNljvJFag0IZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0382D606A330;
	Mon, 30 Nov 2026 16:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0382D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=Iitlsh8azwfDdFdprqhP7kwtckPuXCC/a3
	L/wY9CwsY=; b=lGcp+NzRMJDwmZcVVHds7jD98tjMBkeBVYESKZwWn7YAMbE24B
	QuoTQbcAGhT+/bBv4j8spdHojYTt5Ix8hmk9/7f24qUmNSReoUPNzROuWo764fZL
	ylNjXpWvOmGQxwM8w26OByDsQlihV276TzcJI/kmze1g0bNCcihCbLTLg=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.11])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBWfwX9ow1rQ6pqAg--.53205S2;
	Tue, 01 Dec 2026 00:27:43 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH] tty: port: fix hangup of a reopened tty
Date: Tue,  1 Dec 2026 00:27:40 +0800
Message-Id: <20261130162740.5539-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026113039-untangled-headsman-e0cf@gregkh>
References: <20261130141413.10581-1-25031212351@stu.xidian.edu.cn> <2026113039-untangled-headsman-e0cf@gregkh>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BrQMCkBWfwX9ow1rQ6pqAg--.53205S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuF4DWrWftFW5urW3tr13Arb_yoW5Zr1fpa
	y5GFZ8KrWDCFy8KF4kCr15ZayFyanxAa43Gr1kJ347Wry5Kry2kF4I9ayY9w4DKrs3Jryj
	vr4Uua98CasFvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUkl4iDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUND2sNk8wLtgAAsB

On Mon, Nov 30, 2026 at 04:37:43PM +0100, Greg Kroah-Hartman wrote:
> How was this found and tested?  And are you sure this isn't fixed in
> newer kernel releases?  Johan did some work on the hangup path here, so
> verifying if that fixed this or not would be good.
>
> Also note that the pl2303 driver might have different issues than all
> tty drivers due to them being on the usb bus...

It was found by syzkaller with a simulated PL2303 USB device.  The
crash is a KASAN null-ptr-deref in pl2303_dtr_rts() when the device is
disconnected while a blocking open is still sleeping in
tty_port_block_til_ready() (kernel 7.3.6):

  BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave+0x64/0xc0
  Write of size 4 at addr 0000000000000000
  Call Trace:
   pl2303_dtr_rts+0x43/0x140 drivers/usb/serial/pl2303.c:1064
   serial_port_dtr_rts+0x83/0xb0 drivers/usb/serial/usb-serial.c:822
   tty_port_raise_dtr_rts
   tty_port_block_til_ready+0x660/0x9a0 drivers/tty/tty_port.c:569
   tty_port_open+0x190/0x200 drivers/tty/tty_port.c:806
   tty_open+0x37d/0x12f0 drivers/tty/tty_io.c:2112

usb_get_serial_port_data() returns NULL because the port device has
already been unbound; dev_set_drvdata() is cleared by
device_unbind_cleanup() after device_del().

The sequence is: the tty was hung up earlier (e.g. a session leader
exiting) while another process still holds a reference; a blocking
reopen then reuses the tty through tty_reopen() and reactivates the
port, but TTY_HUPPED is only cleared once the open has returned.
disconnect's tty_vhangup() sees TTY_HUPPED and returns without hanging
up the port, so the port stays initialised while device_del() frees the
driver data.  When the blocked open wakes up it re-raises DTR/RTS and
dereferences the NULL private data.

Testing so far: compile-tested only on x86_64; I do not have a runtime
reproducer for the fix.

I checked v7.3.6 (where it was reported), v7.3.7 and tty-next as of
7.4-rc5: the relevant code is unchanged there.  Johan's b48820de8c1a
serialises tty_port_tty_vhangup() against tty_port_hangup(), but it does
not cover the case above where TTY_HUPPED is already set from an earlier
hangup and a reopen reactivates the port.

A v2 crossed with your reply:

  https://lore.kernel.org/r/20261130161204.5003-1-25031212351@stu.xidian.edu.cn

sashiko-bot found problems in v1: forcing the hangup from
tty_port_tty_vhangup() leaves the reopening filp and line discipline
un-hung-up, and can desynchronise port->count for console ports.  Rather
than leave a known-broken patch in your queue, I sent v2 to supersede it;
it clears TTY_HUPPED in tty_reopen() instead, so a racing hangup runs to
completion under a single tty lock hold, and it no longer touches
tty_port_tty_vhangup().

You are right that the crash is in a USB serial driver, but the port data
is freed by usb_serial_disconnect() only after tty_port_tty_vhangup()
returns; the missed hangup is what lets the blocked open call back into
the driver afterwards.  If you would prefer this to be handled in
usb-serial instead, please let me know.

thanks,
YuanZhe

