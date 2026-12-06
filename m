Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520478;
	b=DGvmrqFGMFqZ5UYZYnQqqkfaYRsJMxob9z9zUEQe/6oudIajEaFOhF9TF5+w0Ky50/j9
	 cKaKnNti+Y/WEABnTt4lnS/uVJftiklpYEv3jabvBycKxTddXsygs9cdFgFx5Svrhqv5s
	 Vq7LGhxeQUzNYHsTWkHy+dGx5dVnryqztLPbDso9qxURfVb24blIfYeWpDAlu/DqQzcHA
	 KWALPkuSfINtI8hmi4CpiKKP+Iirayc6YyoSPqg9ly3Hhhg/9/GBQ6baCNVTRbjOT7m0v
	 dBEQzlMg4mDXJxnKzkzd6QcfWecVJj+sS3NmJTZhY7JsmPXFLynLtJAGMee823j3ceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=F/M8zRXAzqa1ghXOgirM+OMeH1p4MF4VWjSDWxTVSMg=;
	b=Sj/gX3ajiXQ5Ilm7h5ROM0YWcCp44q8mBJ8KSnLmMo2Cr4/HTj7MoAE9aw7yhCOdAS9G
	 1YUczI+Jr+oGT1WhjKnu/NrVbS9NmVSaoMjsXx12oY0wfO+zAOTpdCW2cmJe0tfyoqBGo
	 9HF5US5aslYKK43qM3GvyUIl4H/4LlT3Bu2ILhvlGw787jlYF9FOWhxEbCUN+KJ+magqA
	 7hvQft74ZuLa2iHy2yVXUUdHf/1F67oTb0UqbNjU1iEDQqMEacNBs/bQhBpTELehyuGYM
	 1SYGmNHyq0cVTgwBPK2RN00CN+HJ0P/Tr0nTugcpJBYJuC6ap/+Q5h2KxLfWop2DrBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BrUJ2QcL;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556F8606A334
	for <linux-leds@vger.kernel.org>; Sun,  6 Dec 2026 01:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BrUJ2QcL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796520476; x=1828056476;
  h=date:from:to:cc:subject:message-id;
  bh=F/M8zRXAzqa1ghXOgirM+OMeH1p4MF4VWjSDWxTVSMg=;
  b=BrUJ2QcLeGa/xZuMkHIvAhCrGYWVNLHP0EyFTvzci4iIkkECZjfnlN3J
   Lq8qYz0529biUNEfzoxjEa0pErb0bZnsqAFsqtkB/vL7E1NUH3bHf7rAP
   c4XK3lb4aqFxxJf6DpA7vcMfjUsV63MGa9UBzgs3WTFZesM3TiKqnW7r+
   KVuSkoY7op04Wa0y0KiOFzYfR4eQkmFxi2PfECujg60xKLRyrYpeOlSWm
   vYcdb6qj+ysvLQmJo78j6UfsO7W8MqwQd/IjQNgACitSEiXBFiN5kEtZb
   YYtL+eAe+YI7RizXlXn9G7vFo/ah6+p4AF3bm6BXQ2EB5sg3KdCnY33uv
   Q==;
X-CSE-ConnectionGUID: JJLNzJPaQ2ydIn1W8cYp/Q==
X-CSE-MsgGUID: cI4JCvMmR02csSup2TGbUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5437715"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5437715"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 17:27:56 -0800
X-CSE-ConnectionGUID: oOf6SCjATpGCg04oixoyAA==
X-CSE-MsgGUID: 7MfnhLHtQDe1UPcIl/eHGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="16029452"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 05 Dec 2026 17:27:55 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa12e-00000001nGf-0JqY;
	Sun, 06 Dec 2026 01:27:52 +0000
Date: Sun, 06 Dec 2026 09:27:43 +0800
From: kernel test robot <lkp@intel.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-leds@vger.kernel.org
Subject: [lee-leds:for-leds-next] BUILD SUCCESS
 6881bcee6db3a7a3f9ff2b5ff01a1b43ee97bc83
Message-ID: <20261206092743.Z9jvFG7f-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/lee/leds.git for-leds-next
branch HEAD: 6881bcee6db3a7a3f9ff2b5ff01a1b43ee97bc83  leds: flash: tps6131x: Put the LED child node reference

elapsed time: 4361m

configs tested: 99
configs skipped: 1

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261203    gcc-12.5.0
alpha        randconfig-2001-20261203    gcc-8.5.0
alpha       randconfig-r2307-20261204    clang-22   sparse
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261204    gcc-15.3.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261204    gcc-15.3.0
arc          randconfig-2004-20261204    gcc-15.3.0
arc          randconfig-2005-20261204    gcc-15.3.0
arc          randconfig-2200-20261203    gcc-8.5.0  smatch
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
arm64       randconfig-r2109-20261204    gcc-12.5.0 cocci
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2101-20261204    gcc-16.2.0 cocci
csky        randconfig-r2303-20261204    gcc-9.5.0  sparse
hexagon      randconfig-2200-20261204    clang-17   smatch
hexagon     randconfig-r2100-20261204    gcc-16.2.0 cocci
hexagon     randconfig-r2107-20261204    gcc-12.5.0 cocci
i386         randconfig-2000-20261202    gcc-13
i386         randconfig-2001-20261202    clang-22
i386         randconfig-2002-20261202    gcc-14
i386         randconfig-2003-20261202    gcc-14
i386         randconfig-2004-20261202    gcc-14
i386         randconfig-2005-20261202    clang-22
i386         randconfig-2100-20261204    gcc-14     cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261204    gcc-14     cocci
i386         randconfig-2105-20261204    gcc-14     cocci
i386         randconfig-2300-20261203    gcc-14     sparse
i386         randconfig-2301-20261203    gcc-14     sparse
i386         randconfig-2302-20261203    clang-22   sparse
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261204    clang-18   smatch
loongarch   randconfig-r2311-20261204    clang-22   sparse
m68k         randconfig-2000-20261203    gcc-13.5.0
m68k         randconfig-2001-20261203    gcc-15.3.0
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
microblaze   randconfig-2000-20261203    gcc-16.2.0
microblaze   randconfig-2001-20261203    gcc-10.5.0
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze  randconfig-r2305-20261204    gcc-9.5.0  sparse
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
mips        randconfig-r2105-20261204    gcc-16.2.0 cocci
mips        randconfig-r2306-20261204    clang-22   sparse
nios2        randconfig-2000-20261204    clang-24
nios2        randconfig-2001-20261204    clang-24
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
parisc       randconfig-2000-20261204    clang-24
parisc       randconfig-2001-20261204    clang-24
parisc      randconfig-r2106-20261204    gcc-12.5.0 cocci
parisc      randconfig-r2302-20261204    gcc-9.5.0  sparse
powerpc      randconfig-2000-20261204    clang-17
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261204    clang-17
powerpc      randconfig-2200-20261204    clang-24   smatch
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261204    clang-17
powerpc64    randconfig-2002-20261204    clang-17
riscv        randconfig-2200-20261203    gcc-8.5.0  smatch
riscv       randconfig-r2102-20261204    gcc-16.2.0 cocci
riscv       randconfig-r2108-20261204    gcc-12.5.0 cocci
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2301-20261204    gcc-9.5.0  sparse
sh          randconfig-r2104-20261204    gcc-16.2.0 cocci
sh          randconfig-r2300-20261204    gcc-9.5.0  sparse
sparc        randconfig-2000-20261204    gcc-14
sparc        randconfig-2001-20261204    gcc-14
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64      randconfig-2000-20261204    gcc-14
sparc64      randconfig-2001-20261204    gcc-14
sparc64      randconfig-2200-20261203    clang-24   smatch
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64     randconfig-r2308-20261204    clang-22   sparse
um           randconfig-2000-20261204    gcc-14
um           randconfig-2001-20261204    gcc-14
um           randconfig-2200-20261204    clang-21   smatch
x86_64                          kexec    clang-22
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64       randconfig-2300-20261203    clang-22   sparse
x86_64       randconfig-2301-20261203    clang-22   sparse
x86_64       randconfig-2302-20261203    clang-22   sparse
x86_64      randconfig-r2111-20261204    gcc-12.5.0 cocci
x86_64      randconfig-r2304-20261204    gcc-9.5.0  sparse
x86_64      randconfig-r2310-20261204    clang-22   sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2110-20261204    gcc-12.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
