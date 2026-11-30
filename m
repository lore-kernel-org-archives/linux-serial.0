Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062246;
	b=JZNcOLObCmyYXbK2MPmZSJVzwKE41a30Du31UtF52imNImAWWYEzHxfp3k6pR4vaF+Gv
	 VA4uOWO1Jlt1GkbaXbm7mksb5VRhn5ogXi2ei087wc2MFwYsr8UES6MWvmGyREbqrGOw4
	 l0l0U2lvnlNeCfxqqL6MK0zDvZiUrOYtPx+QxRpkwoQM1z+50JL2nycB7Py+g0+T/9+Md
	 WRyA7Q8KhU+MmhCKXLb5EIhoL10JhRW3F8J7t9+yai4GXOBG2PDnyajQAuhf1O55bluQu
	 jSTod+cVPM5NnY47mXnOWtZiVlBBlJJC4dFHLb2DgG6Efnb5Horl+YNKFmUGFCAi/5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
	b=hTbFPdwTNuiVGyKxdQaeSM83ZNUMUNoZzSJm/ZYeZ7tvoDGGcF8ozCJeY7H860+2ZY45
	 oiZUG2x7Q3Jhh0C0nYhaSiJvqBk2BKZ1q9PD9QaGz6i/4blbI7qw+2dro5QKMoKcnqe/0
	 I6DEveMZuPcz013zlNuux/dqVLLwknq+LDV9lQv8RxE9L0bxmb8wCwbT+RKlZI3218EH+
	 sjx85EcNbLLY6mcdTOXQF8lgFAU7Dn1ogGsWsPY5jCvTcT9Uu2AvjXc5z+Mrpf3l8MzwY
	 NsCl3BzFxWYRxV8oWQn2XoR+1II11rYPCfR9qpntySQ21n8/Y21oylnOo7mChqtSgXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki0figd8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99785606A32A
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 18:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99785606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki0figd8
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso5954787137.2
        for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 10:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062244; cv=none;
        d=google.com; s=arc-20260327;
        b=IzjKbuquEtUHKu4vuk1GoxhATITpRPA6ex9kSA/5VN80b9lNm7RCeHAL1K4DpbiBmv
         NTebRSxeXv8ZyeCObwunilED/IYRibMSUSm0mHlRpnIz6Rg0+4Hw0Fd5ljWYa6gHB+3v
         DIqm/2vlb24IQ9fpuJrr1UNMMSK830Drw+LqfYNDlxgWKTvfAhlvjbx+KXxUfku2Ub2m
         kNMlWztoyx7Y10LQtAele6VQZXZap07/sKpHMwlY7zoH86FMz9suHdxdplLsizfMGFlW
         MphNuJLvLxAHZDfD3kug0XQotKREiBYqZL6idMY0J+2yTThkFKps1Murj1qJl/aSDZS/
         HIvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        fh=DV55RGr7M8R1F5ym2MvTWGzoQHHzAwk2dg1R2prg8ow=;
        b=YIe1uuvPno5DfqM4V1jClMQFlhsB82Bv4ngYtfvHQ/2UzoU3khCYbYjTyNNhYOLX/z
         jQHzvAuLnYln9vuzvt3ZCzyYZmyTusTN83pTwzU66eyk7BMeuhkEeJv589zNOZWU8wH0
         P5kGJascxBhoqpwrvTkm5utT9ndK9KOW3IL8Q8ojMl6FBiwlvDSl1Uny//GmuQYN7sOu
         tSufFscepGYA5kwvyhFVaOGKmNQ0GzyqzyMJNtiQp/Wga3WG/nEK0ZR++LAcRc21tKti
         D2EmT9aebZRlEWx47Tvss+ju+pjCaoIgAY6HiOh1V+czze4tklugdQbf3qRK8FuSSGKh
         fYWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062244; x=1796667044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        b=Ki0figd8wyKVX7A4VV8lpSPVDARzEKGxvqvVNXaq3TNUjEIUUn1nc/ezq8D4vEd4gh
         kM36rNYnjNzMFG3jhOB9LVeb94ak6ialEgWCDYPOLSESuQT06pTiujIMpA7DGuw0/a0Z
         t6MN/f7PkLUdb2654yZAOE6wynFVz8UdS3t1GW+Bo+Bt2oHcIX6V6U0bWSTnmLu2tAK1
         fD2ZIyvyenzMoy0wlfkuwBKnHxvntgoAT3+a4agvSTMm9iVVuKBlHGxZkkH28/7urlnA
         2cQp7ZBD6MtKXq/6AvljSTR7wJu6WVNsDH9Jbdpi7snU8AQdairi5jR7D6oWGvT2czBG
         2+gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062244; x=1796667044;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        b=r4Dd63RmSHb6tuKlvbTMfd3TP9wpngs8WoeoWenMHu62HSHeMQ34ffBd9m8OQjbKPi
         /2xz9e09z+sHpOyRvqI5LSK7526oBF6YK/wab9xOJmzSxaTbCcGsNT2hstjtLXRR7M1q
         lvbY6J0Vo553CQb43brqhzy8zxQA38kMbhsm16gLZl1Kvn1oH4YIZNMs3fGx5cCSqpZU
         sDZ3zHjQIrtjIRe3sttuGcKuyXhqkqHZtpgAlW90lm911veOOsLfzuBsUwZFjYT5p2ku
         9wZdWfX75aNWtC0eWy1xr7OcbwSL6+fjdCwl7pIRe9V+DDffiPFxhyN6o36zzpDYsNUR
         J7Og==
X-Forwarded-Encrypted: i=1; AL+hErEBzWH+T5Fu2ymBG3KoyWMdCikRLsXoPKNW/K92OGshZ1qEZMxfp9FBuc2qlftJZVIuuNUsEqFSp76P2AM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qYPspqXmhlQTULnPw2kewerUvU0uLwi5Vf3c3PAvkn1dbacMB
	NRRzWheB1HX+LZv2aHUBwmlmw+uDeFZVi+zXV9LxcLV5yEqCkzsIm7guEqQrqM1izHrikh+Eq37
	mqi1r0G/S2R+mFqZ4xKbGXWea7pPYRlo=
X-Gm-Gg: AZFdTZfrDaDf6l0gKKL7KpGKpMyhRae6PiLDYwigyDu+7LPTI6UzmwDE78U/GjiJZYl
	+v13JlezSVHsQ5K2w4EygVa9QGLBKNFbtS4U+TkIzKg3kNnH1ZivZQzWjxSgxM+y9DUfcrAln1E
	9J8ou/FYgKGrf4egBCQHLN8+moyVnbVBjSpthdUKMaojGdj4XwLEYS23L2TToEv5CCSeWaNQ+v9
	Yp26yifLGWLOechgvFgGOHOnBhqPLTPnejgZ9bICi3JhSUC+4qunnK9F1CnboWFaVyE/CqnO65C
	D6P7POLimMqNHe/Ghm6zZxdfZ2w8TyBTRaRrlHEqTnB99ZhiDQh53EAgyE8bRDKZjOok5AzTgAV
	wCPlhZgVJmom/kW7u+zefXID6+uDRCFJSAB4l6YZi4h+w/pa8mSNFyZwGJfnmHTwtYeWpUPDvtp
	ugDp2rkvE25sHo1r98wehcFA5pAygTc/x3+G5kyWe/VBFRvfFmGlzB0zdCfho5svNNndn4XtOrT
	UVv+WDAGWonwZ776aRRIlesfKT5fDU=
X-Received: by 2002:a05:6102:548a:b0:7d0:5688:f4fd with SMTP id
 ada2fe7eead31-7d739440c46mr20910688137.17.1796062244117; Mon, 30 Nov 2026
 10:10:44 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121-submit-dw-dma-synchronize-v1-v12-0-f51eb635209d@gmail.com>
 <20261121-submit-dw-dma-synchronize-v1-v12-4-f51eb635209d@gmail.com> <awdI59DI_mdEk_Ec@lizhi-Precision-Tower-5810>
In-Reply-To: <awdI59DI_mdEk_Ec@lizhi-Precision-Tower-5810>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 30 Nov 2026 11:10:33 -0700
X-Gm-Features: Aa3M54p8ko_41AEEPauRtyGxW6oasa0p0O6rDDDqP7nFylRUE56GGFqP2SKHkSE
Message-ID: <CADvTj4p9+skDFc8qWWBW1LV5N6NyjPKJ4gE5eYQUTrHb3A2wFw@mail.gmail.com>
Subject: Re: [PATCH v12 4/7] dmaengine: dw: use virt-dma for descriptor and
 callback ownership
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Dan Williams <djbw@kernel.org>, 
	Serge Semin <fancer.lancer@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	dmaengine@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	Lars-Peter Clausen <lars@metafoo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 1:45=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:
>
> On Sat, Nov 21, 2026 at 02:03:19PM -0700, James Hilliard wrote:
> > The status getter can invoke a client's completion callback while polli=
ng
> > the hardware. An 8250 RX timeout calls it with the port lock held, and =
the
> > callback takes that same lock. Termination also lacks a synchronization
> > hook to wait for callbacks already detached from the channel's queues.
> >
> > Serge Semin proposed leaving transfer completion to the controller
> > tasklet [1]. Clients such as catpt poll with the controller interrupt
> > masked, so the status getter still needs to process RAW.XFER and
> > advance software-LLP blocks.
> >
> > Use virt-dma for transaction queues, cookie completion and callback
> > delivery. Keep the active transaction and hardware state under vc.lock.
> > Run client callbacks only from the per-channel virt-dma tasklet.
> >
> > An 8250 RX timeout consumes the transfer length minus the reported
> > residue. On a bus error, source reads do not establish how many bytes
> > reached the destination. Credit only whole blocks whose completion the
> > driver observed while advancing a software-linked transfer. For a
> > hardware-linked transfer, treat the whole buffer as unconfirmed.
> >
> > Report the abort and the same residue to result callbacks and status
> > pollers, even after another transfer completes. Reserve the error recor=
d
> > during preparation, when clients can still handle allocation failure.
> > Use the normal virt-dma submission path; neither submission nor fault
> > reporting needs to allocate. Keep only failed cookies after descriptor
> > release, until the cookie is reused or the channel is released.
> >
> > Submit only the first block of each transaction to virt-dma. Its child
> > LLIs remain on the driver's hardware-chain list and are freed together
> > after the callback returns. Keep the controller tasklet for hardware
> > event processing and error recovery.
> >
> > Complete cookies under vc.lock before handing descriptors to the callba=
ck
> > tasklet. Complete terminated cookies in submission order without invoki=
ng
> > their callbacks, so a concurrent termination cannot advance the complet=
ed
> > cookie past an older completion that later moves it backwards. Newly
> > submitted transactions become eligible to start when issue_pending()
> > moves them to the issued queue.
> >
> > Implement device_synchronize with vchan_synchronize(), which drains onl=
y
> > the selected channel's callbacks. DMAengine calls it before releasing
> > channel resources. Exclude the controller tasklet while clearing channe=
l
> > configuration and powering down, and let a pending run return without
> > register access after the last channel has been released.
> >
> > Fixes: 3bfb1d20b547 ("dmaengine: Driver for the Synopsys DesignWare DMA=
 controller")
> > Fixes: 69cea5a00d31 ("dmaengine/dw_dmac: Replace spin_lock* with irqsav=
e variants and enable submission from callback")
> > Fixes: b36f09c3c441 ("dmaengine: Add transfer termination synchronizati=
on support")
> > Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> > Link: https://lore.kernel.org/r/20240911184710.4207-2-fancer.lancer@gma=
il.com [1]
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  drivers/dma/dw/Kconfig |   1 +
> >  drivers/dma/dw/core.c  | 502 +++++++++++++++++++++++++----------------=
--------
> >  drivers/dma/dw/regs.h  |  26 ++-
> >  3 files changed, 273 insertions(+), 256 deletions(-)
> >
> > diff --git a/drivers/dma/dw/Kconfig b/drivers/dma/dw/Kconfig
> > index a9828ddd6d06..444702c4a059 100644
> > --- a/drivers/dma/dw/Kconfig
> > +++ b/drivers/dma/dw/Kconfig
> > @@ -7,6 +7,7 @@
> >  config DW_DMAC_CORE
> >       tristate
> >       select DMA_ENGINE
> > +     select DMA_VIRTUAL_CHANNELS
> >
> >  config DW_DMAC
> >       tristate "Synopsys DesignWare AHB DMA platform driver"
> > diff --git a/drivers/dma/dw/core.c b/drivers/dma/dw/core.c
> > index 3df696e41ff2..d00d0d53f6ba 100644
> > --- a/drivers/dma/dw/core.c
> > +++ b/drivers/dma/dw/core.c
> > @@ -8,6 +8,7 @@
> >   */
> >
> >  #include <linux/bitops.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/delay.h>
> >  #include <linux/dmaengine.h>
> >  #include <linux/dma-mapping.h>
> > @@ -41,35 +42,6 @@
> >
> >  /*--------------------------------------------------------------------=
--*/
> >
> > -static struct dw_desc *dwc_first_active(struct dw_dma_chan *dwc)
> > -{
> > -     return to_dw_desc(dwc->active_list.next);
> > -}
> > -
> > -static dma_cookie_t dwc_tx_submit(struct dma_async_tx_descriptor *tx)
> > -{
> > -     struct dw_desc          *desc =3D txd_to_dw_desc(tx);
> > -     struct dw_dma_chan      *dwc =3D to_dw_dma_chan(tx->chan);
> > -     dma_cookie_t            cookie;
> > -     unsigned long           flags;
> > -
> > -     spin_lock_irqsave(&dwc->vc.lock, flags);
> > -     cookie =3D dma_cookie_assign(tx);
> > -
> > -     /*
> > -      * REVISIT: We should attempt to chain as many descriptors as
> > -      * possible, perhaps even appending to those already submitted
> > -      * for DMA. But this is hard to do in a race-free manner.
> > -      */
> > -
> > -     list_add_tail(&desc->desc_node, &dwc->queue);
> > -     spin_unlock_irqrestore(&dwc->vc.lock, flags);
> > -     dev_vdbg(dmaengine_chan_dev(tx->chan), "%s: queued %u\n",
> > -              __func__, desc->txd.cookie);
> > -
> > -     return cookie;
> > -}
> > -
> >  static struct dw_desc *dwc_desc_get(struct dw_dma_chan *dwc)
> >  {
> >       struct dw_dma *dw =3D to_dw_dma(dwc->vc.chan.device);
> > @@ -80,12 +52,8 @@ static struct dw_desc *dwc_desc_get(struct dw_dma_ch=
an *dwc)
> >       if (!desc)
> >               return NULL;
> >
> > -     dwc->descs_allocated++;
> >       INIT_LIST_HEAD(&desc->tx_list);
> > -     dma_async_tx_descriptor_init(&desc->txd, &dwc->vc.chan);
> > -     desc->txd.tx_submit =3D dwc_tx_submit;
> > -     desc->txd.flags =3D DMA_CTRL_ACK;
> > -     desc->txd.phys =3D phys;
> > +     desc->vd.tx.phys =3D phys;
> >       return desc;
> >  }
> >
> > @@ -97,14 +65,86 @@ static void dwc_desc_put(struct dw_dma_chan *dwc, s=
truct dw_desc *desc)
> >       if (unlikely(!desc))
> >               return;
> >
> > -     list_for_each_entry_safe(child, _next, &desc->tx_list, desc_node)=
 {
> > -             list_del(&child->desc_node);
> > -             dma_pool_free(dw->desc_pool, child, child->txd.phys);
> > -             dwc->descs_allocated--;
> > +     list_for_each_entry_safe(child, _next, &desc->tx_list, vd.node) {
> > +             list_del(&child->vd.node);
> > +             dma_pool_free(dw->desc_pool, child, child->vd.tx.phys);
> >       }
> >
> > -     dma_pool_free(dw->desc_pool, desc, desc->txd.phys);
> > -     dwc->descs_allocated--;
> > +     kfree(desc->error);
> > +     dma_pool_free(dw->desc_pool, desc, desc->vd.tx.phys);
> > +}
> > +
> > +static void dwc_desc_free(struct virt_dma_desc *vd)
> > +{
> > +     struct dw_dma_chan *dwc =3D to_dw_dma_chan(vd->tx.chan);
> > +
> > +     dwc_desc_put(dwc, vd_to_dw_desc(vd));
> > +}
> > +
> > +static struct dma_async_tx_descriptor *
> > +dwc_tx_prep(struct dw_dma_chan *dwc, struct dw_desc *desc, unsigned lo=
ng flags)
> > +{
> > +     if (flags & DMA_CTRL_REUSE)
> > +             goto err;
> > +
> > +     /* Reserve a record now so neither submission nor error completio=
n can fail. */
> > +     desc->error =3D kmalloc_obj(*desc->error, GFP_ATOMIC);
> > +     if (desc->error)
> > +             return vchan_tx_prep(&dwc->vc, &desc->vd, flags);
> > +err:
> > +     dwc_desc_put(dwc, desc);
> > +     return NULL;
> > +}
> > +
> > +static int dwc_error_cmp(const void *key, const struct rb_node *node)
> > +{
> > +     const struct dw_dma_error *error =3D rb_entry(node, struct dw_dma=
_error, node);
> > +
> > +     return *(const dma_cookie_t *)key - error->cookie;
> > +}
> > +
> > +static int dwc_error_cmp_nodes(struct rb_node *a, const struct rb_node=
 *b)
> > +{
> > +     return dwc_error_cmp(&rb_entry(a, struct dw_dma_error, node)->coo=
kie, b);
> > +}
> > +
> > +static void dwc_retire_cookie(struct dw_dma_chan *dwc, struct virt_dma=
_desc *vd)
> > +{
> > +     struct dw_desc *desc =3D vd_to_dw_desc(vd);
> > +     struct dw_dma_error *error =3D desc->error;
> > +     struct rb_node *old;
> > +
> > +     lockdep_assert_held(&dwc->vc.lock);
> > +     /* A numeric cookie may still have an error from before it wrappe=
d. */
> > +     if (vd->tx_result.result =3D=3D DMA_TRANS_ABORTED) {
> > +             error->cookie =3D vd->tx.cookie;
> > +             error->residue =3D vd->tx_result.residue;
> > +             old =3D rb_find_add(&error->node, &dwc->errors, dwc_error=
_cmp_nodes);
> > +             if (!old) {
> > +                     desc->error =3D NULL;
> > +                     return;
> > +             }
> > +             rb_entry(old, struct dw_dma_error, node)->residue =3D err=
or->residue;
> > +     } else {
> > +             old =3D rb_find(&vd->tx.cookie, &dwc->errors, dwc_error_c=
mp);
> > +             if (old) {
> > +                     rb_erase(old, &dwc->errors);
> > +                     kfree(rb_entry(old, struct dw_dma_error, node));
> > +             }
> > +     }
> > +}
> > +
> > +static void dwc_free_errors(struct dw_dma_chan *dwc)
> > +{
> > +     struct dw_dma_error *error, *next;
> > +     struct rb_root errors;
> > +
> > +     scoped_guard(spinlock_irqsave, &dwc->vc.lock) {
> > +             errors =3D dwc->errors;
> > +             dwc->errors =3D RB_ROOT;
> > +     }
> > +     rbtree_postorder_for_each_entry_safe(error, next, &errors, node)
> > +             kfree(error);
> >  }
>
> I can't understand why need rb tree for errors? if error happen, whole
> desc should return error.

The whole transaction does fail. The tree does not determine whether
the descriptor failed; it retains the failed cookie and residue after
virt-dma has completed and freed that descriptor. A later tx_status()
query would otherwise see the completed cookie and report DMA_COMPLETE,
even though the transfer aborted.

More than one failed cookie can remain queryable after newer transfers
complete. The tree provides per-cookie lookup for those records; a
different per-cookie container could serve the same purpose.

>
> Frank
