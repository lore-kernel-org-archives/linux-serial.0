Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009860;
	b=B5aG5m2lbl1zwJazjHWAndzKwZ/Bo8PNzf+iF08fqNiCO9mIXYHh2/Z/yFtQwTW2lKSc
	 xCQ+j97fFOS8QfUf27+4yx6RP5DG1IK0yy7/7xM4DC0Gq7zcsDEr/OWbidXglaJ5yXal2
	 p3duuKxwSwUqHUQHzB7uCetteP+agKY5dqgMqcEpt7mjV/Q4HAIx9UX9FlueF7FFCeIX5
	 YbTtyNR4I15M8IzcqYKp+QnGnfrwRxMhmZ7kEtbBlEdE28rAchm0Quo6NZY2ySNLEwc6X
	 txtvKuvG47GizAvVuc4MvPT4FzeYQPWv0dMtR+5bqKMC0+6HiNfen33DclCec4d35Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
	b=MZRxmBvHLs8D5Cxp+UbuwayfoiRZGRDl9AkJkTBvbVK1UcOU0zpvsj6DnEELkngNEMnI
	 wXp/vU2IuyrLZI43x+rgjgwUsTfRPPFAcTJoeEVFPLB2yAt+mKbMlZzHUOFfsVsd0ubJK
	 MI9Zk6+534U5XE/S+zCwkLdj/PW3myO3910jzLMGM5wgDBBsksMgug0NKFoVDUqiQND7v
	 QUOHiWTMZMhpKDAkkPAm7ApFqhggcgqnvVeYst/VDG7tcJmEDMS2kuz7tJIeNBX098pcF
	 PXFYKJ0OuesQnnBSmTHR5hxZobhJ2X8PRRaJRtSvba9PJ/3GInUK2q1Dq7oFvmFENRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=fyyWRfT1;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FC9606A325
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FC9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=fyyWRfT1
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id F1F053F2BB
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 03:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796009857;
	bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=fyyWRfT1qdV9NuM2Njttig0/DTRIzDvdjeC5STlVK01XSfI0COe1GgEv1pKHiiDjI
	 w62qYf6C+DrsT3TyquRmI8NYql8WqtUFVY9CW8F4ItFXev7J/bb+hipBtcIuyJfrY5
	 6GdZPDJoZvcWKyd7P7wJTf8oDbWR1vROjKanwNIQQKcNM7txu2wsRTf+WldLtUe5P1
	 OuhJHvYbjc+eN7pveYlCW/XXXQTmAVL8fC1AsmK0nwXVbmWrJKJAhb5blmD4o5EU/F
	 QnYlK5MxELqvzA0kzFQqZjbpQMPqDyCCoCpOj5shy3dBiMe0hknMwVzhRLS5g5CUeU
	 zixbOUhkINDEpOn0uK+N2bI/bFPwponJZTRCkd9/1XBw9OlrD3OPsaWy6ytHVOWsa7
	 1Q8mWaAksX5aYZyYVlbF/dmnN/pBj+pKWZwwW4PvySJENLdYP9ovgRUfHDkf981gZL
	 pGxZqLoZ7H9My7VZgY1FkG53IV84Bm07/4DpTVHM7Kf0l1DNaTDlU0MmMaejTdD/Vp
	 XqOXO8yoa9gU4/uOnn1TWgQtDUHdpvJMOxF+mbfTFngZqOmu7+EHRtmk9Ly2ceqAOP
	 G8T5DDbKhYPJ2U3fQIInm39MJQCTHCpeSSAn4PLcxbwcJI/afHs+ezgfa3KqMA2Td9
	 28QVHUzQXuNFbqAmlFfaA+VE=
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869c59c491so659754eec.0
        for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 19:37:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009855; x=1796614655;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
        b=x/4UIZE0MLOKt1OGo5wp8QewFNsQqDoNKsdRaK1GEg+DjZ4AOUBykyCp/mWl/geqhk
         GDMm6dQJxXJhvVB/NYkGYri7GGMbQtZm/mdYsmDnlqMYPrxLUbNAqnG3G0pjV18LHRX6
         slcqekhOYZnQNIKUCNlxCTZeELcJP72WQm6avnk8ePUB+n1Vqwjawg1P+/eNsiJsjdxC
         73DSBsSnPKneIJw39i77iXBPE1d+C0ZryNd2l6bIz5DP+/rwX1SbU2WiVGBS+n1CmK2P
         eqN4KMizun+553puhXaGaV7FCXjqGkPzMW8owWq1vEEv2/ICi3O5ovTaLC2ZjK4rQpIy
         Nwfw==
X-Gm-Message-State: APuU4Z96pddW70Jz0hbp+F5N++Gx0V6d7z4KO03a0BNWTEAmie7tNMH+
	DrxMPursIxKJjkYQANWB7bL18RoamrHWlXcHAsRHJwVFNxK9ULA/bDixs9cOkasVkBGs9NjQdvo
	/9tIBVzvj1DmOWB1d5tUF/eyaTmw4WknVUxnS7Ci0QJLU+XLG867HresKb2RMEdNu4kq1fFefh4
	pAs7G6sw==
X-Gm-Gg: AZFdTZfv/isH0s3opKMBUeyl8C2ipLW84hJGbNpJYctAxPpYkh/T4N2DFqUsyswA58P
	OFVM7SQwdNpAJt1iITIg2uJSsAbZkQS7yZaVhD6GWaa2CLYcCaPeyetZMdOfKzwzp9aFViOrSt6
	g2pa5CBoMt2COyxCOIgTE1FQ/ZLxG3I+PNPdoxbyagD0PcnL6kI8RQgcu82zlHxyevvwgq3qtBL
	O2TckoyAjXZnCJT2GxANVik7OCErlhwLi7pBwSqlSFjz4odRXFhiBhRxfRk+p7Ft0uaiaMUVFZD
	/M0Pc+0PRiZr/tQtpdrXjTOOrFbSkglYB8Py7myzOSq71jI0fLDbUmajV+reXvQnQ8Du4AwfuYt
	+sCTAdQLRvlOziwNU+S88kJUHRmtcF1jg+Xf0gP26poFkO2om2ZZKKSvrb2ahSuZUyQHLBUlTKo
	5zBCnpEqnE9+V+ZLZ9cGj8boA/krxSlCoeYiTwykfpKsJIR2llZaf4HR3qaE5WrDYwieoZGAy06
	esL6z6pxDYJCg3zA4gS3XB4CPRIFBDge9xdPZMGUMq/MmvZ7hXMuP70ztKYEvt6BFkClW5Tp5dA
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id a92af1059eb24-1b556850746mr44671837c88.1.1796009855209;
        Sun, 29 Nov 2026 19:37:35 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id a92af1059eb24-1b556850746mr44671801c88.1.1796009854657;
        Sun, 29 Nov 2026 19:37:34 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-c51c-5f26-7cff-775c.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:c51c:5f26:7cff:775c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm68133562c88.4.2026.11.29.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:37:34 -0800 (PST)
Date: Mon, 30 Nov 2026 11:37:33 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Markus Probst <markus.probst@posteo.de>, gregkh@linuxfoundation.org,
	jirislaby@kernel.org, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com, Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>, cocci@inria.fr
Cc: linux-serial@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH v6 0/3] serdev: handle devices without an ACPI or device
 tree node
Message-ID: <awzvHQA6JltwVYQ4@an-XPS-15-9520>
References: <cover.1792856688.git.an.wu@canonical.com>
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
In-Reply-To: <cover.1792856688.git.an.wu@canonical.com>

On Sun, Oct 25, 2026 at 10:03:14AM +0800, ChunAn Wu wrote:
> Driver-created serdev clients without an ACPI companion or device tree
> node currently have no modalias and cannot be matched to a driver:
> their modalias sysfs read returns -ENODEV and their creators force a
> bind with device_driver_attach().
> 
> Backlight function on dell-uart-backlight is not affected: that class
> device is registered independently and gets its own add uevent. The
> user-visible breakage is the failing modalias read on an existing
> serdev child -- Checkbox dkms_info_attachment aborts with
> "OSError: [Errno 19] No such device".
> 
> Resolve the two long-standing serdev-core TODOs by letting the creator
> pass a modalias to serdev_device_add() and giving the serdev driver an
> id_table, modelled on the SPI bus. ACPI and OF match first and are
> unchanged. Convert dell-uart-backlight and the Lenovo Yoga Tab 2 Pro
> fastcharger to this path and drop their force-attach workarounds.
> 
> Changes in v6:
> - Patch 1: switch dell-uart-backlight and yoga-tab2-pro-1380
>   fastcharger over to the new serdev_device_add() signature with
>   modalias=NULL so the tree keeps building through patch 1; patches
>   2/3 then switch them to a real modalias. Fixes the bisect break
>   that sashiko-bot flagged (true positive, Markus Probst confirmed).
> - Patch 1: wire up struct serdev_device_id in modpost, modelled on
>   the SPI bus: new DEVID() + DEVID_FIELD() entries in
>   scripts/mod/devicetable-offsets.c, do_serdev_entry() and devtable[]
>   entry in scripts/mod/file2alias.c, and the device-id/serdev.h
>   include in include/linux/mod_devicetable.h. Also add
>   serdev_device_id to scripts/coccinelle/misc/of_table.cocci.
>   Reported by sashiko-bot; the two in-tree firmware-less clients do
>   not need MODULE_DEVICE_TABLE(serdev, ...) because the same module
>   creates and drives their serdev child, but the plumbing matches
>   the other buses in case out-of-tree users want it. Markus Probst
>   confirmed as true positive.
> - Patch 1: drop the unused `#include <linux/string.h>` from
>   include/linux/serdev.h. strscpy() is used only in core.c, which
>   already pulls string.h transitively. Reported by Markus Probst.
> - Patch 1: drop Markus's v5 Reviewed-by. The modpost wiring and the
>   dell/yoga NULL-stub bisect fix are new code he has not seen; the
>   tag belongs on code that was actually reviewed.
> - Patch 3: drop the "serdev driver MUST be registered first" comment
>   in yt2_1380_fc_module_init(). With id_table matching the order of
>   driver_register vs device_add no longer matters. Reported by
>   Markus Probst.
> 
> Changes in v5:
> - Patch 1: restore is_serdev_device() guard at the top of
>   serdev_device_match(). Dropping it was correct when match only
>   called acpi/of helpers, but Patch 1 also adds
>   serdev_match_id(sdrv->id_table, serdev->modalias), which
>   dereferences serdev_device-only memory. Since serdev_controller
>   shares serdev_bus_type, the driver core calls .match on controllers
>   too; without the guard, serdev->modalias on a controller reads bytes
>   from inside host/nr/serdev/ops, and strcmp() can walk past the end of
>   the controller struct. Reported by sashiko-bot on 2/3 and 3/3.
> 
> Changes in v4:
> - Patch 1: drop the dead is_serdev_device() guard from the match
>   callback, and dereference serdev once at the top
> - Patch 1: drop the "large enough" comment on SERDEV_NAME_SIZE
> - Patch 1: in struct serdev_device_driver, place id_table right under
>   driver, next to driver->of_match_table and driver->acpi_match_table
> - Patch 1: merge serdev_device_set_modalias() into serdev_device_add()
>   so the modalias is set at the only point where forgetting it would
>   matter; internal firmware callers pass NULL
> - All three patches: tightened commit messages and moved the v2/v3
>   changelog narrative out of Patch 1 into this cover letter
> 
> Changes in v3:
> - Rename struct serdev_device::name to ::modalias; dev_name() is
>   unchanged
> - Model matching on the SPI bus: add struct serdev_device_id and
>   id_table; drop driver->name matching
> - Add serdev_device_set_modalias() helper and SERDEV_MODULE_PREFIX
> - No MODULE_DEVICE_TABLE(serdev, ...) support: both in-tree
>   firmware-less clients are created by the same module that provides
>   their driver, so udev has nothing to autoload
> 
> Changes in v2:
> - Instead of silently returning success with no modalias, use a
>   creator-supplied name as a "serial:<name>" modalias fallback and as
>   the matching key, so clients can bind through normal serdev matching
> 
> v5: https://lore.kernel.org/lkml/cover.1792831564.git.an.wu@canonical.com/
> v4: https://lore.kernel.org/lkml/20261024022930.2704030-1-an.wu@canonical.com/
> v3: https://lore.kernel.org/lkml/20261023052717.2577234-1-an.wu@canonical.com/
> v2: https://lore.kernel.org/lkml/20261022032842.2492572-1-an.wu@canonical.com/
> v1: https://lore.kernel.org/lkml/20261021092124.2306053-1-an.wu@canonical.com/
> 
> ChunAn Wu (3):
>   serdev: handle devices without an ACPI or device tree node
>   platform/x86: dell-uart-backlight: Bind through normal serdev matching
>   platform/x86: lenovo-yoga-tab2-pro-1380-fastcharger: Bind through
>     normal serdev matching
> 
>  MAINTAINERS                                   |  1 +
>  .../platform/x86/dell/dell-uart-backlight.c   | 18 +++---
>  .../lenovo/yoga-tab2-pro-1380-fastcharger.c   | 25 +++-----
>  .../platform/x86/x86-android-tablets/core.c   |  2 +-
>  drivers/power/sequencing/pwrseq-pcie-m2.c     |  2 +-
>  drivers/tty/serdev/core.c                     | 62 ++++++++++++++++---
>  include/linux/device-id/serdev.h              | 19 ++++++
>  include/linux/mod_devicetable.h               |  1 +
>  include/linux/serdev.h                        | 11 +++-
>  scripts/coccinelle/misc/of_table.cocci        | 16 ++---
>  scripts/mod/devicetable-offsets.c             |  3 +
>  scripts/mod/file2alias.c                      |  9 +++
>  12 files changed, 120 insertions(+), 49 deletions(-)
>  create mode 100644 include/linux/device-id/serdev.h
> 
> 
> base-commit: 9e947d96915af63e28896caae85a81b74855621b
> -- 
> 2.34.1
> 

gentle ping
