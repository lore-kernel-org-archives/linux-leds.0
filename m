Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226448;
	b=s15cX/wIvhYwLTYDO6WaHjhWE05PfCw1/I/SX8ES+JM1Q37lZ0QmzYdUsJ4WL03LH0KJ
	 597l2r0fOA8/9p2KN3MZw7YbZxKVwyUVMPJC94fA1urwolM5WQqTdx/0j4iK/Uu7PIg9E
	 SZY6QDFfWKGsBNKxrPpATBTCiUYWo/nsk0l22XFGszvP5NfiDoQvpjE6jP5EmjGYImAcq
	 OqbMkDZTdO/iv9thsioE0crqDaKbPOm7g9zpImKCydjWAiwkSkcDekdQbSfWe7diP5I24
	 hSgjjy0rQxVe2z13y7iIeRnGiVq5H6dNpQLKq4d9KgRjw21baccFbNJnyiJMrlBwElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=N3ZbycpkbbtmZPHoo+AydphicAZL1BJHU/p93eB8Z4w=;
	b=ZMGKe+Ajq/zGkdwDyJMuFsk7Ny0YvsgA4xfGEHOdqs0OZL7VUZ07BFLK8O/IK92znObf
	 4/Ni75lz8gccgW0DhnJsmBcSMJJ9NbjVu1ZWqMmmcaKU3jDdRHF2P3d5M1ltqaQt2E9GH
	 xftePh43IjrlZUkSWbsyb+4O+5XzFyKTehrVAYNn9sV38k0COTIiF6zH8ZxvpyEv8KtjK
	 e3/h4a+Ew4gGUoC4AB0KOAlt7FUweNuBfXxtFIP8HoQBcLz+zTdWMUkel1W7K/pyzAcd6
	 s8QgSNKFDBHScLKQfy32xOhKN+GD/l3LjCMgdiCAyUO4odr3q/hmXHeZVZCs5fnOV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=TSvqfjEv;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7D3606A322
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 15:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=TSvqfjEv
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 0C8B9240106
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 16:47:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796226445;
	bh=N3ZbycpkbbtmZPHoo+AydphicAZL1BJHU/p93eB8Z4w=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=TSvqfjEvpF4Ea5QOLR/tKljoOjNi9Es5OLC7Ri7cmNjuvL3auaup/tyMMGYsF5BEW
	 paZKowgFWJitbV/6DonZT/l9qK8gU7+IJ2y7QcqzR34MrSN9PnDdRq+Y5imkJrbdgl
	 M7QooqV5nNexYRANrJdt9Zu1Oe45/K/Np5UWbsiTtzpnWX2FO20MiWf8JxF4A8Raaj
	 2pwOZA1V38OL2S8My9qfQ46IWhycfpM/yvc7Qbz/7xJiGwS3suOdILltcVhYcwSNbr
	 1j7AP6z8+AUVMm6yz6RvaUL/bpIoD0Rpjai7KKBz/cldgFI9hCfJJb/ocftOygb8hn
	 SooX0Y5LZnQMQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jfhwC1yGqz9rxR;
	Wed,  2 Dec 2026 16:47:23 +0100 (CET)
Message-ID: <01445de680692f42c7ad5a4603dfd5d4f379ae45.camel@posteo.de>
Subject: Re: [PATCH 2/2] leds: add driver for disk leds in synology devices
From: Markus Probst <markus.probst@posteo.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 	conor+dt@kernel.org, lee@kernel.org, ojeda@kernel.org, gary@garyguo.net
Date: Wed, 02 Dec 2026 15:47:24 +0000
In-Reply-To: <sashiko-outbox-246118@kernel.org>
References: <20261202-synology_disk_leds-v1-0-53249fd3a2ad@posteo.de>
	 <20261202-synology_disk_leds-v1-2-53249fd3a2ad@posteo.de>
	 <sashiko-outbox-246118@kernel.org>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-8+idQLsxJR3o1POfXv4i"
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-8+idQLsxJR3o1POfXv4i
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-02 at 15:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] leds: synology_disk: missing I2C=3Dy Kconfig dependency breaks
>   modular I2C build
> - [Medium] leds: synology_disk: uninitialized mode registers desync
>   cache in probe()
> - [Medium] leds: synology_disk: premature register clear in unbind()
>   before LED drop
> - [Medium] leds: synology_disk: multi_intensity write cancels hardware
>   blink_set()
> - [Low] leds: synology_disk: unsorted Makefile entry and non-standard
>   commit subject
> --
>=20
> commit 89384e625f4f23cc76bff85dcf0243a699d6bc61
> Author: Markus Probst <markus.probst@posteo.de>
>=20
> leds: add driver for disk leds in synology devices
>=20
> This commit adds a Rust I2C LED driver for the Atmega1608 disk LED
> controller used in Synology NAS devices.
>=20
> > diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
> > index 7ec2c8d785426..34cf2a3f0baca 100644
> > --- a/drivers/leds/Kconfig
> > +++ b/drivers/leds/Kconfig
> > @@ -332,6 +332,15 @@ config LEDS_WRAP
> >  	help
> >  	  This option enables support for the PCEngines WRAP programmable LED=
s.
> > =20
> > +config LEDS_SYNOLOGY_DISK
> > +	tristate "LED Support for disk leds used in Synology devices"
> > +	depends on LEDS_CLASS && LEDS_CLASS_MULTICOLOR
> > +	depends on I2C
>=20
> [Severity: Medium]
> Should this depend on I2C=3Dy rather than I2C?
>=20
> The Rust I2C abstractions in rust/kernel/lib.rs are only built when
> CONFIG_I2C=3Dy:
>=20
> rust/kernel/lib.rs {
>     ...
> #[cfg(CONFIG_I2C =3D "y")]
> pub mod i2c;
>     ...
> }
>=20
> When CONFIG_I2C=3Dm and CONFIG_LEDS_SYNOLOGY_DISK=3Dm, compiling this dri=
ver
> fails with unresolved imports for kernel::i2c and
> kernel::module_i2c_driver!.
>=20
> > diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
> > index 4d4b089156e24..466549f65f9ca 100644
> > --- a/drivers/leds/Makefile
> > +++ b/drivers/leds/Makefile
> > @@ -101,6 +101,7 @@ obj-$(CONFIG_LEDS_UPBOARD)		+=3D leds-upboard.o
> >  obj-$(CONFIG_LEDS_WM831X_STATUS)	+=3D leds-wm831x-status.o
> >  obj-$(CONFIG_LEDS_WM8350)		+=3D leds-wm8350.o
> >  obj-$(CONFIG_LEDS_WRAP)			+=3D leds-wrap.o
> > +obj-$(CONFIG_LEDS_SYNOLOGY_DISK)	+=3D leds_synology_disk.o
>=20
> [Severity: Low]
> This isn't a bug, but the LED Platform Drivers section of
> drivers/leds/Makefile asks to be kept sorted alphabetically (between
> CONFIG_LEDS_SUNFIRE and CONFIG_LEDS_SYSCON).  Also, LED subsystem commit
> subjects normally follow the "leds: <driver>: <Capitalized description>"
> convention.
>=20
> > diff --git a/drivers/leds/leds_synology_disk.rs b/drivers/leds/leds_syn=
ology_disk.rs
> > new file mode 100644
> > index 0000000000000..1f339e2e429e5
> > --- /dev/null
> > +++ b/drivers/leds/leds_synology_disk.rs
> [ ... ]
> > +    fn probe<'bound>(
> > +        idev: &'bound I2cClient<Core<'_>>,
> > +        _id_info: Option<&'bound Self::IdInfo>,
> > +    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
> [ ... ]
> > +        let addr =3D Arc::new(
> > +            KBox::pin_slice::<_, _, Error, Error>(
> > +                |index| {
> > +                    try_pin_init!(LedAddressData {
> > +                        addr: LedAddress::VALUES[index],
> > +                        data <- new_mutex!(0u8),
> > +                    })
> > +                },
> > +                LedAddress::VALUES.len(),
> > +                GFP_KERNEL,
> > +            )?,
> > +            GFP_KERNEL,
> > +        )?;
> [ ... ]
> > +        idev.smbus_io()
> > +            .try_write8(0, 0x01)
> > +            .inspect_err(|err| dev_err!(dev, "unable to remove led mas=
k: {err:?}\n"))?;
> > +
> > +        Ok(SynologyDiskLedDriver { _leds: leds })
> > +    }
>=20
> [Severity: Medium]
> Can LedAddressData::data start out of sync with the hardware mode
> registers 0x06..=3D0x0B in probe()?
>=20
> LedAddressData::data is initialized to 0u8, and probe() unmasks register
> 0x01 without clearing or reading registers 0x06..=3D0x0B.  If the
> bootloader or a previous boot left non-zero mode bits in 0x06..=3D0x0B,
> those physical LEDs turn on or blink as soon as 0x01 is unmasked while
> their LED class devices report brightness 0.  Calling brightness_set(0)
> then cannot turn them off because update_modes() skips the SMBus write
> when goal =3D=3D *current (0 =3D=3D 0).
>=20
> > +
> > +    fn unbind<'bound>(dev: &'bound I2cClient<Core<'_>>, _this: Pin<&Se=
lf::Data<'bound>>) {
> > +        let _ =3D dev
> > +            .smbus_io()
> > +            .try_write8(1, 0x01)
> > +            .inspect_err(|err| dev_err!(dev.as_ref(), "unable to set l=
ed mask: {err:?}\n"));
> > +
> > +        for addr in LedAddress::VALUES {
> > +            let _ =3D dev
> > +                .smbus_io()
> > +                .try_write8(0, addr as usize)
> > +                .inspect_err(|err| {
> > +                    dev_err!(
> > +                        dev.as_ref(),
> > +                        "Unable to turn off leds at address {:#2x}: {e=
rr:?}\n",
> > +                        (addr as u8)
> > +                    )
> > +                });
> > +        }
> > +    }
> > +}
>=20
> [Severity: Medium]
> Does unbind() clear hardware registers before _leds are unregistered?
>=20
> In the Rust driver lifecycle, i2c::Adapter::remove_callback() runs
> unbind() before Registration::post_unbind_callback() drops
> SynologyDiskLedDriver and its _leds vector.  While unbind() writes
> registers 0x01 and 0x06..=3D0x0B without locking or updating
> LedAddressData::data, active triggers or sysfs writes can still call
> update_modes() concurrently.  Then, when post_unbind_callback() drops
> each MultiColorDevice, led_classdev_unregister() calls brightness_set(0)
> -> update_modes(), which compares against the stale pre-unbind cache in
> LedAddressData::data and writes stale non-zero bits of sibling LEDs
> sharing a register back to hardware.
>=20
> [ ... ]
>=20
> > +#[vtable]
> > +impl led::LedOps for Led<'_> {
> > +    type Mode =3D led::MultiColor;
> > +    const BLOCKING: bool =3D true;
> > +    const MAX_BRIGHTNESS: u32 =3D 1;
> > +
> > +    fn brightness_set<'bound>(
> > +        self: &led::MultiColorDevice<'bound, Self>,
> > +        brightness: u32,
> > +    ) -> Result<()> {
> > +        let mut blink =3D self.blink.lock();
> > +
> > +        if brightness =3D=3D 0 {
> > +            *blink =3D false;
> > +        }
> > +
> > +        self.update_modes(|subled_info| {
> > +            if subled_info.brightness() =3D=3D 0 {
> > +                LedMode::Off
> > +            } else if *blink {
> > +                LedMode::Dim0
> > +            } else {
> > +                LedMode::On
> > +            }
> > +        })?;
> > +
> > +        Ok(())
> > +    }
> > +
> > +    fn blink_set<'bound>(
> > +        self: &led::MultiColorDevice<'bound, Self>,
> > +        delay_on: &mut usize,
> > +        delay_off: &mut usize,
> > +    ) -> Result<()> {
> > +        let mut blink =3D self.blink.lock();
> > +        if *delay_on =3D=3D 0 && *delay_off !=3D 0 {
> > +            *blink =3D false;
> > +            self.update_modes(|_subled_info| LedMode::Off)?;
> > +            return Ok(());
> > +        }
> > +        if *delay_off =3D=3D 0 && *delay_on !=3D 0 {
> > +            *blink =3D false;
> > +            self.update_modes(|subled_info| {
> > +                if subled_info.intensity() =3D=3D 0 {
> > +                    LedMode::Off
> > +                } else {
> > +                    LedMode::On
> > +                }
> > +            })?;
> > +            return Ok(());
> > +        }
> > +
> > +        *delay_on =3D 90;
> > +        *delay_off =3D 90;
> > +
> > +        self.update_modes(|subled_info| {
> > +            if subled_info.intensity() =3D=3D 0 {
> > +                LedMode::Off
> > +            } else {
> > +                LedMode::Dim0
> > +            }
> > +        })?;
> > +        *blink =3D true;
> > +
> > +        Ok(())
> > +    }
> > +}
>=20
> [Severity: Medium]
> Does writing to multi_intensity while hardware blinking is active turn
> the LED off instead of changing its color?
>=20
> When blink_set() enables hardware blinking (for example when the timer
> trigger is attached), led_blink_setup() does not set LED_BLINK_SW and
> leaves led_cdev->brightness at 0.  A later write to multi_intensity runs:
>=20
> drivers/leds/led-class-multicolor.c:multi_intensity_store() {
>     ...
> 	if (!test_bit(LED_BLINK_SW, &led_cdev->work_flags))
> 		led_set_brightness(led_cdev, led_cdev->brightness);
>     ...
> }
>=20
> Because led_cdev->brightness is 0, this calls Led::brightness_set(0),
> which sets *blink =3D false and turns all sub-LEDs off.  Likewise, handli=
ng
> *delay_on =3D=3D 0 or *delay_off =3D=3D 0 directly in blink_set() instead=
 of
> letting led_set_software_blink() update led_cdev->brightness leaves
> led_cdev->brightness stale when multi_intensity is written later.

Everything except the last is a true positive.


--=-8+idQLsxJR3o1POfXv4i
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsQPYobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSRS8P/24mmFDTs5Jy2h9a1tNS
8hliEo0DYJ79JFwtW1eMZpa1ibgiAsQhU097U6ShZVfcazYKcJd15aAMFkvhvf2Y
Dvufr595zldmCtCE9MmWpfIkf1S/74ZQFGOjYP9RgjtL/mKfXjrWxZheg67bQFo9
5Yp5p2Dv5OUUKS6eAzd/hMdKp0Q+IQ31UYM659FT549wc0ZqGT5ZMDOJtIyUSmhz
wXCcROPIJQX8bvRsVkIAziFHuXYv0aczjNcl76Ohty8ffJKhkAyqUyY43BjkPmUc
kvw2BYiEWmtv9FSTVJ/30/pTlX41hpxq97D5jdPhBZ3dm3POsqGLnwtRWtJIusEc
7bl7hsl5cVag/nW047JgZIM1+DIyyIemUsdqL973Iot/A2JeOtNBwjMVnpHivIGk
3VdFmI5yu0uIhl4IVPKzZOyNEDJDnuGKyoyMyXmpTOO01OtYlUEFOpVSZpoJ5CX1
rRD9zh1mKb4TZpo1/OBLnFioqjFwun5kWIKPfBxjwS6iYRuCzkjwTP+QNOuefF2R
HBAvEFCn8AmgFnqv24dsfbJxubHL1BL6UbAoCl1HYZ38/QzdW11MY1JMmAfWDqT0
sfobkVpda5+hbAOjY55UyIJSCkQHye38fEjCoZJXzLibPeckror4Q5q5/FlmoN9S
2GkvJhxHdVVzoMYlzmqyT9D2
=jQdK
-----END PGP SIGNATURE-----

--=-8+idQLsxJR3o1POfXv4i--
