Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403246;
	b=JrqNmsrI7TL14cKY/oa5+VDbJa9yjFsZqTknpCKsfI4LYBzf9oGL5yIC/JUjJaG6uI6Y
	 h6o9o2GYjOo3XIMM1BqwuESTg+ypWkqsgbZyvdcg8wq+o+Nr0xGna3bYIuf06d5a/bsYa
	 xnRDBdW22qobGw5njGdCz11LBWf3uez+SqaOryNCyXIM2l2jqtkYvpcX4fKpZQBycYrDl
	 eJNIqzVTgnVwti0uZaEhsUzn+4IfWCFW8n8l85zV7enPP/lU0b0JQx4pPjt/PyinbxP0C
	 4WI9/N+viENRLOvBng7wtBu9Rf1eNkOzr3be/2M1ACG9n4Zhi3XQK/VARk1LnByLyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=3Bk+klaim8nvMLRJmeCK2ecIuB3woAUNK2OxBYfoeV4=;
	b=XQ74H540OmgUsDZy6GbkNwnyzCAtyUXLeYy0kBHvxwpXUBs6m5kdGVzfvytPGxjZ1kAs
	 Sqn9HkZFNqSrTlDFgYG8bY9PHVQ+yPBcM9MQKCOYCklAwYir+ZT6k+hfc7wtX6FqDa+Dw
	 9flBqSp3L7g6Xi9rLMlt2QX6FYfUY2eyuHAQ4lL+qkXW/BH2XwqtJxP7Jorh+zUOYrZFD
	 PT7nfknDxhMojnjFrwX/MumGAz1Xz0FAeq/0XgYTqYVt+D5pLVQ7XUsOvYlk3NElYGvBJ
	 +y7EII1O0VBL52X5OkGHJuH2O5QFWK9afCzcTqu+o5HzcsFslWOgb6EdeTdE1B2+IxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=DnXih03t;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BF8606A32C
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 16:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18BF8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=DnXih03t
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 750D8240108
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 17:54:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796403243;
	bh=3Bk+klaim8nvMLRJmeCK2ecIuB3woAUNK2OxBYfoeV4=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=DnXih03t3+eQrEPyC8oa7C8Baja47VRibQE4oApzj69MUFyEvmIDoWddVT5fZN9F3
	 8pwXQc6Z2vH13mEkGurRNy+CzHZh/mM7Ti4N5g0U8MCfP3AVYpwG0yL6d6X+577BJ4
	 YlH9AHSUggD9Lh9Z62jj2bp8uzpTwHKNqlD5jlKu52DJT2ClrX1kWaQBN9eA46waSS
	 +5XdLZgZIrCiSSKa9oXowrAlWOGBup1lQS+1Ab4Gwt9m2dF64qXJ1fR/wqoo744BmC
	 ZV+7dQtk49Zo/VhdNSinJWRb/3yozcS0QyJM60ibP/a2nv/nZZsuxX2D9+ADQd/Fzv
	 rXg45IJildWYA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgyJB4DZbz9rxB;
	Fri,  4 Dec 2026 17:54:02 +0100 (CET)
Message-ID: <f8a7320433227d58450eb4e960e6ca424da1536c.camel@posteo.de>
Subject: Re: [PATCH v2 4/4] leds: Add driver for disk leds in synology
 devices
From: Markus Probst <markus.probst@posteo.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 	conor+dt@kernel.org, lee@kernel.org, ojeda@kernel.org, gary@garyguo.net
Date: Fri, 04 Dec 2026 16:54:03 +0000
In-Reply-To: <sashiko-outbox-249876@kernel.org>
References: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
	 <20261204-synology_disk_leds-v2-4-12815785ff8b@posteo.de>
	 <sashiko-outbox-249876@kernel.org>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-vUx7XAWhJhzbN/CaPMx2"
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


--=-vUx7XAWhJhzbN/CaPMx2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-12-04 at 13:32 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] leds: synology_disk: AB-BA deadlock and lockdep violation in
>   update_modes()
> - [Medium] leds: synology_disk: unused DIM1 register constants fail
>   CONFIG_WERROR builds
> - [Medium] leds: synology_disk: stale brightness after blink_set()
>   breaks multi_intensity
> - [Medium] leds: synology_disk: premature delay and blink state mutation
>   on SMBus error
> - [Low] leds: synology_disk: broken rustdoc link to nonexistent
>   LedAddress symbol
> --
>=20
> commit 060d1125420b5346ac2845d99faa8ee654c4996c
> Author: Markus Probst <markus.probst@posteo.de>
>=20
> leds: Add driver for disk leds in synology devices
>=20
> This commit adds a Rust I2C multicolor LED driver for the ATmega1608 disk
> LED controller used in Synology NAS devices, along with Kconfig, Makefile=
,
> and MAINTAINERS entries.
>=20
> > diff --git a/drivers/leds/leds_synology_disk.rs b/drivers/leds/leds_syn=
ology_disk.rs
> > new file mode 100644
> > index 0000000000000..6ae60bc89cac8
> > --- /dev/null
> > +++ b/drivers/leds/leds_synology_disk.rs
>=20
> [ ... ]
>=20
> > +//! The controller has 6 8-bit i2c registers for led modes. See [`LedA=
ddress`].
>=20
> [Severity: Low]
> This rustdoc link points to LedAddress, which does not exist in this
> module and triggers a broken_intra_doc_links warning.  Should this
> reference Modes or LedAddressData instead?
true positive.

>=20
> [ ... ]
>=20
> > +    DIM0_DELAY: u8 @ 0x02;
> > +    DIM0_BRIGHTNESS: u8 @ 0x03;
> > +    DIM1_DELAY: u8 @ 0x04;
> > +    DIM1_BRIGHTNESS: u8 @ 0x05;
>=20
> [Severity: Medium]
> Will DIM1_DELAY and DIM1_BRIGHTNESS break builds with CONFIG_WERROR=3Dy o=
r
> W=3De?
>=20
> The register! macro expands these into private const items without
> #[allow(dead_code)], and neither constant is referenced in the driver.
> Adding #[expect(dead_code)] (as done on LedMode::Dim1) or removing them
> would avoid dead_code warnings becoming build errors.
It doesn't, but I removed it anyway now.

>=20
> [ ... ]
>=20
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
>=20
> [Severity: Medium]
> Can writing multi_intensity cancel hardware blinking and turn the LED off
> when blinking starts from brightness 0?
>=20
> After probe (or after switching triggers in __led_trigger_set()),
> led_cdev->brightness is 0.  When blink_set() enables hardware blinking an=
d
> returns Ok(()), led_blink_setup() leaves LED_BLINK_SW clear and does not
> update led_cdev->brightness.  A later sysfs write to multi_intensity then
> re-applies that stale brightness:
>=20
> drivers/leds/led-class-multicolor.c:multi_intensity_store() {
>     ...
> 	if (!test_bit(LED_BLINK_SW, &led_cdev->work_flags))
> 		led_set_brightness(led_cdev, led_cdev->brightness);
>     ...
> }
>=20
> That calls brightness_set(0), which clears *blink and turns all subleds
> off.  The same desynchronization happens in the delay_on =3D=3D 0 and
> delay_off =3D=3D 0 branches above, since returning Ok(()) without updatin=
g
> led_cdev->brightness leaves subsequent multi_intensity writes replaying
> the old on/off state.
The described behaviour is not an issue specific to this driver.

False positive.

>=20
> [Severity: Medium]
> Should *delay_on and *delay_off in blink_set() only be overwritten after
> update_modes() succeeds?
>=20
> When blink_set() returns an error, led_blink_setup() falls back to
> led_set_software_blink(led_cdev, *delay_on, *delay_off).  Setting both to
> 90 before the fallible SMBus write discards the caller's requested delays
> (and the 500 ms default when both were 0), driving a 90 ms software blink
> timer onto an already failing I2C bus.
>=20
> Similarly, clearing *blink =3D false before update_modes()? in
> brightness_set() and the two zero-delay branches of blink_set() leaves th=
e
> cached blink flag out of sync with the hardware registers if the SMBus
> write fails.
Edge case, but true positive.

>=20
> [ ... ]
>=20
> > +    fn update_modes<F: FnMut(&led::MultiColorSubLed) -> LedMode>(
> > +        self: &led::MultiColorDevice<'_, Self>,
> > +        mut func: F,
> > +    ) -> Result<()> {
> > +        let mut guards =3D core::array::from_fn::<_, LED_ADDRESSES, _>=
(|_| None);
> > +
> > +        for (subled, subled_info) in self.subleds.iter().zip(self.subl=
eds()) {
> > +            let (_, goal, _) =3D guards[subled.addr.addr.index()].get_=
or_insert_with(|| {
> > +                let guard =3D subled.addr.data.lock();
> > +                (subled.addr.addr, *guard, guard)
> > +            });
> > +            let mode =3D (func)(subled_info);
> > +
> > +            *goal =3D match *subled.id {
> > +                0 =3D> goal.with_led1(mode),
> > +                1 =3D> goal.with_led2(mode),
> > +                2 =3D> goal.with_led3(mode),
> > +                3 =3D> goal.with_led4(mode),
> > +                _ =3D> unreachable!(),
> > +            };
> > +        }
> > +
> > +        let io =3D self.client.smbus_io();
> > +        for (addr, goal, mut current) in guards.into_iter().flatten() =
{
> > +            if goal !=3D *current {
> > +                io.try_write(addr, goal).inspect_err(|err| {
> > +                    dev_err!(
> > +                        self.client.as_ref(),
> > +                        "failed to write {:#2x}: {err:?}\n",
> > +                        addr.offset()
> > +                    );
> > +                })?;
> > +                *current =3D goal;
> > +            }
> > +        }
> > +        Ok(())
> > +    }
>=20
> [Severity: High]
> Can update_modes() cause an ABBA deadlock and trigger a lockdep recursive
> locking splat when a multicolor LED spans two mode registers?
>=20
> probe() stores subleds in raw DT child order without sorting by register
> index, and update_modes() holds every acquired LedAddressData::data mutex
> simultaneously across the blocking SMBus writes.  Because LED callbacks c=
an
> run concurrently (for example led_delay_on_store() calling led_blink_set(=
)
> synchronously in sysfs context while leds_wq runs set_brightness_delayed(=
)),
> two LEDs referencing the same two registers in opposite DT order deadlock=
:
>=20
> CPU0                              CPU1
> ----                              ----
> lock(&addrs[0].data)
>                                   lock(&addrs[1].data)
> lock(&addrs[1].data)
>                                   lock(&addrs[0].data)
>=20
>  *** DEADLOCK ***
>=20
> CPU0: led_delay_on_store() -> led_blink_set() -> update_modes()
> CPU1: set_brightness_delayed() -> brightness_set() -> update_modes()
>=20
> In addition, init() creates all six mutexes with a single new_mutex!()
> call in a loop, so they share one static lockdep class; even a single
> multicolor LED spanning two registers will trigger a lockdep recursive
> locking warning on the second lock().
>=20
> Since each register is written in an independent SMBus transfer, using a
> single shared Mutex<[Modes; LED_ADDRESSES]> (or locking and writing one
> register at a time) avoids the deadlock, the lockdep warning, and holding
> multiple register locks across blocking I/O.
true positive.

--=-vUx7XAWhJhzbN/CaPMx2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsS8CobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPS7UgP/j/F27+eExSPeM/lHnQi
RNrO53UqsFjLt4vcYy5maHu+nLQXgF36Y/7QhGB4jmdbnL9JcAMaLqz35EhUkc7x
fvf4CRgzWLg47BJOkFHlJKsg/7+GIazhuRQvm1bqhqtV61s7cEOQCzbZNWm/O3AK
aJMlbGMoMGW9gs85duJb9ygqzybGQ/lkirJVepsovrJI88hIhXUTv9vV3ug9Sknv
wdhEoU768NZU7CzDbNVPjj0y93tGwjc7AZkkajBBw+othg9eNK9a76eOOjkmiRRg
gKQptepjGB8IjszpzKpiT68t1xz+a2aYGcglYW4IZAUOD+OvoXCQp9AvDoTjKDPC
rAxdKa9T15Mci14ks6ker77MOL8iQUltVwzcxB0khXQo2QGbyjiYEsvVZUKwBLSq
xIbIik+m71PoZgjVGF4qWltFUbMDu/df3p2p2isvdosRZFM4BV0EeF6gv59VI7g4
idRxXcSsdJWX/nsruUBQAzTwnUrRRX0+xDgVLWukvV/DuiUNL260mAvXUY12DH2Y
EL+5RhBYGtqHSgEaaOyplUAhKFVR362QXR4iQajXHOhn8PDkRwdd+gkUVJeZKI8w
bHu01lchGGqJvLvppnb/nAPBVKyQj+YNUZq97PWtWe7xU9P+Xtnj4GtDP7mTJsLN
bjap9zcIxFYRWorwa4AhKUC5
=XfzG
-----END PGP SIGNATURE-----

--=-vUx7XAWhJhzbN/CaPMx2--
