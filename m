Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465905;
	b=dGLuihmGi6h65mEJiQO+iuzIGOpVuc7rNS4+AOXw2Xk4KisxMEp/q2z7p++y+uQuYtXj
	 Y6iKnHFGy5HHlO0iblnsny9Xiqp7HcH+nA7lf7cJrSn7tLWOv321y/OOPgmsyIwBlikgs
	 jTCQiHdQU0h7Cs0EUxk5jLHZXHNNh8uJq4FylPHIzuuRwEBud7AGgkY4HJhpONoEDMrJm
	 dyTaShO0wriJ/HRL/HlPWnFFQp/fH6FvJU+lpJeskylkcN+b5ZpGseMMMEVlty85edj/L
	 RV8eeMfKk0wuEg+8wUB0ky8JGCzonONbkj+vAVf/GWS2WAYBEjwXooBI0Pz9bvbY66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LTcTgUiW0DW6rUiTGitSPV/3O++q2VhmAY7qGe3M34o=;
	b=peFF9ypAFuJCh0uBIibuQtLmejwEwva25XMcCktlKNwNF6eJA7zmn7YSrysAoD5QX+kl
	 amoIK6clFThugyypRUqP0lbcLyun1o86XkR2uou8zTnifmSmDbQTFXMnRLcomoOgWfj5b
	 WljBYY1XZBoJGTXE1eyz3+iYjuPugL7cL5waTzAdULihZ24mgvXZjGDbxvB+8LYFuKp/J
	 UnDMKaumslwCo0P8Z80dq+PgD7KqWlvICsUEl+Zehdej4VgVWAd8ZjNY0SntfsIwrmbI9
	 StJbVGWH/DBNcLH1qkCl2e3bbVNjFlVuxOOwsmjCpXO4wpN7T12mSEvLQJ0M23XOnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PpQpdjcr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E10606A683;
	Mon, 28 Dec 2026 13:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PpQpdjcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B490B1F000DA;
	Mon, 28 Dec 2026 13:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798465905;
	bh=LTcTgUiW0DW6rUiTGitSPV/3O++q2VhmAY7qGe3M34o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PpQpdjcroVZWbUaPFNMuibyCbGxGD0gRBW0yAiExYaiTwJC06UdCzxhFY17dtWsYI
	 bqDgpuuUeAUW3lLa4McGtQDGrcpD3cTU+q/jdzWfxfEbh/D/opKuW7ddkSOEwb89cM
	 9IviiSkLeD7ysTsiI3xhNX3Ro01CymkvX6P/jdUM=
Date: Mon, 28 Dec 2026 14:52:18 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jiri Slaby <jslaby@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [GIT PULL] TTY/Serial driver changes for 7.5-rc1
Message-ID: <2026122830-visitor-starry-5659@gregkh>
References: <azJo6H6vYmw1nzN2@kroah.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azJo6H6vYmw1nzN2@kroah.com>

On Mon, Dec 28, 2026 at 02:49:28PM +0100, Greg KH wrote:
> All of these have been in linux-next for a while, with some merge
> conflicts in a few places, that I'll respond in a followup message for
> how to handle.  After the merge conflicts are resolved, no runtime
> issues have been reported.

The threads on linux-next for how to resolve these are:
  - this one for the driver-core / rust tree conflict, which is tricky:
	https://lore.kernel.org/r/axwLU9vcC7BlIzTi@sirena.org.uk

  - this merge conflict with the arm-soc tree, which is pretty
    simple:
	https://lore.kernel.org/r/aylIMzplztMBRAQx@sirena.org.uk

The full merge resolution is below, for you to compare against in your
tree.  I can also provide a merge point for it if you want to make it
simpler.

thanks,

greg k-h


diff --cc Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 532392dd54cf,1e41fb8d359e..000000000000
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@@ -60,7 -59,10 +59,11 @@@ properties
            - const: renesas,rzn1-uart
        - items:
            - enum:
+               - allwinner,sun20i-d1-uart
+               - allwinner,sun50i-h616-uart
+               - allwinner,sun55i-a523-uart
 +              - allwinner,sun60i-a733-uart
+               - ambarella,cv75-uart
                - anlogic,dr1v90-uart
                - brcm,bcm11351-dw-apb-uart
                - brcm,bcm21664-dw-apb-uart
diff --cc rust/kernel/serdev.rs
index fd998b68b74f,0cd10dedd171..000000000000
--- a/rust/kernel/serdev.rs
+++ b/rust/kernel/serdev.rs
@@@ -209,6 -172,24 +172,11 @@@ impl<T: Driver> Adapter<T> 
          })
      }
  
+     extern "C" fn remove_callback(sdev: *mut bindings::serdev_device) {
 -        // SAFETY: The serial device bus only ever calls the remove callback with a valid pointer
 -        // to a `struct serdev_device`.
 -        //
 -        // INVARIANT: `sdev` is valid for the duration of `remove_callback()`.
 -        let sdev = unsafe { &*sdev.cast::<Device<device::CoreInternal<'_>>>() };
 -
 -        // SAFETY: `remove_callback` is only ever called after a successful call to
 -        // `probe_callback`, hence it's guaranteed that `Device::set_drvdata()` has been called
 -        // and stored a `Pin<KBox<PrivateData<'_, T>>>`.
 -        let private_data = unsafe { sdev.as_ref().drvdata_borrow::<PrivateData<'_, T>>() };
 -
 -        T::unbind(sdev, private_data.driver_data());
 -
 -        // SAFETY: `sdev.as_raw()` is guaranteed to be a valid pointer to `serdev_device`.
 -        unsafe { bindings::serdev_device_pause_rx(sdev.as_raw()) };
++        // SAFETY: `sdev` is guaranteed to be a valid pointer to `serdev_device`.
++        unsafe { bindings::serdev_device_pause_rx(sdev) };
+     }
+ 
      extern "C" fn receive_buf_callback(
          sdev: *mut bindings::serdev_device,
          buf: *const u8,
