Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024828;
	b=X1dUz0f8fNmKhweDdqAyNY0Dk72nmxYUL2vXex/J8vMIOl0uCeKkACyYdDzyCLc7Cykm
	 gecVNvcAV2q4/F4QRDxS7yp7fUkJ0zBsBeWyhqfY+KpvjJ32F9jJVrqUBqY+FrXdSiHCp
	 K41QPyfGWuGujgY3rgMGHEf3n1LypftUOeD8qx0LJA3SbwDNgEAnoJsqv3+YP8W4n4/XH
	 j3AZAtEoVnI8ltFHdzohvmrQFvahfnwcyzwAE03ZwGminC+u3ua9TwRV8u7NGpHpzbfiL
	 LwLENRAqjmjgWu+tvCMgbW23MQiGJuNfrtUFaIYrFs8rHgNRJ0CyHV41guesChvh8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024828;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=natrgBAPoI/GP8Rc6egQyxJ84t/rzPLOGfH7oZxg+NU=;
	b=kadm5riWCTqKu9KWF8XOiEjrmGka/wRVs84URvv8WEUkv99BomT7/lyXrYRx0IzlyLuj
	 gB8ddm0OCtxfBrmz1XV/81XzscBh3xf9OkOHGhcXLMW81UMTEtL7AlwpNUItqtczYgMZx
	 oo4RfKDTXDjpuo5ZvTCqlmKrBvDzkcKLlNEq+ZA+54zwQev7ZDrxLXqLc4ArGL1i91k4/
	 nemnGtEx+Vka0VpbNAndxZnhR77yMR0Leyd1QC7qpNYW7NwS1YS/EDP9Q94dCYXPrRTWl
	 ecJbB9xyw0tuO8gOIu3hckewj/kvkYrapB97hDwiuVrpNYOrTj9AxLEfvTYVFq2Kbvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=IRtQri3b;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D15606A689
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 21:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D15606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=IRtQri3b
DKIM2-Signature:  i=1; m=1; t=1797024826;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWxlZHNAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:Zc9lNi/HDlqAjBja3mmPbXK4yXTO
   7LNI+ClNJljDAHB+6OKkwtnsSlqLuBc1Y8DU4oDwDMfWacmXC9OPAWNMom1qMahxlTjOHAgQfp9
   Q6FjiucYBynRzfbm90+WRvZZervSVN8FyWjmbvNcQhw6VD2ElySU/ir7ADs8jvz3d0m+riD2rhC
   WstAuy+SKaFRlsR1raz+7TS7SGEjRIS0HPFouj0UdBioBxK/Pk/q7ueUxIc9HornHr1zNPpGi+0
   95z4FEL16Ehl/GIaSSgtcC/FMkWk/zDlkpfP47YeU0H1LX2e0lobJye6SrxZ4p25BEq0yBO47wE
   FnqKwjMyevaLyw==;
Message-Instance:  m=1;
 h=sha256:
   htp0NwQLNuzx8Y2tMSYmX+MMGxCV3lv+j4DrS5lvU2Y=:
   uksBWFmR8tcKMFlyXi3zyN/gTWmXUt5SX85QGvwKThY=,
  sha512:
   Tkrys/yNAqyTPeES1wWjlXaIyU93Uul9uf8xq86OygT97lIHO6y7A6xsoUIl5cXr+1Ho/urv8wNGdIwXMfLyIw==:
   xh/LvRXpU9PhrMLaXhMx0DYCpCXjGP1/HncxYuxvR9c/XZDLgtK0x30yT85PmE62Yi9jDnXTiVI+Yye80J2SLw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797024823; x=1797629623; i=w_armin@gmx.de;
	bh=natrgBAPoI/GP8Rc6egQyxJ84t/rzPLOGfH7oZxg+NU=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=IRtQri3boIFNOSNtxzfElpEzejTudYCtIa3OPiRJjpC+QhI9915AsjORTjVj0ECz
	 jGGIxa5qQdNEBjjGKmoNY+m8DhZoW+HdcF1hUGkNYos0xu1R231lZgO44QuG4clkd
	 NrmV5KEeiAuPhiTwOdeOxFCP57lyIkUqjnd1JBxk35xEKsz+c7PEbZai7j9+JNOPL
	 Pam/+dpQSdNjmMq1qTcFO+Us2P7xz2tqgoNiPPqNRI77aq/3WKsfiAGkcXHpq7WEt
	 yalSPqQl7NemF647MMeKRBJ7IM+0he2GcXm4DKq0zY7zM4Y6QWQSZPu+GL9YvOrab
	 c9KZAFTebM5edtQ5jw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N2mFi-1yYRzO2wKy-00rJ3C; Fri, 11
 Dec 2026 22:33:42 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	i@rong.moe
Subject: [PATCH v5 1/1] leds: multicolor: Adjust maximum subled intensity during initialization
Date: Fri, 11 Dec 2026 22:31:04 +0100
Message-ID: <20261211213336.430872-2-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211213336.430872-1-W_Armin@gmx.de>
References: <20261211213336.430872-1-W_Armin@gmx.de>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:xNYVGta7YwhhTFYbixbX55wERGIStCkJDwoYp3cGPcHj9OKVkSU
 o6VIJjQCsDSXDorHl27JXv5BBCGl3bXu2fPn7FKHXpv1OV+3X4FsACJcNR+JgeM2ssb/BTr
 PlZiqD5EEK2m+kSrr4QDrTSGZUSoxz3IHosX05YWqS3vZm+057EPPdDoCVCOwdickrm0CeE
 q/M3LsR/kk1Cdt4GSGFfQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:qnqR5i4Bv84=;9z5syup8cRxg2mqMiy7EWEpVqBU
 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
 hSHrZJFLHGCIK4z

The maximum brightness of a LED device is fixed after having called
led_classdev_init(), so performing the adjustment during runtime is
no longer necessary.

Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/leds/led-class-multicolor.c | 35 +++++++++++------------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-=
multicolor.c
index 8a74334a801a..3a0be1fe7562 100644
=2D-- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -14,24 +14,6 @@
 #include <linux/uaccess.h>
 #include "leds.h"
=20
-static unsigned int led_mc_get_max_intensity(struct led_classdev_mc *mcle=
d_cdev, size_t index)
-{
-	unsigned int max_intensity;
-
-	/*
-	 * The maximum global brightness value might still be changed by
-	 * led_classdev_register_ext() using devicetree properties. This
-	 * prevents us from changing subled_info[X].max_intensity when
-	 * registering a multicolor LED class device, so we have to do
-	 * this during runtime.
-	 */
-	max_intensity =3D mcled_cdev->subled_info[index].max_intensity;
-	if (max_intensity)
-		return max_intensity;
-
-	return mcled_cdev->led_cdev.max_brightness;
-}
-
 int led_mc_calc_color_components(struct led_classdev_mc *mcled_cdev,
 				 enum led_brightness brightness)
 {
@@ -53,12 +35,10 @@ static ssize_t multi_max_intensity_show(struct device =
*dev,
 {
 	struct led_classdev *led_cdev =3D dev_get_drvdata(dev);
 	struct led_classdev_mc *mcled_cdev =3D lcdev_to_mccdev(led_cdev);
-	unsigned int max_intensity;
 	int len =3D 0;
=20
 	for (int i =3D 0; i < mcled_cdev->num_colors; i++) {
-		max_intensity =3D led_mc_get_max_intensity(mcled_cdev, i);
-		len +=3D sysfs_emit_at(buf, len, "%u", max_intensity);
+		len +=3D sysfs_emit_at(buf, len, "%u", mcled_cdev->subled_info[i].max_i=
ntensity);
 		if (i < mcled_cdev->num_colors - 1)
 			len +=3D sprintf(buf + len, " ");
 	}
@@ -100,7 +80,7 @@ static ssize_t multi_intensity_store(struct device *dev=
,
 	}
=20
 	for (int i =3D 0; i < mcled_cdev->num_colors; i++) {
-		max_intensity =3D led_mc_get_max_intensity(mcled_cdev, i);
+		max_intensity =3D mcled_cdev->subled_info[i].max_intensity;
 		mcled_cdev->subled_info[i].intensity =3D min(intensity_value[i], max_in=
tensity);
 	}
=20
@@ -190,6 +170,17 @@ int led_classdev_multicolor_register_ext(struct devic=
e *parent,
 	if (ret < 0)
 		return ret;
=20
+	/*
+	 * The maximum global brightness value might have been changed by
+	 * led_classdev_init() using devicetree properties. Because of this
+	 * we can only adjust subled_info[X].max_intensity after said function
+	 * was called.
+	 */
+	for (int i =3D 0; i < mcled_cdev->num_colors; i++) {
+		if (!mcled_cdev->subled_info[i].max_intensity)
+			mcled_cdev->subled_info[i].max_intensity =3D led_cdev->max_brightness;
+	}
+
 	led_cdev->dev->type =3D &led_multicolor_device_type;
=20
 	return led_classdev_add(led_cdev, init_data);
=2D-=20
2.56.1

