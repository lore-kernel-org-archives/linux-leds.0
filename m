Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023241;
	b=jHAhO31uL/Spj9//PJbaFfTg31B1AZNJhibQ/Qzd91V+3ItUtf/GVxDhyEK+Pcw9COA7
	 0q4tc4iHa24wCOY3CNiwmNeZfhPVZ+7y6k9Zb6S/HqOtJ3h2JmYmtm9fSQQlwCTILSML5
	 LzHzvwYeonkG5y2wraeVk1THKcNTIYFl3jzQjAen+ic14YMGccCBiBaNcNIf1Sgf6xjE8
	 YVaY0DlXXrbQsV8ZprFimgS3Hqy+swMvMrpdRS7JMkhHn/v8UdDzy7vIRiTQUSGo6LFDr
	 JMMhoVU0m6AJwRJ+ZQI+Ruhmj1iwW88+jDX82kzkzqB8CuPU24XWnc04ljYrUCDWXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023241;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=cHGsT66y8JS1bPIwYfq+fFwprDSw355XSX7SwmEMVew=;
	b=jiqBmW9k+sLf8w/awjBQeSPJTdfOGwXLtR3fbz9o3RoGtaJN0ouXKa381kiEBctsgA8W
	 ATlxjXrp75ecA9n+7aut5BhFGv1zTvMJ1Q/H1H3zPupC58HOzZ+1H2xBoGpYRBdDs4tqE
	 c0Uji/nU8ZLCoMF4kNafTb4QNBxBA7x4l1UB3V8uZHMKatpGGtaDY7DH163H5+yLX+W9q
	 akyLs17D8ooZ/foy5w/KOyyKqKdOrRGycu0+oJZiWxaXwEU0apwDD9TmlBgEuZzpU+CJl
	 sbbjfNgvSqwS7VCUdwL37Qqu2/4W++yhpew7v6ekbtaju4p/52MY29nRZWM1cBJPzJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=IcxQ4ApS;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17F0606A33B
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 21:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17F0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=IcxQ4ApS
DKIM2-Signature:  i=1; m=1; t=1797023238;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWxlZHNAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:Q3X6bqSEnmLwlwWA34XX5BqjWJZh
   xi550y4WgVKhYrRCfp7FxuD1beo7brD4t7EVrwRUgNkJ9DNTGPsBM4mLod033FnmKCQY/HvNM92
   BVB0EGfyLT1bai/x/wjGyGp1V55RXiH8Z50S+zR13ktcEXiVd0Pb+5f+WE2GKpoqvkwL81AcvTY
   /GZdafFzMLf74d1qbtykRXJP0g8zgGHTW+vffiPQmwZru2M7fFxoly4j5LEISL7BLM5cqvHAHPf
   TJPdEUVn5F/NsHwQUxYGwRd8e1pRcLx6FrK9NHNAMeTjFxMTsw31qK/XAgmQvVUD/z9OOHDbaC5
   +Ce1dQBY8SMtzQ==;
Message-Instance:  m=1;
 h=sha256:
   lQ4q9g4SaZRsMhrOTDr0DRbK/6Yt0i97c9VYmywrGs8=:
   pAOwgTjvnRBndelg5ALmoDLNz9XyaxkJnGB46Jzt+x8=,
  sha512:
   qU12yXSYm7HSuNReWAfRDCcYq1rbOOzXfvtmL8lYYsdXyt6Fdf5u2i9PHSjLMUB2dN9SrtsLRlJVQkCaxSe0zg==:
   gTUntZVgM/+DKq/40HGkB8FxtPqQqSzUj9SWuk4+NkYz6dGCrGnv21ROYj5q0i5+RFWw+I2tELDC+spU8Azl8A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797023226; x=1797628026; i=w_armin@gmx.de;
	bh=cHGsT66y8JS1bPIwYfq+fFwprDSw355XSX7SwmEMVew=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=IcxQ4ApSymZOaIQnTDouHE/+6kRJgjYB4BRaH4G69OmZswcvgfUsXhHkDqnTCSxg
	 /WvIJo/8AZsdOLR6V4W5vZt3eTHqS+BcmnckOYfKDKspeXMcyUDJruL7Et0OoeO9E
	 SxLVYoBmMfkYOe/sPlpeVxhhiNf0rAFcfpdZCCt9TmTE5zKwzv0SBAd7MydeXRV2H
	 /DLOv72z0B7RxGKcBIrDt7Kt9jaJB1Qz36HimHpcKGDLxcZJ0VS410luu+jsLj4Zy
	 9hq+139JjMQ6ZOJtAkfg3XUn1qr/kaXtX571gjCQcSswosFNVyoWOUqRKkwN8GNOP
	 qCvpgHIQE7jfb8GXBw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MUowV-1y2h5f0NX7-00QnqZ; Fri, 11
 Dec 2026 22:07:06 +0100
Message-ID: <a320d9d9-e413-4ea9-a217-02f10ef7bc0a@gmx.de>
Date: Fri, 11 Dec 2026 22:07:05 +0100
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/10] leds: multicolor: Adjust maximum subled
 intensity during initialization
To: Lee Jones <lee@kernel.org>
Cc: pavel@kernel.org, linux-leds@vger.kernel.org,
 linux-kernel@vger.kernel.org, i@rong.moe
References: <20261128135954.186682-1-W_Armin@gmx.de>
 <20261128135954.186682-11-W_Armin@gmx.de>
 <179683648047.3334.5336668104758572836@kernel.org>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <179683648047.3334.5336668104758572836@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:ZTAby3LB0L6yxDo85mwRWfe9yl6hWjjYaCxFHYSDxfs5n/BWz/+
 MPj4Oov6Nh2HNHhTDJTjf85GKia0jW375EvWkKdQUEAisYCY31HneDq0n6ih4/KrjXFyB7q
 8cEKm0O6seWbLLIcwsI/JR+ZPFU4LQpnuBNU9Mfg0q2OwMr0ZUSilePq9QNFm6sKc/SHP4L
 ZEs+6WnpinOmmdsSwdNEQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:qBlhRT9Vvis=;PhByQ4bP2giAnm9MoNcNpJvhOth
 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
 qulIpC9CTDEGpMa

Am 09.12.26 um 18:16 schrieb Lee Jones:

> On Sat, 28 Nov 2026, Armin Wolf wrote:
>
>> The maximum brightness of a LED device is fixed after having called
>> led_classdev_init(), so performing the adjustment during runtime is
>> no longer necessary.
>>
>> Reviewed-by: Rong Zhang <i@rong.moe>
>> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
>> ---
>>   drivers/leds/led-class-multicolor.c | 39 +++++++++++------------------
>>   1 file changed, 15 insertions(+), 24 deletions(-)
>>
>> diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
>> index 8a74334a801a..5b671daf700d 100644
>> --- a/drivers/leds/led-class-multicolor.c
>> +++ b/drivers/leds/led-class-multicolor.c
>> @@ -14,24 +14,6 @@
>>   #include <linux/uaccess.h>
>>   #include "leds.h"
>>
>> -static unsigned int led_mc_get_max_intensity(struct led_classdev_mc *mcled_cdev, size_t index)
>> -{
>> -	unsigned int max_intensity;
>> -
>> -	/*
>> -	 * The maximum global brightness value might still be changed by
>> -	 * led_classdev_register_ext() using devicetree properties. This
>> -	 * prevents us from changing subled_info[X].max_intensity when
>> -	 * registering a multicolor LED class device, so we have to do
>> -	 * this during runtime.
>> -	 */
>> -	max_intensity = mcled_cdev->subled_info[index].max_intensity;
>> -	if (max_intensity)
>> -		return max_intensity;
>> -
>> -	return mcled_cdev->led_cdev.max_brightness;
>> -}
>> -
>>   int led_mc_calc_color_components(struct led_classdev_mc *mcled_cdev,
>>   				 enum led_brightness brightness)
>>   {
>> @@ -53,12 +35,10 @@ static ssize_t multi_max_intensity_show(struct device *dev,
>>   {
>>   	struct led_classdev *led_cdev = dev_get_drvdata(dev);
>>   	struct led_classdev_mc *mcled_cdev = lcdev_to_mccdev(led_cdev);
>> -	unsigned int max_intensity;
>>   	int len = 0;
>>
>> -	for (int i = 0; i < mcled_cdev->num_colors; i++) {
>> -		max_intensity = led_mc_get_max_intensity(mcled_cdev, i);
>> -		len += sysfs_emit_at(buf, len, "%u", max_intensity);
>> +	for (unsigned int i = 0; i < mcled_cdev->num_colors; i++) {
> Why did we change 'int' to 'unsigned int'?  As raised on v3, plain 'int'
> is standard for small loop counters.

If i remember correctly i already explained that i have chosen unsigned int
due to type correctness. However if you prefer to keep the counter value
as a plain int then this would also be ok with me.

I will send a v5 with only this patch soon.

Thanks,
Armin Wolf

