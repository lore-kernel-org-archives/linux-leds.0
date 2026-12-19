Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690478;
	b=qT9ztFcZsCFEmeB0OLQSQN/w3HH2aBlHD/vMrEBoSo1+qcsXjQjDFxupLMoCbJlGKoGl
	 w1I787GCKKHTsotUqrvUK9PgQ7D5HIKTuiPLPzoALjbrDs547nrvH3Wvy++jvfNm1ebPG
	 O8veckRt3QcwpLcN80qXpOIdJCmp9ibHr5iRLLinugHuKf/K14KEiw/FbcqYF1C04fR2K
	 JocHKuz5oXxLY5QBa8CIpgGRmjDha8lViboDjGijC/vn8sxWlCx5cTwDNzT1kP9U7ltH3
	 h6sPfj3r9jIP5EmDufyziKPOZIiJ7OZvfQWfBAvfJRWaGAZeYu4CqWK79lSUNcNH0NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=f8+0cqcOnfAXhGvEZmTNOsX1oJ8tLBCoBE103mIOhzc=;
	b=Gj/eTiDiuGBFgNd5wroKENrz9tfJeLokHhYrsDVGjbGrn2CTQsFrhybvc1DR+yY1Dz4O
	 hZfKymFch6gBIufZiSMswQm78sNjyHU5uB9BXjVAa/f6kGrXZpBEtpjrGx2myBVcg3ZTV
	 505z6C7mD8tHd55zpUBgSBZA/I4EDdFbXk9/aW4u8ro7CKz95Qzev7FY9sYRgN9rGQIat
	 wRkERFCXpRxzxh8dNwvtYax/qdSeTSCZxDmt8tyfcR7crosJTaH1AvBT3DWL4I7JA3gHr
	 9tL3xt4RSgZmIA9GQlr2AiPOBH8AfYoPrcTjOSetO+CXmTuY5uUdOcGQdOBBiS93m+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nHul2K7N;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA92606A32F
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 14:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA92606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nHul2K7N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797690476; x=1829226476;
  h=date:from:to:cc:subject:message-id;
  bh=f8+0cqcOnfAXhGvEZmTNOsX1oJ8tLBCoBE103mIOhzc=;
  b=nHul2K7NTrDEJU3H4CwD4U3SlGUSSauUOiBIP3C8g8lXuOI2Dmp98d80
   96TPciLRAvRjcctIryxU+5pmhH9VreTEGtxUhZ0i6PwXXn6GkMLTjU5lC
   6/udfpazgh/nxWnuZHp2dVaf/YuPFwUdyDKLkeBHW4z82omWjgjAqYG/d
   oIJ10muAoka7QSc1C5bGP9GV1XzP/RqYjW9crWPpkEmOrM3oVbSmD1Npb
   D52tLiUfoHbwwSjpxs/aNPxIJ/veW3aOvCvtTtx6C0B4+iXdf5SAeH9k1
   KDO2gquhc1tFxg4i7nTD1+U5gL4/cjQwsZ2rsOP0BiHp8Ri390dmeVxlx
   g==;
X-CSE-ConnectionGUID: WfRGuuJfSX+iAzzMnAtrIA==
X-CSE-MsgGUID: XpM4t+fOTo2fF0FNbwhUYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6695525"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6695525"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 06:27:56 -0800
X-CSE-ConnectionGUID: BLovluJERmmZYWNqBkbYBQ==
X-CSE-MsgGUID: CUhfwgtLQZegBlVzCcwFUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18292277"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 19 Dec 2026 06:27:54 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xevPb-00000000TMx-1vC3;
	Sat, 19 Dec 2026 14:27:51 +0000
Date: Sat, 19 Dec 2026 22:27:02 +0800
From: kernel test robot <lkp@intel.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-leds@vger.kernel.org
Subject: [lee-leds:for-leds-next] BUILD SUCCESS
 811324a0480318c72c662f66b2f895998ded4be7
Message-ID: <20261219222702.QA9gX2cr-lkp@intel.com>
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
branch HEAD: 811324a0480318c72c662f66b2f895998ded4be7  leds: flash: qcom: Add PMI632 flash subtype

elapsed time: 3019m

configs tested: 224
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261217    gcc-13.5.0
alpha        randconfig-2001-20261217    gcc-11.5.0
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha       randconfig-r2109-20261218    gcc-8.5.0  cocci
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261217    gcc-13.5.0
arc          randconfig-2001-20261217    gcc-15.3.0
arc          randconfig-2002-20261217    gcc-13.5.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2004-20261217    gcc-9.5.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2006-20261217    gcc-8.5.0
arc          randconfig-2007-20261217    gcc-8.5.0
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arm             davinci_all_defconfig    clang-24
arm                         defconfig    clang-20
arm              jornada720_defconfig    clang-23
arm          randconfig-2000-20261217    clang-24
arm          randconfig-2001-20261217    gcc-13.5.0
arm          randconfig-2002-20261217    clang-22
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2005-20261217    gcc-8.5.0
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261217    clang-24
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2002-20261217    gcc-14.4.0
arm64        randconfig-2003-20261217    clang-19
arm64        randconfig-2004-20261217    clang-24
arm64        randconfig-2005-20261217    clang-24
arm64        randconfig-2006-20261217    clang-21
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64       randconfig-r2101-20261217    clang-24   cocci
arm64       randconfig-r2103-20261217    clang-24   cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2001-20261217    gcc-15.3.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261217    clang-23
hexagon      randconfig-2001-20261217    clang-24
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2003-20261217    clang-17
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon     randconfig-r2104-20261217    clang-24   cocci
i386                        defconfig    clang-23
i386         randconfig-2000-20261217    gcc-13
i386         randconfig-2001-20261217    clang-23
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2003-20261217    clang-23
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2006-20261217    clang-23
i386         randconfig-2007-20261217    clang-23
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2010-20261217    clang-23
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2012-20261217    clang-23
i386         randconfig-2100-20261217    clang-23   cocci
i386         randconfig-2101-20261217    clang-23   cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2103-20261217    clang-23   cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2302-20261217    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261217    clang-18
loongarch    randconfig-2001-20261217    gcc-16.2.0
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2003-20261217    gcc-16.2.0
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch   randconfig-r2306-20261217    clang-18   sparse
m68k                        defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261217    gcc-16.2.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2200-20261217    gcc-10.5.0 smatch
m68k        randconfig-r2301-20261217    gcc-13.5.0 sparse
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261217    gcc-9.5.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2309-20261217    gcc-13.5.0 sparse
mips         randconfig-2000-20261217    gcc-8.5.0
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2002-20261217    clang-17
mips         randconfig-2200-20261217    clang-24   smatch
mips        randconfig-r2100-20261217    clang-17   cocci
mips        randconfig-r2110-20261218    clang-24   cocci
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261217    gcc-11.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2002-20261217    gcc-11.5.0
nios2        randconfig-2003-20261217    gcc-11.5.0
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261217    gcc-16.2.0
openrisc     randconfig-2001-20261217    gcc-11.5.0
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc    randconfig-r2108-20261218    gcc-13.5.0 cocci
openrisc    randconfig-r2303-20261217    gcc-16.2.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2002-20261217    gcc-11.5.0
parisc       randconfig-2003-20261217    gcc-8.5.0
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc      randconfig-r2305-20261217    gcc-8.5.0  sparse
parisc      randconfig-r2308-20261217    gcc-10.5.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261217    gcc-12.5.0
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2002-20261217    gcc-16.2.0
powerpc      randconfig-2003-20261217    clang-21
powerpc      randconfig-2004-20261217    clang-17
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc     randconfig-r2111-20261218    gcc-12.5.0 cocci
powerpc     randconfig-r2311-20261217    gcc-8.5.0  sparse
powerpc             tqm5200_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    clang-24
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2001-20261217    clang-24
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2004-20261217    clang-21
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64   randconfig-r2307-20261217    clang-24   sparse
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261217    clang-23
riscv        randconfig-2001-20261217    clang-24
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2004-20261217    gcc-16.2.0
riscv        randconfig-2005-20261217    clang-17
riscv        randconfig-2006-20261217    clang-24
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2200-20261217    clang-21   smatch
riscv       randconfig-r2105-20261217    clang-24   cocci
s390                        defconfig    clang-23
s390         randconfig-2000-20261217    clang-17
s390         randconfig-2001-20261217    clang-24
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2003-20261217    gcc-10.5.0
s390         randconfig-2004-20261217    gcc-12.5.0
s390         randconfig-2005-20261217    clang-24
s390         randconfig-2006-20261217    clang-24
s390         randconfig-2007-20261217    clang-17
s390         randconfig-2200-20261217    gcc-10.5.0 smatch
s390        randconfig-r2300-20261217    clang-17   sparse
s390        randconfig-r2304-20261217    gcc-8.5.0  sparse
sh                          defconfig    gcc-16.2.0
sh                  polaris_defconfig    gcc-16.2.0
sh           randconfig-2000-20261217    gcc-16.2.0
sh           randconfig-2001-20261217    gcc-16.2.0
sh           randconfig-2002-20261217    gcc-16.2.0
sh           randconfig-2003-20261217    gcc-15.3.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2005-20261217    gcc-11.5.0
sh           randconfig-2006-20261217    gcc-13.5.0
sh           randconfig-2007-20261217    gcc-11.5.0
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261217    gcc-13.5.0
sparc        randconfig-2001-20261217    gcc-8.5.0
sparc        randconfig-2002-20261217    gcc-16.2.0
sparc        randconfig-2003-20261217    gcc-8.5.0
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc       randconfig-r2302-20261217    gcc-15.3.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2001-20261217    gcc-10.5.0
sparc64      randconfig-2002-20261217    gcc-12.5.0
sparc64      randconfig-2003-20261217    clang-24
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261217    gcc-14
um           randconfig-2001-20261217    gcc-14
um           randconfig-2002-20261217    gcc-14
um           randconfig-2003-20261217    gcc-14
um           randconfig-2200-20261217    gcc-14     smatch
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2002-20261217    gcc-14
x86_64       randconfig-2003-20261217    gcc-14
x86_64       randconfig-2004-20261217    gcc-14
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2006-20261217    clang-23
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2008-20261217    clang-23
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2100-20261217    gcc-14     cocci
x86_64       randconfig-2101-20261217    clang-23   cocci
x86_64       randconfig-2102-20261217    clang-23   cocci
x86_64       randconfig-2103-20261217    clang-23   cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261217    clang-23   cocci
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261217    clang-23   sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64      randconfig-r2102-20261217    clang-23   cocci
x86_64      randconfig-r2106-20261218    gcc-14     cocci
x86_64      randconfig-r2310-20261217    clang-23   sparse
xtensa       randconfig-2000-20261217    gcc-15.3.0
xtensa       randconfig-2001-20261217    gcc-8.5.0
xtensa       randconfig-2002-20261217    gcc-11.5.0
xtensa       randconfig-2003-20261217    gcc-8.5.0
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2107-20261218    gcc-15.3.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
