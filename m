Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668766;
	b=oT0fSdi+E7tKe1je2oMz95XgCilf6WLh5Gnas8O4UxFIetcFSBEzB1jznChcVt9fQGSy
	 zvDwkjnlCvWl9op++eDs4MDSX8ZrWiXVCc91/7xIkbBASKdsI5G+1IoNICGi4XxBxbDKb
	 joKwlUdEV2YIEVrbTgXFxdEQMdZHH9PrNSkV8yxFayDh5pf0kpbyN9k8StFPBTlEEqgNb
	 ovZkkXG57IX2lVsL91QERee5JyJm7XcXQqUlFYZtDp1hj7GPrhYCttsPvVMIfi3cu3NIH
	 VgPayM8d5uj5hobmbAVGwbUmqLCvkRnpTulnWLqfpvDqWgFMZ4uASkYUV2akuatD+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668766;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=qaRQqrDOgk3BZjblggOB7+Oy4FD1Zm59SZfAsLuFJXA=;
	b=EeH73nQw5uXCdpaxRAJm8wEMDZVbPBv5BGligbb04CJuqZ1FkcZF21/9NJzC5W+msHyY
	 BsJUjuoD8bmIDuG1PvuxO8DDBRFRjs6DMJVhc3Uqtx+JZJq/qgN/jPbk5nUe1//a5IeWs
	 ccmyXFcqSxH0pJ609kgKOG7LfrfdQFdqITu06Tv3uGf4WfHAB7awH2YyLC1uaJcc3PDo5
	 F/hEHmLy4H4att30Dt+hQvbjFNvv/B4syfE0YT+CEijTuU6pXMbeb446oShGTWMlhaFA7
	 vudLvjphP5KUOGJSWet6EOMsB1leIZfziXIegViv5AaKkjnLq9Wo/WHopGaq5Zm7riw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNRqxFHj;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3243606A31D;
	Mon,  7 Dec 2026 18:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3243606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNRqxFHj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796668766; x=1828204766;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qaRQqrDOgk3BZjblggOB7+Oy4FD1Zm59SZfAsLuFJXA=;
  b=jNRqxFHjWf1x9yfgUAGB8FfCT6NiUmGRUU1J5QOUO1iTx0NhGQVueHwW
   d0owzwuUxxAqZyacqs8P1uWhFQ0Zt1oAD/52y9t8o+dH2QTQuS7PkdiVQ
   kvJrm8rz6dAPVFK5wXCOdI+9xg7kDfzvwaTDpUX8v12wKrZAh61ZDay6d
   YR+knq5om0+OZmg3EiXIB18WjMtAyOHYgxxuM2754QiB2sQkwlE7Kl16u
   2b5DsoLGgxQBOhrpPI2TetKYCITM7g52BPaI/f+QpyELMMm6xfqhkufq9
   0b1AfKLUo+shCII4Dm/jxVs4PQ9HxVP+9H7vyuRRMdeE9VaYnPsqiQkpp
   A==;
X-CSE-ConnectionGUID: 9cKY2CBwSbqdPoxU6sC2Lw==
X-CSE-MsgGUID: 690KUT90SYuoJZaSQZZveg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5478808"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5478808"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:39:25 -0800
X-CSE-ConnectionGUID: 3y2Hp+JqTBSD7hFy+7dE4Q==
X-CSE-MsgGUID: BmHQqtHMTZKyfIws1tb5Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15238057"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:39:20 -0800
Date: Mon, 7 Dec 2026 20:39:17 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Daniel Golle <daniel@makrotopia.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v2 4/5] x86/platform: Add MaxLinear Lightning Mountain
 SoC option
Message-ID: <axb9VfA-W4Z1RhK6@ashevche-desk.local>
References: <cover.1796654085.git.daniel@makrotopia.org>
 <c99c951c1657d78188e25b099a8a48c0ff60a0ff.1796654085.git.daniel@makrotopia.org>
 <6baf3c27-3eb5-4554-88d3-e327710efe3f@intel.com>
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
In-Reply-To: <6baf3c27-3eb5-4554-88d3-e327710efe3f@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 10:17:09AM -0800, Dave Hansen wrote:
> On 12/7/26 06:50, Daniel Golle wrote:

...

> > +	help
> > +	  Select for the x86 based MaxLinear (formerly Intel) Lightning
> > +	  Mountain network processor SoC family, such as the URX641. These
> > +	  SoCs have no ACPI, their boot loader describes the hardware to
> > +	  the kernel with a device tree.
> 
> Could we put some stronger language in here, please?
> 
> Basically we can tell everyone that's there's virtually no reason anyone
> would want to turn this on, no? Will these things run normal distros? Or
> are they embedded somewhere and running some yocto build?
> 
> Second, could you please put a date of some kind in here? Just so
> someone looking at this knows what decade these came from, perhaps.
> Something as simple as:
> 
> 	Theses were manufactured from 2026 onward.
> 
> would be handy.

Is the 2026 correct year there? I think we also need a double check on that.
The chip itself is like few years old already if I'm not mistaken.

-- 
With Best Regards,
Andy Shevchenko


