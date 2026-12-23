Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033120;
	b=C4ZiV0IzakXS6LH0nj8sKlP/e3vnL9iLSCcvecEXNZLNoFEMpbqZvIdLv/N4THlyK32S
	 fH5MFkfHAahgBIGHfRLhfbyVqOv/Z34KNEpIIq5zIjRSoBntZ+u0smJtAw1FOBAK/mzEG
	 tGC+tLWAd+bEsxLEeRKHtUFOPb93AhT+KGpJshvRvC+Hu82ORBUe8HSC3IrOE5suHOy4F
	 PU/dM+P9MZeRXAugmaR6kJbFP6ubDcGcfWhGeZP2KR++Tzb3FnW1z3d8r3/b+Yyq6ntfu
	 /25sXHChcZze3pJKDf4cTVwgE67YMe8nQFJqPvR6td/fQzbRRCuc5w4Y/2A9AfMdANA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3d/DH12E4T7P7IFOVZtHcToiXCbgV+sq433DM3cIYo8=;
	b=ZoSF5gKj103JtBzn35qc8DoMsBh5fbO/THHbgn+lA2X/we/kBsSS6uxQzBcMoMUuHeI+
	 omEKVnzFWNrBIR/2XD9+9ySj9anfz8OtbcNVbhEwgVDfktoN5zJmQtCIbUC/fidw/Sfc1
	 pLAl0I5CNX28VP0FKowCH3m7XOGOaPtEN6U1TJ7avD88+BAVvPY/vZvx5TZhbN+eBIax+
	 0fBSRgtBPuoLhY+HeSd6QZjGhO57RyKKW3wiyRVuwplgjUaAxYcvIyzx9Qf/HUXbBR+wT
	 RzBrwdD41D1MvHYaizKKWoc8KYSUPaXHf10mry0+61Nauqe6s5rztkx2i1UJXMgCpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZkVWxrU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBF1606A31A
	for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 13:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZkVWxrU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C3A1F000E8;
	Wed, 23 Dec 2026 13:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033120;
	bh=3d/DH12E4T7P7IFOVZtHcToiXCbgV+sq433DM3cIYo8=;
	h=From:To:Cc:Subject:Date;
	b=eZkVWxrUdU5TTU0tbE+ZIfVrnzA6LfVwznBP+Jme2fjDAYFIeoS0AsTe3jkN3YeEg
	 lCIyF4hIX7Z88Lag6j2lyEYrVRAwWH2HUuMp/Ry6ixbalzhZVzAqw6nFp2pnABkyGU
	 SFae6cJV9PmkLh0tYQctqWhoZBptCeUbi4e7Kj3t/9sVKADn4x0BYv/FD1TTgU3lgn
	 r7Oy6hLyWk+/EyO/rnYZNWqDtS7LAZuc/QVjgUGM23kn3lbVCgCe+p9WsP8PntMkyL
	 3gHl+3mYu0nor/uOU+b75CRdLiGNMEk795fY0b7nz5dP/GNqJ8MG/vsD65lM3dZyEv
	 qPZuSZzBmbLRg==
From: Imre Kaloz <kaloz@kernel.org>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	linux-leds@vger.kernel.org
Subject: [PATCH] leds: trigger: netdev: Flush software state before hardware control
Date: Wed, 23 Dec 2026 14:38:36 +0100
Message-ID: <20261223133836.18820-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

For an LED whose driver sleeps, led_set_brightness() only queues
set_brightness_work, and a software blink keeps queueing it from its
timer. When a mode change hands the LED to hardware control,
set_baseline_state() calls hw_control_set() without waiting for
either, so a queued software write can land after the hardware mode
is programmed and leave the LED forced off or on while the trigger
reports it offloaded. PHY LEDs are affected, as phylib sets only
brightness_set_blocking for them.

Stop the software blink and flush the pending brightness work before
handing the LED to hardware, as led_trigger_set() does before activating
a trigger.

Seen and tested with the netdev trigger offloaded to Broadcom BCM5481
PHY LEDs, whose offload support goes to netdev separately.

Fixes: 7c145a34ba6e ("leds: trigger: netdev: add support for LED hw control")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/leds/trigger/ledtrig-netdev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/leds/trigger/ledtrig-netdev.c b/drivers/leds/trigger/ledtrig-netdev.c
index 870b374fd9c4..4a381d8d3873 100644
--- a/drivers/leds/trigger/ledtrig-netdev.c
+++ b/drivers/leds/trigger/ledtrig-netdev.c
@@ -88,6 +88,13 @@ static void set_baseline_state(struct led_netdev_data *trigger_data)
 
 	/* Already validated, hw control is possible with the requested mode */
 	if (trigger_data->hw_control) {
+		/*
+		 * A software blink, or a brightness change still queued for a
+		 * driver that sleeps, would otherwise land after the hardware
+		 * has taken over and override it.
+		 */
+		led_stop_software_blink(led_cdev);
+		flush_work(&led_cdev->set_brightness_work);
 		led_cdev->hw_control_set(led_cdev, trigger_data->mode);
 
 		return;

base-commit: 5d3bdf40e316f47e7e3f8220b97bbec658852a96
-- 
2.47.3

