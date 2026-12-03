Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317204;
	b=13BPMVqzsiXwP9KchdRp7W5Vw1if2EgNaZomzAAxfuy7mBZsa39A+xUGQsH7tjD/BaPA
	 YdXjzUXG+NWDMvEvu5mQRFNpJbvQ5ttyt4J6VuMCFvLxADawke0FtKmjVHWa61S/97wJ8
	 JwYpi7LduuRBC3L23/wVbkdL+4/CPXlaAzfdKiAqszg1gy88S1NRswVsCV2LCn75atX/w
	 zeYcNP6dpp9pLIIi7Ea/EDQjlTgXq7FY8Q8yK/DdMlrNTvm1sBPy0Gfu3xvBhb4DxfL7n
	 hP0s96Df66O7g5+zQ+DPcD4fSa4YAssIB/yvzoIh9kJ0Jwv5qDUMXUsszZeCwG7/KNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317204;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UDCUsis+mhr5d/JNTXHHrIl91GQ0g2sGPOxc6t7h3Ao=;
	b=eE/xmcTOv8ZM18WqsQMJQJGt6uTadCkskXL6DlCY48P0tpmBi478pFynsFwzIqFg8aIh
	 vdCdqvDxYDA0wlIlCOvTZ9S7KRTPX3NHn7crFPcaUGLllUeFC1wZyhW2QHrbHbtEUdOfu
	 ewX+boWetPKc2thm2gK3L7nSKWNc8U03T2CL59W4GoQzUhdcEWR+iXeDQj93r/kMtuL4v
	 /FnK8CDzrQLm9nB0MSnUG04Z4LNS1bsmZRvBUiZjXxITPin8RUy9JXxAccK50qtdbrqFC
	 VGFt79kUIMjY+qjX6snaC7U2cDNBkoYZl5a9UOQifI+pXR5SGYu3igvdkkvW2Xh8sig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LKKv4KE/";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E531606A322
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 17:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E531606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LKKv4KE/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317203; x=1827853203;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=UDCUsis+mhr5d/JNTXHHrIl91GQ0g2sGPOxc6t7h3Ao=;
  b=LKKv4KE/MsOKgFw8X6p9knUqvVfSOz/aDoJuHS6Za2oePBpVGnf80/bP
   E//qP10XJBKqO7kA6LUtxXSD/xl3b0Kmwhirsi9Rlcve0YXehP+vjOPD9
   6/3soo/cZBH3IF6pdIgZnQtClsRPZoM+SusVfHnYmhNJRNclpKe7ilKW0
   tjb1ohTPPXvl13gare6YD0S7fqI5K/ljGkhdeeSeZEVj/E/vvJtFvmOlR
   pfBOZtluzkLu+nXJv6dP++SRk9Fpjo2xlCqL/rP1tfSxK/Yc250b7tVVy
   TSc927OnPK64Bx7Wv6EkOq56lb3HTew/hyLt/cPUbvlpUIz0shCkJ4Y6c
   Q==;
X-CSE-ConnectionGUID: +8TGZCeyQqOJS4CqMJK6gw==
X-CSE-MsgGUID: 42p6KprDToCUQnE/z4Bs3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5147268"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5147268"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:00:02 -0800
X-CSE-ConnectionGUID: p0HrIYtpSTOYHecOt7PWJA==
X-CSE-MsgGUID: 7NH0lwODQiGOMOFnEsB8rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13650910"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 09:00:01 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 656DD98; Thu, 03 Dec 2026 17:59:59 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-leds@vger.kernel.org
Cc: Vadim Pasternak <vadimp@nvidia.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v1 1/1] leds: mlxcpld: Unify the close of the comment block
Date: Thu,  3 Dec 2026 17:59:58 +0100
Message-ID: <20261203165958.1734292-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

Unify the close of the comment block by indenting it as it's done
in more than 5500 other cases in the kernel.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/leds/leds-mlxcpld.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/leds-mlxcpld.c b/drivers/leds/leds-mlxcpld.c
index abb416364c0e..a5f06ceb11ed 100644
--- a/drivers/leds/leds-mlxcpld.c
+++ b/drivers/leds/leds-mlxcpld.c
@@ -66,7 +66,7 @@
  * @offset: offset for LED access in CPLD device
  * @mask: mask for LED access in CPLD device
  * @base_color: base color code for LED
-**/
+ **/
 struct mlxcpld_param {
 	u8 offset;
 	u8 mask;
@@ -77,7 +77,7 @@ struct mlxcpld_param {
  * struct mlxcpld_led_priv - LED private data:
  * @cdev: LED class device instance
  * @param: LED CPLD access parameters
-**/
+ **/
 struct mlxcpld_led_priv {
 	struct led_classdev cdev;
 	struct mlxcpld_param param;
@@ -92,7 +92,7 @@ struct mlxcpld_led_priv {
  * @base_color: base color code
  * @brightness: default brightness setting (on/off)
  * @name: LED name
-**/
+ **/
 struct mlxcpld_led_profile {
 	u8 offset;
 	u8 mask;
@@ -108,7 +108,7 @@ struct mlxcpld_led_profile {
  * @profile: system configuration profile
  * @num_led_instances: number of LED instances
  * @lock: device access lock
-**/
+ **/
 struct mlxcpld_led_pdata {
 	struct platform_device *pdev;
 	struct mlxcpld_led_priv *pled;
-- 
2.50.1

