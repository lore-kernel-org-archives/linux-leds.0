Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044471;
	b=AElcm6cjTL+5nnixJFwpYCPQFtbszcBhWuBkN80aSXO49uyFnDsiEFcKTOr5lBH4w+BY
	 o9edLa1mviIvl67q9j9k0gDT+npyvklJym8QPz9VkCbvxWvO1HX4h5+61TOlMWodX6xg9
	 +8OqzKMC14aVdoEQDYu7P+Kci1GGFdTUmRq/WXBEp8yBsPZmojSbwZS85hQI08mCu4WyP
	 B1G6X/1aRA/wvLKFDSsn4VLqr5qtFq68cwe66ea+VLJFYqAHRIM1C8h1ZJR5v97t+FWRA
	 UvcW7AlwC2LiX+em1FdCbRYJe0SK5XCpIB1XpDqmjocmnm7LULDafChchq9QgRGomMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2gwLtw3nH5g8LkxvbuOEvErCyd/iNvS6KmoPzH6BL2o=;
	b=mXFOCojhyjbn0pl2V65vye7Wts1GaNgBw45Xya6cNfkacd7tN4YHqpIUU7k91G/pJOrO
	 cPY8Wy1WF8OzCH6EX0a1kWgHVKxkQcz+euLF0F0q+fVF5iWpMmxLwW7cDMRt5Wf0f3NyP
	 JIy2W/dGeyGk8y9yvv5CNyhk0A18xQzLf1kLJx+xUs4FttLobe2MFFHu00qORMpRrzNbs
	 8q1BUA2R7taSF5JRg86aQUQXRxDhBz5umQ5EX5xtJRja6mGBsPKyK68GpCwixYe7r8e2F
	 4apnBBl+/EhL5iIolyX0jv9HU5ouusaqx4P6ULKWLnpX6RJQdzURTKfXJI+0ABUM9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE65MX9l;
	arc=none smtp.remote-ip=74.125.82.194
Received: from mail-dy1-f194.google.com (mail-dy1-f194.google.com [74.125.82.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32162606A325
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 13:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32162606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE65MX9l
Received: by mail-dy1-f194.google.com with SMTP id 5a478bee46e88-386d1859e1cso4593988eec.0
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 05:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044470; x=1796649270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gwLtw3nH5g8LkxvbuOEvErCyd/iNvS6KmoPzH6BL2o=;
        b=QE65MX9lPWIctE8oGwWe2Q2USPPf+UW06EAwSKjglyu+J1DXPgQ60upl9HXyVEOYlC
         CvLlR9sVqv6cq5++XeqCBDU+7B+Vv/lPslj2f2siGLCKGKMBYZ8Bq8tTTiN1NJ3gGfIO
         2XMMu0J5njj7ilpMBZtBDYCEy2UoJ3khwxe9o+piiK+rLk9QH0zk6hTbdZ8SRW8oJYoc
         +pLcxTyS8/Sq3IQaI9Rx4h+U1nk+WIdQuGkoKXNQd8QSzsvIJbN6RmNkuYIHhtJym3Kx
         MS9+4NFGRrh3Uyy0L7YzlkuLRwXu4A3A/wmf67cINF3QTqGPQCN3efC+SQPlsqaFzAkk
         7jtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044470; x=1796649270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gwLtw3nH5g8LkxvbuOEvErCyd/iNvS6KmoPzH6BL2o=;
        b=yLxJiuvWVHIlSrTaVntJhecArZMhwIgbvQs2jO8gmCxRsWq2ZV5HJ+CEdKjalce0hG
         SDgoCSw4t2Ix5oRqZGhjQOMMGYVB+0mhJNwUeW6lRJFJ5FKSKB3R6KkZrCm5ISAB37Qv
         rAHMd/ijS5o883TfKL0kb3xHEQ3M13rixfpHAwrWBHpmBA05uUNADGYJimkIQ6geArCl
         Gy7vQ7um9m9+2iUpzFc/4HuR31EPzOYxPTn81UBkxrRn8C9O16+XEfyWYpD+IhWLfw5N
         ds+tmUe0ujBaLcNP7qKMPf+F6cuZ+8R9stPytuYyxEsydRrbc4pD2lyQ/UT1/HQoLHpW
         j98w==
X-Forwarded-Encrypted: i=1; AL+hErFkWVLRxG7VbgQI3sARhQY/CjMBiHqEiSbkdV/AZpeWPfAuk6i3SKMgbKCcbxY24MeZVsHaWwlhxeC/@vger.kernel.org
X-Gm-Message-State: APuU4Z8HbtpD4Eziw6LuTYab6dQO7j6VMjEPXvlUVDzHGjOOpN2UwqDN
	tUo11WafMgcGmK8lILdeEN7+P5djkzocI51vlptDAQbBVqnHl/aZHWLl
X-Gm-Gg: AZFdTZcjjdVj5mW/REjJaoHTS1Kww2rpVrUIl1pU33HCI+yZ9jffNlJNNQPVqVw0RgN
	XiGua3I2e3FjSSvpFMMwjJnZlEzopSgjvKK3TWZIqOMQtYDKJJE9hPys4zwhEK6ihilLoy6HaDQ
	If+x+4zDHHLaEBsv/FwmR5R04MOqgX051+l0bKleKWqZk0GzccbnjEYSG3OaUZ+FipmMZXvXJ5v
	q/C2XCnaxHCv49wiq/JOm2cJBcvs2CldnuHdOQ908m3KzrVpkpiN62OG2O2Pp5OiTn+TgnTGiLf
	Yf41h0FEbt4/HmfA00qK9HixcVO0tPqWh9jXqzLFRkSl0NF2DIAmWHee7hT9c9ws7RLP+dNEg72
	fw2oGLv156GHyEM7tfgnovuJgfxFJdw8wxsse62PGQJW3U5uuA/chUT0St+IeellUiQvTGBnMEK
	BPzXiR20EUEDEeNo/WzcM+Ky9cvLRRowlC9AZ6hmCnVLVTF57VL93G5E7//T63ZaYXvvDeDFOQc
	UsQN/w8+6jWWjkNI+pR7tZNGhuegyNkNyLzL2jccq/t8lSgWOmgWpYRBRfJJQHFE3c2HdM8fdAo
	ce5CD2gkW53w8b/Xd4pH2aDhpC7p
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr24061757eec.26.1796044470174;
        Mon, 30 Nov 2026 05:14:30 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:14:29 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger
Date: Mon, 30 Nov 2026 21:12:46 +0800
Message-ID: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi all,

On supported ThinkPads, Fn+Space can select automatic keyboard
backlight control.  This series exposes that mode through the private
LED trigger "tpacpi-kbd-auto".  The first patch fixes an out-of-range
brightness value that was reported to make UPower stop tracking hotkey
changes on a ThinkPad X9-14 Gen 1.

This is v5 of the series.  Thank you, Rong and Mark, for reviewing v4.
The changes are small: the code at the end of the series is the same as
in v4 apart from one comment dropped in 5/6, and what moved is in the
patch boundaries and the commit messages.  For reference, v4 is here:

  https://lore.kernel.org/r/20261125084644.137506-1-kmatzkaczor244@gmail.com/

Changes since v4:

- 2/6 now contains the two changes that 4/6 used to make to the notify
  helpers, which let them work in EC levels, as Rong suggested while
  reviewing 4/6.  The commit message describes how this differs from
  the original inline code: a change between off and the auto mode is
  reported through brightness_hw_changed when the cached value holds
  the EC level, and a failed read of the level sends no notification.

- 4/6 is smaller accordingly and no longer touches the helpers; its
  commit message is adjusted to match.

- 5/6 drops the comment that repeated the one above
  TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT, as Rong suggested.

- 1/6, 3/6 and 6/6 are unchanged in code.

On the Reviewed-by tags: I have added the tags that Rong and Mark gave
on v4 and on earlier versions to the patches they reviewed, and kept
them where a patch changed a little afterwards.  My understanding is
that small changes do not invalidate a tag.  If a tag does not fit the
patch it is on now, please tell me and I will remove it.

As the end result is unchanged, I have not repeated the hardware tests
from v4: they cover s2idle and S4 on a ThinkPad X1 Carbon Gen 14, from
manual levels and from auto mode.  S3-capable models and other models
are still untested, and testing there would be very welcome.  Each
commit of this version builds without warnings.

The checkpatch.pl --strict warnings I see are for three commit IDs that
are missing from my shallow clone.

This series was developed with LLM assistance; I reviewed every design
decision against the framework sources and validated the behavior on
real hardware myself.

Regards,
Qiling Zhu
