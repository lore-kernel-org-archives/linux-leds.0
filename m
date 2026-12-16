Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.244.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456289;
	b=aS25oeADwiOIHtUNGaxuxaAvZy2X57AoY8sR8xMxKUyHP7FV1D1CMf+qhTEHwXJhMyYk
	 Z/cCxNJm7G2JEsmdtRxxNZAuk7D/BrUs+IveO6F5wXT1HHPSaiY+FS8NPipaDvk9bJqhV
	 imri4hhI1d3QMkwaHh7FM9I70crOm3Ia84pPdscXwaTEPUvpxHThngHn5seZ7oEKIaGVk
	 FtI6NexuijYvAo7M6B/l4vnDnPcH+/bYAKZyUiRsIwLDyx7cy3rMDwT5ICAcqkehZP8r0
	 5ir4GLRGkmz0+FGpGOBVtmngc5hLPSomcX0zYQyhDiHZCHf17BE1hbw1sysmreLmDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456289;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zt0RjGpR25llrxp+wBHskbw2GbhPgySE9FmssfrotUg=;
	b=cinaAMrb+r+O0az9lNdRnWvKW+n+ioamJisEXcocSvEyL/8MUycxjNMjGeaeM8ON2dmY
	 1UZyee89HhE9dVkCYAuEwa2fCiTgHOHfXt35IepTItSAipe++fU/nZk0GOhEe6QzmR+nG
	 T1OdM2iZV+SFZeot83cpaWtdulzk8kvtQrAjg3CNeTGq8jAPULcJ7jbskJt4ofI1xPcdp
	 GfQHT1tp8TFDURNF4+NT08BW1kGp0xXyHivcofM94Oqd3YxqCJdcWqNwGxbT+QBlu9Muy
	 6OQz3ylOX29CWrcQSmoTwlp7jLVZsavn0kbwbSOsgpd//W28VkhDHuI24YpnfmHL31w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=g2ZJlkX9;
	arc=none smtp.remote-ip=106.10.244.83
Received: from sonic309-20.consmr.mail.sg3.yahoo.com (sonic309-20.consmr.mail.sg3.yahoo.com [106.10.244.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D35606A321
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 21:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D35606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=g2ZJlkX9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797456287; bh=zt0RjGpR25llrxp+wBHskbw2GbhPgySE9FmssfrotUg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=g2ZJlkX9zAWWnT3IWxqCn78VlGmh3BKP3tiF6wUaOZwrxscQYF7C7O6VKN6xduAygqRZzES5T9W
 oy6RltcfpvEQRRxTsm2i13d8jRSRv2ViqLiGg9lAnU3lr/6B5ufL/17FhISZSZj9anVj2I+aFxJ3T
 3ktMassVTr5dAXPoFG9u5T3zpzQ/H0NSXkuLGOS5VSLgTnMBTliqxzi1CqhZI+JQCHlvpLM1NckCb
 isMl5kcqSdo5b3VPqOWueU48xjEN7XIWnSVD4I8fDUgptcmKm/M+go1GoeVU4LXprSlaEK5NoAPv0
 hMqvu6f4vdAmt2R9BiypmSiM+VkxQkI3oD7g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797456287; bh=yHZXr5Wn1vZQry6tfsypBbT8HQlGzMcMqKKa5ZlA5oY=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=sVhEnnC8H6riJYsdNKgNBYtf8IH
 YBfWFD9VT0P+JBEpjWsuAtRUPa/3DdZTN3PdF+mM8XOT8wogPqKwpEv49/fcM8v+djHdd3pZPF36g
 2KSlDYhB5vtNdzAQ2TQLH+sdBpBgis1XUxo+oFWrgSW6dOVmzyZOhCu8aCpaSyRMYY5JCit7XZNBB
 Zj+ld30tnYEuAD8HEHY5NHvciBDR7y675wUhaejAVw+qthdBvYeolF8SioPUCbx+sR4SOnZOZMqx2
 3i5RFeQc5gHUTNTqfoD08J3X1/+n277HiM/VytPdxPDlEMIZBJklW/49gg2JwdwLgWH+yScQOyIdv
 GoNaKQg==
X-YMail-OSG: XRR0U3oVM1mXxTwpRAqM4I7QjkKFCxYNwb.nIY5Q9pxyp1cEhKh.hitjWrYHvvg
 E5M3x_JCeo4.uJq0YETUr5vgFOeCmsujWyvd8ANcTiBgwxmT2B0_TZwI9bQN61iB1wd361QknRX4
 DIo28MWXKNmhRt_rVOYpBRNpAinyFVlLgSOoTwifrHQW4hFHFIsQxtKR1ggOGsUPJmFOf7dmumrj
 cnkWA_iwTqFq.z8QXvKEnq2iAnAql8xYTQ.5D3rvAgKGE0QaEYliOkj7ljBtEzHuhGMwyS05ZB.e
 QRIWwYCgbsbf11_gsOOB0YS1rwMPZQSi6Cw5lrVskI4INwIYbsLT1ictTSbv9saGXQoDZdk4urcs
 cqlIHfhoP4lrf3dqcVf2wYUdt30Y1FKXSX_ubAhS3mkM6FKKsPcH5BmTG_2UZAtBy7tm78RS0JRH
 6UA4X6ZMd6s47_m544686oaC0N3e9FJwj2Jwgf4NCciKBZvj1Do2DsbREqVKgbiN70Q92bwxM.Mv
 i_D6D14SFSmtuH2X9zRz61WgFsOEdBBMOFsno.fxKNqUuq2Kzz88i7RuCh46LQOTc19YlvKiBIVJ
 QQIB7VdpV.85CfYSIGIeKjHxtVz0QnISrfrN9nvt4Ky56dipEdiznP2filkBF_qiSbqBq1yo_nrK
 9kaNKPQtF1nTshdmjGNcetQ.MtWWveEVgmFeGOv05x4TEtKWBLUdfmPbG4lQmtqF5z49W6WCDSwg
 0D_z6l1AzLCB2iBlO565xNHBbF9scsfuvz00q4t2eCvYBgCljpxXvbOXT2Jg31HzQsza0WUcWmjO
 HztMJx.W62xEL1t6eg0Nt1VUCtVcqdAJSpzJ3tLoIhxo9m25MAkwvZK3DS3X6u7jX3Mv4GXeGmpt
 OtKn8avHHHi4QQywLLWuIqGdMUW5HC55XVBQQlVR892AEFoHJzbVIQtLweHhAgG92jeoBW2bvDKq
 0uN53fYIW2mqUzk36aFndv_p3uKcVvXY5yX0on1LZvJVpBo2BlOVjukQBSai6rDe2bYbFpsqbMK.
 GUHZBRaEZyDhE7xv08SP4NjWDk3xk.VuMFDTjT96QRXVSuzUEUu8towfwZ4aiyzSis4mlyHHUX7C
 mS1cu.gFPoCZmfm9Usq9TGLI8Cim.TN706Xi9fBAgTX_bQR8Kncl7yfql1hsg4DyWhXktzlVawqO
 qXk1OBwwP0.HLjg.FPPX6Tu9X1gTigoqNgfImaSob1hrdzxS8DvMmjyz1.JqHpIsg84TSh6v1Rc9
 NG1np9mERRmYVxbcGFALQEuiE2MSxIcfl5FUdaR7RQKCkx36mub6iHzw9dPMVQqhaFFBaB5ngktx
 qzCQJGiRxjdyv7hBW6FvnDIDyX3kmFoA4EFDzI1Zh3VL6LwCvt4SNh.e_Dftj_m5YpVg6hmMK1Hn
 yJaBdXafdfbxO6F6zDNeLGrx0mva7cuD72VhwLnTXua32vG07Ug0h7deCiJx4PX2c2QAfYS161fF
 Fhgi6dPWXpKaJ8F9VvQfzenZjbi3ymt_21c.iAMBib1LdJrBNGTV9zXf3Nwh74PazruBjCsufFv0
 CptQ0eGzf5BzSrI76Go8rU.RfFJqvLYu.Nar30z8KtfoDG09VaQWpHQk.DlCMQYfen9vHGN44VIL
 _Mz0YZK.vPbCgY7n_sUihfvPKyECjujWee2Tg2flcVOVT768lKx.ppOW80JjDh4RRnR38TMsbOnr
 vCWg7sjTRFPGKmM.os_MQTAeY91KLwN3VDDtdizO.gygUf7jj6cAwRIu76e.jExj0BWALeWh2JKj
 cprO.5ItyicanmUTwpQwGkcmtrzQT.8EPmvfX9SCj2LmPQZN7p_qJGXGT75E.z28GI5rrf_WkDwr
 3QtMxsVVOM6SMEj.R0ImIqzf_mxKeOl0PpzeXY6UIhOVHslbnUdFYRKRsL1OdoVDs.Inb0YBVzi.
 3iq_87hx.PzKqcRqE2lseTA9yzITvvlp6TlxxT9xjnlcT1EuPEg_2M5qBfu2KSIF7.IpsiIz84pT
 uRnDpG_iSilROjwlojyHYjFQI3.fjoGWNatNxN2InYUOiWoK7FW7X.dc5k4iblDGg.OXr7tx2I7S
 4oIBejfMAcuJJPAwNDhhV61dEMZ61SBSD8y5.O_XiHaWdjiwKqEg5sKZu4_9.edLsw_2XziHwsDQ
 12LEmHTdob2s7Y8QYU64.f1qEeGEeC4mC.fRWRSXhMd7Wjn5cqysIE5iZIW6sxeobMzO3liapHwd
 af1_lsytNxEihsmkoOBYr00YEfWp9uFVAdmdBQqt6b5OoMMQ-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 1b531782-8d63-4474-a6ee-63d81e1230d4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 21:24:47 +0000
Received: by hermes--production-sg3-5ff9d6888d-46797 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7cdcc81b353a0a1b955b1f93595bc5a8;
          Wed, 16 Dec 2026 21:24:45 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
Date: Thu, 17 Dec 2026 02:54:38 +0530
Message-ID: <20261216212439.1175847-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com> <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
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

Hi Akari,

On Wed, Dec 16, 2026 at 02:04:28AM +0900, Akari Tsuyukusa wrote:
> There is already ongoing work for MediaTek SENINF and CAMSV support
> (targeting ISP 3.0 / MT8365) [1].
> Although MT6983 has newer ISP hardware, many parts of that series seem
> useful.
> Have you had a chance to look at it?

I hadn't, thanks for the pointer. The MT6983 SENINF and CSI receiver
registers are a different generation from the MT8365 ones, so I can't
share the code, but I'll follow the same design in the next version:
the CSI receiver as a PHY driver, SENINF as a V4L2 subdev between the
sensor and CAMSV, and a v4l2-compliance report in the cover letter.

> Also, AW36515 and HI1336 patches are not related to MediaTek camsys
> so they should be sent in different series.

Agreed, they'll be separate series.

> However, the recent volume
> of patch submissions (not only yours) is exceeding the capacity of our
> busy maintainers.

Sorry for the spam. I won't send any of this before the new year.

Thanks,
Venkat
