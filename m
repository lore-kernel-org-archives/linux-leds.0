Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272805;
	b=p9vEgf+xo729XmFCDjYzqSr5Bj25N+51Qy53mlVVfzZHaNrC+wvNLM+/chHg6IbmlJRa
	 3WWIsQJDYNp2VDXep/Kk7cBzMhDnBMn6oS3J0DPennL5zL6KKf1MAnc0ndQT5b+01foiO
	 uNG+u3xegClMDdN52MaxRdtk4v8hlDn2+3CYAbQycR4yil3l2ZMq0+Opuvl2fGEgVLZhT
	 iNvjPox22/OZ0jkwxtmcJbLRravz1oxnF6JMCErXYwHgbVyfnbErLEM40TCV8FCWCQvuR
	 oByr93sehC0+RAb45EvHBmczTRRuG1x3LE1ncqHWYyieob+OyIZbRMUbzeN13a/mU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272805;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
	b=wkmyrC0I3CnbBi3P4UezbXoUVaDmCIsqb1A2E4X5hXYN1uHDbyk35kLIHj6C3qnEaP4i
	 Q/4/dv//CdHDWP1Q6DgA9yuAzE8rYnESsiWN2FLv2IqsNr+C5bFpO6RJfR/JmQPQ2hVnn
	 j+307qNfLdNQ1hxW5+hBUEMzFhs1EfsMbixCOb8CSilOjzChxLUk3DqfdR/8KKxvWYqbO
	 cJD2A+RmZ0QCTbD9YlpbU+AOTgmAtOJjM5cCcLDYYdU08ctDKjVw/9coB+m0tuJ27rIkb
	 gO23Qy6dWH/meyJScrsRZu22h40LLNJB/sWLblYiz8Yxp8Jpmj8RSUgo8agA/+JA2TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KRHSZZxY;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1281C606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 18:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1281C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KRHSZZxY
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1852010a91.1
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 10:26:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272804; x=1797877604;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
        b=t3OhMoCpzErJ1jMeIrz5XwZ5MoA6mrZYWuC6i6bA10KqcFV4CWU/0iMH/he0DFEM8J
         NOUPpI2dAHRbUehJkgAMm4mIaJYI+5XzPQejTmI5YFrif8IotZDh3sVw2ePCWXgqww/f
         7DxZ8PhLbB04N3Bs5KNfI6v/BqAyUj46CyPjWlQWW+tG/afDdzENg2H9di5pusKXB4pH
         A0o/rl7KpAX8DeYaLfFyrTux2W0HZ+LuPtT97Hm993xtukEhUF2mbjLG1aIMhnBDvZTJ
         KhK634798QrmbJhAbxCn+N4CoKvdbY6nEqGSFUpnBdeKSs9I24dhO/A8cA3IBqaJ0x0M
         J+Yg==
X-Forwarded-Encrypted: i=1; AL+hErE4KTwCv/lCRmzszjsXAddMlbN8FioVUQjuGA8rzI0eqsSkGoaeZ7qXOwZrM08Lk32H3JtFWjqIKm3t@vger.kernel.org
X-Gm-Message-State: AB4q+uHI8yDnDD98WRazO7XbzjR9IXO7b37tKC9ZSg7GSmm3UjCdONBN
	sP/iYrHMjacbF19GvjaJg8/F0OqFnPkZMCg1wSxCMXk7iYs9Zt69jtPhSvi902CivqnO2xMuAnH
	dPoOsX8qdMio2Jad/m+Axl5dZRPtey5xP9zaVjIfiLNXz/SHfImagCqMOn1KiQLr0WIJ0cxWQly
	R3LGmk3gqvJS3UdsbOm1nt5lcm1ZwB7Q7xX6kdeTlagOxtWcg8KZA2zBmNj2PmXpWj4TLBH8WiD
	tyzMfPCXhSZAqRpbwMQ1A==
X-Gm-Gg: AZFdTZdyscNoLMP9610bzkjXX2nPQ7l/lqq5zzI8OmVTUJoxhErjaTvgYCDpfqzXcDk
	x8+lnjEgHHhj84uO4cb3S9TYTTo2945dSI54a6Uq17aX8RKWP8m1rxO8hgDV0vqhpjhnVAZ96QE
	B3xDlDRkBbSoBss/c3rYaIQMGjTNCfvxARiCusmRpoA5e1WNLg00jwXhc5OBcU6fU6pP/ix80n9
	A/WH1RvzXvVc99cs1GSxqsLktt6uPqq1qeykwJoJumDIo6gtZ74ioRvagFh/j8D+7TG728fLNKK
	c4zRpnsaGmaphV3Dn0BYdTApdmTH931EN6yBjdBtKIJBpTekKveVGheKI8I46rvQ3z3SBPVsTnU
	RUefgZq6QFtyEqEhZy3HoEcKhGawvgYWknWtowadxw5dqUd4Heu1CuSw1wKPdRt4KBnomCw+HAh
	Dn4pUhsS66Ej2eJPhe/cFKWixv+xDDbov7xdVxdA==
X-Received: by 2002:a17:90b:2e0c:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b8ea02d6d7mr5409413a91.40.1797272804420;
        Mon, 14 Dec 2026 10:26:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b92ba8ebsm3603348a91.1.2026.12.14.10.26.43
        for <linux-leds@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:26:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2311375a91.3
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 10:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272802; x=1797877602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzfKLjqfaTaJZvg1NOWHoRCT7oR3PBbT4fJqc0xpyoU=;
        b=KRHSZZxYMkt+ALsIm3oavSWb1YiizIQXJAofcRgI8eLsJUtlAChNjCivj4xwsSRnBI
         6SjJ9EQ3HjEEvMLQipCpzer+zMEQrJDY/IjRkSEbYu2O26/Z/P8ZVvt+7B0bb9wDb0wX
         qaxYpB15+ndpWl2GKT++Jlz1xIi97P+x2POzs=
X-Forwarded-Encrypted: i=1; AL+hErGzkKkS8WNgSn6hNbwRJIZtY25XH338Bo0DNb2sY7ktLAn09zGXEXv6CgjptJgOTWtwdBiASAdYoqRu@vger.kernel.org
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr5225287a91.14.1797272802511;
        Mon, 14 Dec 2026 10:26:42 -0800 (PST)
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr5225268a91.14.1797272801957;
        Mon, 14 Dec 2026 10:26:41 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a5f7sm1203720a91.2.2026.12.14.10.26.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:26:41 -0800 (PST)
Message-ID: <dd43051f-cd70-44cf-bd30-b63fe1be48fa@broadcom.com>
Date: Mon, 14 Dec 2026 10:26:39 -0800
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
Subject: Re: [PATCH net-next v2] net: dsa: b53: add LED support for BCM53125
To: Joseph Telaak <joseph@telaak.dev>, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>, linux-leds@vger.kernel.org
References: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261213-b53-leds-v2-1-e198fdd507b7@telaak.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/13/26 13:55, Joseph Telaak wrote:
> The BCM53125 drives its port LEDs from one controller in the control
> page: two 16-bit function words (0x10, 0x12), a per-port map choosing one
> of them (0x14), an enable map (0x16) and two mode maps (0x18, 0x1a) that
> put a port's LEDs off, on, blinking or under control of the functions. A
> port shifts out the functions set in its word, highest bit first, so LED
> n of a port shows the n-th highest function, up to four LEDs per port.
> b53 leaves all of this at its strap defaults.
> 
> Register the LEDs under a user port's "leds" node as LED class devices
> the netdev trigger can offload: link, activity, link and activity, full
> duplex, and link or link and activity at given speeds. A request is
> supported only if the port's LED order can show it and a word can hold
> the port's new word: one that already does, else one no other port uses,
> else one only ports without LED nodes use, which then show the new
> functions too. A word another port with LED nodes uses is never
> rewritten. Only chips flagged as having this controller register LEDs,
> today the BCM53125.
> 
> The mode maps act per port, so one LED cannot be switched on, off or
> made to blink alone: there are no brightness or blink operations,
> default-state is not applied, and an LED keeps its hardware function
> when its trigger is removed.
> 
> Tested on a BCM53125 with two user ports' LEDs offloaded to the netdev
> trigger (link; link and activity).
> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---

Woohoo excellent, here is some feedback:

   Issues found
   - Offload depends on the order LEDs are configured (medium). 
b53_led_plan() treats the strap-default functions in a port's other LED 
slots as constraints.
     - With the datasheet default 0x2C04 for function word 1, a port 
with two LEDs fails with -EOPNOTSUPP if LED 0 is set to link and 
activity before LED 1 is set to
       link. Setting LED 1 first, then LED 0, works.
     - The LED has no brightness ops, so the netdev trigger write 
returns -EOPNOTSUPP as well.
     - The author's test covers only one LED per port, so this path 
looks untested.
   - LEDs without a DT node can go dark (low). The planned word keeps 
only the first num_leds functions, and it is rewritten whenever the word 
doesn't already show the
     requested function.
     - A port that lists only reg 0 loses the functions behind its LEDs 
1 to 3.
     - The commit message only mentions the effect on other ports that 
share the word.

-- 
Florian
