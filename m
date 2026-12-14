Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243018;
	b=NAKo46QZyg9AVQh8RERkdxFIQVs6LdkfdrjlQ7RekS2md/CCItXR7G4Bd3Kyid+6518o
	 OonG3tApxCttYobF3V2SBxlQSbZKlrupGHA8Kufkw8Bxv3hRAZAOLpgpEkPWSLw+7iwNe
	 dIaYFrtuuMpfeZE8+aJ3xfA0tkyiSCcWqet631jkisMQZQyQn7xRqgvGLzxmk4aoxEqps
	 RzvTFQbdP9s0IB1YSzWB8bFHh/6VCzV3KhH1NFNLr4LKhykLpvGRM/t5OrMRyVFbge6X6
	 UB3S3OukCXi4auuyf927eLUnDOZ/0ntYYIXQGPxe88sQFllJ4xsU8MALNWA6vWzWUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=OFCVR1ArxPJasfUcknM80KzOuxriuzeHxhNzP4yZfvM=;
	b=X+wjTdk91wEM4lQaM4MmxntYqGomc5kUMl3S70nJ3bc8llSSdEi10u+Lk0Whro1TnUk4
	 Weo9OnS+Ao2c7Wwo0BTHAe76yzHEijVyYiCnSHm/nR2BqPg9mzzB+x6i8rCRMF+2g6HJl
	 qzALjq0zUK7fiiKLzeG7JA1M40uXvv56I+NF3L1301Quymnac3j4rNsZaWB+m8u9TdBIm
	 U0AIMaV73T4YXD7CeUSBP9o//G2Wr/LC1f3b8PCZqKkG1kZAfZ+63TEOoeDlhKmdbl7PL
	 PAWzYOhWhWccb2tQRVQpJWXSJ1INrQ9HnIdaMbxfUfa/dCS8AKeF6IFdmqVDnmMCExw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl9M6MUF;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAEB606A31D;
	Mon, 14 Dec 2026 10:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl9M6MUF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797243018; x=1828779018;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OFCVR1ArxPJasfUcknM80KzOuxriuzeHxhNzP4yZfvM=;
  b=nl9M6MUFm6LfLe8WTXXxMo4vbZREhYkt3z7V1D632hCwCk96rkSjYGWS
   W1Rjb28AxWlZEJ2Uu6CzddjJbHl8eujRDmn36yDX40OPplmTgBiSe/Wtr
   AUeDEuyO/tbumqabTHBC2pbzP1cc8HW/E1l1dpRwBMQH1ssk0wjR7S6b9
   eYjSbdLYvJYM1F5wzkNGVOVsBsC320ZLjjNW1YhM2R77Z8Bc80Ax7Xc4n
   EP7YNoH4wSwYCHdL1Ukwhab+Ra4tI7nZMf7hnIvqyWNpQBgbztiQHyNt9
   kuG2YoC4LUgsAJOBKF8611k7AIVjwGGO49uuSmC7HMxb6dpYtHd86i19j
   g==;
X-CSE-ConnectionGUID: G2DF4MQFSY6sA9mBgZR71A==
X-CSE-MsgGUID: xNMMYt/2S0Siexd2zz2M5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6232216"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6232216"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:10:17 -0800
X-CSE-ConnectionGUID: Ng4Akl+ZTbyW3AdHbOT5+w==
X-CSE-MsgGUID: eg8wkZKBQJiYz5PbHnFRMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16617520"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:10:16 -0800
Date: Mon, 14 Dec 2026 12:10:13 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Message-ID: <ax_Ahd4sFmv9mReD@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
 <ax0FbCZrYomZaZlt@ashevche-desk.local>
 <20261213212818.21672-1-joseph@telaak.dev>
 <ax-ygBnSd5hm7Uy9@ashevche-desk.local>
 <20261214093152.59086-1-joseph@telaak.dev>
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
In-Reply-To: <20261214093152.59086-1-joseph@telaak.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 04:31:52AM -0500, Joseph Telaak wrote:
> On Mon, Dec 14, 2026 at 11:10:24AM +0200, Andy Shevchenko wrote:
> > Wait, it has ACPI tables as well as DT? Or I didn't get the last part in the
> > parentheses about ACPI.
> 
> Yes, both. The firmware's DSDT describes the PCI buses but not the
> UARTs, so the UARTs come from DT, where a serdev device sits on one of
> them. Their interrupt is a PCI interrupt routed by the DSDT's _PRT, and
> a DT node can't refer to that, so the ports have no IRQ and are polled.

Is it for real firmware in a wild or is it somebody's customisation?
Because it sounds way too broken setup (design).

-- 
With Best Regards,
Andy Shevchenko


