Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994150;
	b=5fzxh87jdzvNLymD+XmSXPpXBjBtUj10uRU1aw3eQ+kJ2K1IWmedXMnQRDJ0hxYA214b
	 G9xenVVqTkeUxR/Cs4dsojOa382DbAQwOc4uRMGohiv82xpFgt4Ou3aX90onDToKzb4tY
	 fz5nwrhv1ZfrYJ+aJUL7p6RrJWIoOkgkLhJGhWXc7ZwHXeECjjPWMiotAycaWH9brjHar
	 8uh5+iy5diRm2C0Ki8Hj2EeE07OOMi+2Lex8rZrYd2fI67IdX40VRrZhhFlW+BMu/EQ9I
	 lfq2IN9PQuL6y9LoUBSoj3waOpxHkwYylSRE8D1rYVwSgL63qGWEOj0RKUuDZuQSbdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994150;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y8/XTgh+lR0kn/RLWPQ5l2CA+poR8+Q7dSrj6BS8u+A=;
	b=txxOyRAlzJvVlH2zHACgoYLwgcImhtHZcTGXFe+nWZ0A8DrBoyNZj6RN53CTw4VqdBov
	 6jZy3gbY1KGDJLf2Hl2At+w9PzCswkqdX9WpsEdXH1j9vMMIzVqWLQ7fr/0LI2D0XwjAr
	 FufevExmrmUsAivb0+QJJ1XkJxRfVwyNFe4bhdOJiu8HbUnqO7k8Ua/nUks5kaeiUZZfx
	 YB8RWzaqs8VvZ0bb5LrfY7l6xgc6zDz3zEYpK6jkYFrFasVVHTPXCu29F8nWidbP3M4Eu
	 m/hj6WzDXfcKNyPdskoTih/o17yNJ6TnfOXcKy+kvpBCTynxLZO63/ES2OYSo1JmOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UagluI6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5F4606A32C
	for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 23:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UagluI6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0814E1F0089B
	for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 23:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994150;
	bh=Y8/XTgh+lR0kn/RLWPQ5l2CA+poR8+Q7dSrj6BS8u+A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UagluI6qzId3wL3E1As8a7nh1IcjV8Bo75I77BsVbs0EcS7D7AP415cJ0U4rXkgZw
	 FWkxTdZ1FYAJltS1rLmIvAQu0t5bh+odU/KzetqNwT+LrgArdghjusb1qArc2jnaMM
	 9FcxOKVo8trc/nkLCmKvyCI/LRH2PidCQWKPbVoG9rZl3mfqXKmq8IqQ5ypEvrMZ7g
	 1Q0BYcy/PI7cmY4Buzm0OsAosDHxKx3YKiVUrpCMLOyTDcqGNyWAoZEPaT18np+Q5M
	 2BO2Lae1Gdd5Px5WnKIjUjTGi2uWYrM976gvLboZmcE/jul5VJAVOPT3JcaaKb/hFC
	 Q9h6Vvm+KTX6A==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so6192147e87.2
        for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 15:15:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFI3VtWOPs9EOMCITKfzR7+z2ZlQCGklQX6LpM43zjGt/6mF1Y9qGzSqy1eoX11WfYlq+AK6LBdK4/b4GQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z85zytqICpJOZmtEsxuBMqJik8VCf709RPQvo0skk8H+36urhOn
	BRM4oU6bNoixEMGgLVCd0XI+8dmt1sT3U+zKoVg5rfM3Wujv1KF+IGDtT1B+2NkOVA1JYk95fdc
	bn4XuECCb5JqSM+San6wTbVlcA03mWq4=
X-Received: by 2002:a05:6512:1599:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c33b1a0266mr3336361e87.50.1795994148771; Sun, 29 Nov 2026
 15:15:48 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117200423.19561-1-michael.zaidman@gmail.com> <20261117200423.19561-4-michael.zaidman@gmail.com>
In-Reply-To: <20261117200423.19561-4-michael.zaidman@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:15:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com>
X-Gm-Features: Aa3M54rziRjS6U0BwPczBGgvFPpF8huzNxrtGmfYB6vrk6Lbc_8YUKYY1IO1KN8
Message-ID: <CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: Michael Zaidman <michael.zaidman@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, 
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>, 
	Germain Hebert <germain.hebert@ca.abb.com>, Christina Quast <contact@christina-quast.de>, 
	Rio Liu <rio@r26.me>, Bruno Giacomazzi <brunoceg1@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 9:05=E2=80=AFPM Michael Zaidman
<michael.zaidman@gmail.com> wrote:

> Add gpiochip support for the FT260 multifunctional pins, including
> GPIO2/GPIOA/GPIOG function selection via sysfs, and enable the
> available GPIOs according to the active UART mode.
(...)
> +/* Multi-function pin functions */
> +enum {
> +       FT260_MFPIN_GPIO                =3D 0x00,
> +       FT260_MFPIN_SUSPOUT             =3D 0x01,
> +       FT260_MFPIN_PWREN               =3D 0x02,
> +       FT260_MFPIN_TX_ACTIVE           =3D 0x03,
> +       FT260_MFPIN_TX_LED              =3D 0x04,
> +       FT260_MFPIN_RX_LED              =3D 0x05,
> +       FT260_MFPIN_BCD_DET             =3D 0x06,
> +};

This is clearly pin multiplexing, by the textbook.

> +/* GPIO groups */
> +#define FT260_GPIO_WAKEUP              FT260_GPIO_3
> +#define FT260_GPIO_I2C_DEFAULT         (FT260_GPIO_0 | FT260_GPIO_1)
> +#define FT260_GPIO_UART_RX_TX          (FT260_GPIO_C | FT260_GPIO_D)
> +#define FT260_GPIO_UART_DCD_RI         (FT260_GPIO_4 | FT260_GPIO_5)
> +#define FT260_GPIO_UART_RTS_CTS                (FT260_GPIO_B | FT260_GPI=
O_E)
> +#define FT260_GPIO_UART_DTR_DSR                (FT260_GPIO_F | FT260_GPI=
O_H)
> +#define FT260_GPIO_UART_MODE_0_SET     (FT260_GPIO_UART_RX_TX | \
> +                                        FT260_GPIO_UART_DCD_RI | \
> +                                        FT260_GPIO_UART_RTS_CTS | \
> +                                        FT260_GPIO_UART_DTR_DSR)
> +#define FT260_GPIO_UART_MODE_1_SET     FT260_GPIO_UART_DTR_DSR
> +#define FT260_GPIO_UART_MODE_2_SET     FT260_GPIO_UART_RTS_CTS
> +#define FT260_GPIO_UART_MODE_3_SET     (FT260_GPIO_UART_RTS_CTS | \
> +                                        FT260_GPIO_UART_DTR_DSR)
> +#define FT260_GPIO_UART_MODE_4_SET     FT260_GPIO_UART_MODE_3_SET
> +#define FT260_GPIO_UART_DEFAULT                FT260_GPIO_UART_MODE_0_SE=
T
> +#define FT260_GPIO_UART_MODE_1_CLR     (FT260_GPIO_UART_RX_TX | \
> +                                        FT260_GPIO_UART_RTS_CTS)
> +#define FT260_GPIO_UART_MODE_2_CLR     (FT260_GPIO_UART_RX_TX | \
> +                                        FT260_GPIO_UART_DTR_DSR)
> +#define FT260_GPIO_UART_MODE_3_CLR     FT260_GPIO_UART_RX_TX
> +#define FT260_GPIO_UART_MODES          5

Pretty elaborate as well.

> -#define FT260_BYTE_ATTR_STORE(name, reptype, req)                       =
      \
> +#define FT260_BYTE_ATTR_STORE(name, reptype, req, func)                 =
              \
>                 FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, re=
q,    \
> -                                u8, u8, kstrtou8)
> +                                u8, u8, kstrtou8, func)
>
> -#define FT260_WORD_ATTR_STORE(name, reptype, req)                       =
      \
> +#define FT260_WORD_ATTR_STORE(name, reptype, req, func)                 =
              \
>                 FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, re=
q,    \
> -                                __le16, u16, kstrtou16)
> +                                __le16, u16, kstrtou16, func)
>
>  FT260_SSTAT_ATTR_SHOW(chip_mode);
>  static DEVICE_ATTR_RO(chip_mode);
> @@ -1067,27 +1533,46 @@ static DEVICE_ATTR_RO(suspend_status);
>  FT260_SSTAT_ATTR_SHOW(hid_over_i2c_en);
>  static DEVICE_ATTR_RO(hid_over_i2c_en);
>
> +FT260_SSTAT_ATTR_SHOW(gpio2_func);
> +FT260_BYTE_ATTR_STORE(gpio2_func, ft260_set_gpio2_func_report,
> +                     FT260_SELECT_GPIO2_FUNC, ft260_gpio_en_update);
> +static DEVICE_ATTR_RW(gpio2_func);
> +
> +FT260_SSTAT_ATTR_SHOW(gpioa_func);
> +FT260_BYTE_ATTR_STORE(gpioa_func, ft260_set_gpioa_func_report,
> +                     FT260_SELECT_GPIOA_FUNC, ft260_gpio_en_update);
> +static DEVICE_ATTR_RW(gpioa_func);
> +
> +FT260_SSTAT_ATTR_SHOW(gpiog_func);
> +FT260_BYTE_ATTR_STORE(gpiog_func, ft260_set_gpiog_func_report,
> +                     FT260_SELECT_GPIOG_FUNC, ft260_gpio_en_update);
> +static DEVICE_ATTR_RW(gpiog_func);
> +
>  FT260_SSTAT_ATTR_SHOW(power_saving_en);
>  static DEVICE_ATTR_RO(power_saving_en);
>
>  FT260_SSTAT_ATTR_SHOW(i2c_enable);
>  FT260_BYTE_ATTR_STORE(i2c_enable, ft260_set_i2c_mode_report,
> -                     FT260_SET_I2C_MODE);
> +                     FT260_SET_I2C_MODE, ft260_gpio_en_update);
>  static DEVICE_ATTR_RW(i2c_enable);
>
>  FT260_SSTAT_ATTR_SHOW(uart_mode);
>  FT260_BYTE_ATTR_STORE(uart_mode, ft260_set_uart_mode_report,
> -                     FT260_SET_UART_MODE);
> +                     FT260_SET_UART_MODE, ft260_gpio_en_update);
>  static DEVICE_ATTR_RW(uart_mode);
>
> +FT260_BYTE_ATTR_STORE(uart_dcd_ri, ft260_set_uart_dcd_ri_report,
> +                     FT260_ENABLE_UART_DCD_RI, ft260_gpio_en_update);
> +static DEVICE_ATTR_WO(uart_dcd_ri);
> +
>  FT260_SSTAT_ATTR_SHOW(clock_ctl);
>  FT260_BYTE_ATTR_STORE(clock_ctl, ft260_set_system_clock_report,
> -                     FT260_SET_CLOCK);
> +                     FT260_SET_CLOCK, ft260_attr_dummy_func);
>  static DEVICE_ATTR_RW(clock_ctl);
>
>  FT260_I2CST_ATTR_SHOW(clock);
>  FT260_WORD_ATTR_STORE(clock, ft260_set_i2c_speed_report,
> -                     FT260_SET_I2C_CLOCK_SPEED);
> +                     FT260_SET_I2C_CLOCK_SPEED, ft260_attr_dummy_func);
>  static DEVICE_ATTR_RW(clock);

Is this a custom sysfs to expose and set pin multiplexing?

I think this hacking needs to stop.

This driver needs to be using proper pin control.

If I was doing this I would spawn a new platform device,
figure out some transport mechanism and create a new
combined pin control and GPIO driver in drivers/pinctrl/* for this.

Since (IIUC) this cannot be re-muxed from a device tree
or similar since it's just some USB dongle, there are two
ways to go about that:

1. Do what I did in
  commit 200e6c6e94fa786e36e4fe33eebf16b822181b99
  "HID: mcp2221: Add module parameter to enfoce GPIO mode"
  and control the mode with a module parameters instead
  of custom sysfs files.

2. Bite the bullet and implement some standardized
  sysfs ABI for pin control for selected groups and functions
  of a pin controller from userspace. No custom stuff.
  This to be done after moving the driver over to
  drivers/pinctrl.

Keeping doing custom sysfs is not going to work.

Yours,
Linus Walleij
