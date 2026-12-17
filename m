Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498957;
	b=KWRRpU/WzL9KT8s+LGt+PWc/HcheUAilyGHUamRua4WSxPq+XhN78JFD7ZTNIFaJ4xk6
	 p15UulGbpkPLTwEDDnCqLmSOGZs1l7bV692Cexael0KjO6avxdgvC6xh43qa6B9g11SvA
	 psTzOyD9+Fe/eyv5kMh92WPgVeKXZdmaCkARp4FufCY17LUSNGMC1EzCMeXCE7wU2kLeP
	 S/4wAtcVeHxogi0C1C2zDN5KPVUMn2qxo3v9ep9Gri/JVH1gMlRRI7o0kPiqCC7DIg/nz
	 zeNiNOcS7pGL0gAR3onv7mYzjpWaXv1valzlZAQQdMHNVoOW56jCImsIr3eBATX73Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498957;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jJTfj6Cmsg6xJXyY0R6SOtbWPSI/1upslN659KAqhD8=;
	b=gnyqWNWlhD58BXftdh4JSmUUMPMzyDFTTfrTmAF5UG1x41LDmHyJ+xOziFxSyw0mRhX9
	 JkTOQMukjZygFuleTEc/fEYmMxa+b8bKXBdlqIbSU3AGskLb+TPIFEdH5VELsUubedVhV
	 dbzyZYfoAu98vruXtxhq0XuenlADuZeBGStea6Lj62dqKQ1azYpBfqBx8yjd+hraeCHpK
	 3FPVh4mSGaRSTLbRIJXg7ZlQbKfUCUn1qGXYIcyjoqAv8dSBt5uCpfYdD3rdnqiFL8vw7
	 z9xGqL/We9CQMnv9FbQlZa/+Q0J8fdLlSdUwojgEBErCbTmo0nm6wK8ZQRd+peG0N7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d9WteniC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC590606A32C;
	Thu, 17 Dec 2026 09:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d9WteniC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38421F00936;
	Thu, 17 Dec 2026 09:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797498957;
	bh=jJTfj6Cmsg6xJXyY0R6SOtbWPSI/1upslN659KAqhD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d9WteniCPqVRCoCO93/MF8ngnODsD8NXv++PA3b6X7Ct2rgosGAkEqFj9CX1HAnqk
	 otFk//Mg/UE5kBWuBeEA+ZDy1/JCu9c73BJyDQOEE2lTmq44afMaOlfOjroqf56J7a
	 ph1uc9DuUZQvtVEpI3U//eyXBYvWsgSPO2Qfv/mI=
Date: Thu, 17 Dec 2026 10:15:10 +0100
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
Message-ID: <2026121756-handgun-mardi-c91d@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local>
 <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh>
 <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
 <2026121720-blitz-tipoff-3424@gregkh>
 <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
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
In-Reply-To: <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>

On Thu, Dec 17, 2026 at 02:06:48AM -0700, James Hilliard wrote:
> On Thu, Dec 17, 2026 at 1:50 AM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> > > I'm just really confused why isolating independent fixes isn't the easiest
> > > to review for maintainers. It kind of sounds to me like there's a patch
> > > management tooling limitation for some maintainers that I'm maybe not
> > > aware of that makes handling isolated patches more difficult?
> >
> > The "limitation" is you throwing tens of patches at reviewers without
> > giving anyone a chance to actually review them.  And not helping out in
> > reducing the load of the other patches being sent us.  Again, slow down,
> > there is no rush here, we are all overworked and this constant churn
> > just makes it worse.
> 
> I'm just confused why you want some of the independent patches put
> in a series since doing that creates a lot more churn which I was trying
> to minimize.

When staring at a raft of patches to review, like I showed you, with no
obvious "which is in what order", it's hard to handle.

Try it yourself, take a dump of the list right now, and attempt to go
through and do reviews please.  I think you will start to feel my
pain...

greg "drowning in patches" k-h
