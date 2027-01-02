Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874630;
	b=LoaPYmTq69rVFHkcFOCrBaxXhQwaePWB4IyluRAWlMMsEYf01ua0xACmqQXwUmKWD2zD
	 6jZINajXf5ax6ManlrNPE3IL0AFYabLG34jocRcyV2ONwxzkY3t+YnBtXCQjcn5uklka9
	 WGavimPBLNSQUkWC+BOSfPgqb8gkSwqrlxIb9LWBtOkp61h7yAEL2ehaIoMy4KtAY74ay
	 +nuLWZzmPViwMKQvJ4QIEapHiqZx0dH3wa0k76TDGwhJK+W0LlbWkttofPg3s3cTZTHV1
	 hZhm3WbA+GGx6NKf6T1tGtNDj57U862l12DC/xshknkRzapwcnnbg1mK9YFBK1pMyKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bU0SxAJ0KHisWwjMGSH7gfx12WJJniDLixgk8PsMu78=;
	b=elfq3Xh0odoRJkKyasyaA+jLI8I6HXLwjtwuxWWmo5x4j5lbC4u3KM1So5mdKvShwS0E
	 7ZHp2NZKWb3rqxM/vNUGD/1Qtk5Yh3hWTlMwj14Actu+wJs+EZ02k9IYeTYrum+jWoKrY
	 cPhHgYcBufM0Dix8bAw7RUDvBVo1XrSJYC/Udtv9jZCVkKBVDe+ZZAzMi23+T3bXdJJfG
	 5RJGJaNrzipU8V/cvZH4R9ceXMc5BC7RXnIfUN81CW4Kp36kOmQ266BuOPhswA5GbjS4H
	 fP80n4XPaeNE0fpel0Xoz+W+NZW7UC5ghJyVBqf3y8X1Eos5VT3VCkGJXux65S5outg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqdLMWbc;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BED4606A31F
	for <linux-nilfs@vger.kernel.org>; Sat,  2 Jan 2027 07:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BED4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqdLMWbc
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so5020057a12.1
        for <linux-nilfs@vger.kernel.org>; Fri, 01 Jan 2027 23:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798874630; x=1799479430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bU0SxAJ0KHisWwjMGSH7gfx12WJJniDLixgk8PsMu78=;
        b=GqdLMWbcwVzFikWPDxE+5BKNNvKcg4uCvzVdIEmWUjQ2n2HAXPJOLiZPxuVkUbbpXr
         Ndla7xWCgtvkPxifndfps61LlMJu1LBVKnx6LFrmzzzqtXHD3MWKUJO9yNGhoBOL3r9E
         ALiiHksRecOtvpY1mm5ix7xYBprDg+2FIo43tlRICUaKPcZy86qGf3L1ZQxGNkryi/7F
         HsRxqqGtNdkl2R/mNuWYdbVnze6G6sBBKfZo2Aedq5XuKJ9V1C4IAo77DpWPFrrT9qCx
         Wy7fO38/RVhfBbH10eVkKSOyJRrct0FHzJsPvhYLkieRq9mgxljQVUhoDXZhKYGrIjZg
         We/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874630; x=1799479430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bU0SxAJ0KHisWwjMGSH7gfx12WJJniDLixgk8PsMu78=;
        b=hAco8yAp+t2/L7RvcuuDrVRlGCAX85szT4Y612ipzowaEIcv0cdqfNI/DGspClOkd8
         ohg10+zB2Un1b5V0Fxu5WRLtXQmCF6UmPSBQpawhzq3gKlEJT8YlHhtiHG84KC2XHg2N
         WOxXC+Jz9WqEkL4Y38w60IRpuo/u3wEas+LSzInCQTNToSxZj9TWZT/WLDqwHsDMhmUc
         e4b0naHdHB6AWduHod9zUF2SWoV4hI1QlH7f8F1MpRknE2YlGlVUpSrq3j93zLbgvrtv
         2Mn8imuGnBF+wdAyp3pE8Q/tqqL/uv860+JzMfomedDk60omeYMvcFVrp8tp8/VsEA2Y
         MA7g==
X-Gm-Message-State: AB4q+uErxNVJj3qtDv/OTyYCi2w6o+2cZ3PwPYqKn6nEbYxkycZ96LiO
	F4MxrCKssAz35sbormomSkxNDB5fteF2E6LbYp9rkBCrTJD81/PJHwRH
X-Gm-Gg: AZFdTZdE4Td7NyxBW3d86gLdsK3aZ35TUiZyPP6ss723xKhQbBG+WSQIY8r19UuyAi2
	hrNHkDP1KPcjitle9kj73ftjL+5sCDW2pExA2t+iaIRloinHbdpXimpMfNts+Ksr5TGQoaBx5Oj
	QcJf5ThmFEP3Jiw3IB+i6dJG0993UJnm/AyWYmVQ3BBh9RcHe1+cbCDnVBVm9KDF2pHZHM2G85L
	3SXBJBet+Q4TQUQv5AEs+vBzIdYj3/0QvIpb6IVYaLDz7YyUhCuAhIDu+IfiY8GOHhcaZacSbFy
	UNjmxGaPMXjuJ0Wia984Szi2/aOZfzpKOnYvr/PlOt8inBYSHtRB+eY6MKvsz6vdqwy7OjcadB8
	EQtfcY4OKls1nM7g7aJpkpGEk9a2e0YehpSQCrzEcZt8Dn8B2YxOuHY9zZyZZ1qfSSD7SZHyV88
	m10ogeUnJmFTQI99ZYFAarDFy1oNWGFHPHVLcx38ba5cEjlvh9MP/oWHkPXLTKpfhJhl1DwrEJQ
	ZwtKRee4cAVERVcPXo7xLB5CQMUFf5C5CkWkPCNvOKRHTwxiW1I5HN1kzIXiX33dOZ6d1QuPYEM
	Kx+rLlRj6WQxXIi9896RAE2lb69p7JOBXQAlrQpvt1FRUBPzRaTnL3tEUDQn4dMUaj+Nm5Ajvh1
	BoSJXBNR0vVdqRrcUve6M
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr21871347a91.20.1798874629634;
        Fri, 01 Jan 2027 23:23:49 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm64509067a91.5.2027.01.01.23.23.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:23:49 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nilfs2: fix endless readahead loop at mount
Date: Sat,  2 Jan 2027 15:23:46 +0800
Message-Id: <20270102072346.29074-1-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When nilfs_search_super_root() finds a log at the start of a segment, it
reads ahead the next segment. The number of that segment comes from the
disk and is not checked. If it is so large that the last block of the
segment is the highest possible sector_t value, the condition of the loop

	while (b <= end)
		__breadahead(nilfs->ns_bdev, b++, nilfs->ns_blocksize);

is always true. The mount never returns and can not be killed, and the CPU
is stuck in the kernel.

Skip the readahead if the segment does not exist. It is only an
optimization, and volumes with such a pointer which can be mounted today
can still be mounted.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI assistant,
was used to analyze it and to write this fix and changelog.

Fixes: 050b4142c9f3 ("nilfs2: apply readahead for recovery on mount")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
Reproduced, and the fix tested, on nilfs2.git for-next at 124a4904ee3a with
x86_64 in QEMU (2 CPUs). Not tested on real hardware.

xfstests on the same kernel (also in QEMU, 3 GB devices, default mkfs
options), 632 generic tests: 174 pass, 422 do not apply to nilfs2 or this
setup, 35 fail. generic/740 does not finish in this setup, and 21 slow
tests were left out.
The results are the same without and with the patch. As there is no fsck
for nilfs2, the volumes were not checked after the tests.

A reproducer is available for the maintainers on request.

 fs/nilfs2/recovery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
index f5e0d86abb..986180146d 100644
--- a/fs/nilfs2/recovery.c
+++ b/fs/nilfs2/recovery.c
@@ -967,7 +967,7 @@ int nilfs_search_super_root(struct the_nilfs *nilfs,
 			goto failed;
 		}
 
-		if (pseg_start == seg_start) {
+		if (pseg_start == seg_start && nextnum < nilfs->ns_nsegments) {
 			nilfs_get_segment_range(nilfs, nextnum, &b, &end);
 			while (b <= end)
 				__breadahead(nilfs->ns_bdev, b++,

base-commit: 124a4904ee3a18a6e98b386d711fa55ecc12c597
-- 
2.43.0

