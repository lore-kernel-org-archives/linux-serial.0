Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497434;
	b=wZBl6gfm2FMDYHsQ83/VagYYCDnJlzifsJs0+wpGoGvXdXhXdCDzBgPIWnZSfobPrGeE
	 S5tT0nTzCMWOZzLQbzDx9aUCivFhBZ/NcRiW33nqaANVcYV401WFDn/iFnP1pYBDOucNU
	 sS7n/rJyboplFYyGM0XRJm5Scuppz70TRSOI6/wNXJW6K95dtkn6S4XI2EJxKICC0GT/N
	 VrAdfnwfgFyAGBQRkt0A5DUteYD7LUqVH3Q/p6gh7jdgRlK2H+ZL1VmEOzSEs+Nn7Nc8F
	 SgJ69N+QJ7Qu13rgFTH40FbTK1bdklknLDcVwrMcMvDkayoyCCJNti0ev4dU6eQ7k3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=onkAxMuF84WQ/ptOSlBVjuybJyVs8FnUVpVgh1j+7r8=;
	b=RBusoOWlNBYGpZlwGhJ/hgpGgXjHATZXhAvivHQ7Uryxj0Vvq3Fh2y61Q/5+VdNd1Uzl
	 AVibWejNxv1qlZMVREYZGTYvnBpbyG9rQAT2mi9dsKYp+PDwzNTB8nzfS4erIhqaQ1Map
	 RbqNTX5gW5b0NqAxnXs2YKlMMy0tzOupy06tE3b9bGHfCth/X940Qt0mJeQ8/pSHNBgIK
	 dkDn82ccvEU/jDvkyKcAgzY+NczR0JnXEGdh5ZUE/dJjF9JT8ezAdDj+63ojUZGMSuu/X
	 qjQYjgXwfiFHy3qpLohbsubA7nslvhtxQECJ8ht+TWRBTjoGiIf1tpY0XeZYKxmowIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a3bUWQLs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DEF606A681;
	Thu, 17 Dec 2026 08:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a3bUWQLs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93541F00936;
	Thu, 17 Dec 2026 08:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797497434;
	bh=onkAxMuF84WQ/ptOSlBVjuybJyVs8FnUVpVgh1j+7r8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a3bUWQLshhX3HPUQZUMTxA9Q7D/cmoPS9dhlcBn1fIFXBZpfiSQAzrH4D+GjqH9Ze
	 yjD0yiofh55kcZKO75Gn+d2RhA2zU/UeeMnBLgzAXpKYuPPimfEQ4DlPkmJc56oYWB
	 D7ZImsH/utQ3vJ7d0N9lR9QTbhpJtJmjb172fSaQ=
Date: Thu, 17 Dec 2026 09:50:28 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Fei Shao <fshao@chromium.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ferry Toth <ftoth@exalondelft.nl>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Tony Lindgren <tony@atomide.com>,
	"Matwey V. Kornilov" <matwey@sai.msu.ru>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Keeping <jkeeping@inmusicbrands.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Message-ID: <2026121720-blitz-tipoff-3424@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local>
 <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh>
 <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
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
In-Reply-To: <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>

On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> I'm just really confused why isolating independent fixes isn't the easiest
> to review for maintainers. It kind of sounds to me like there's a patch
> management tooling limitation for some maintainers that I'm maybe not
> aware of that makes handling isolated patches more difficult?

The "limitation" is you throwing tens of patches at reviewers without
giving anyone a chance to actually review them.  And not helping out in
reducing the load of the other patches being sent us.  Again, slow down,
there is no rush here, we are all overworked and this constant churn
just makes it worse.

greg k-h
