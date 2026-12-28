Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489434;
	b=oikaCNtGFXxlB5rBHfD8Fld4NTx7tTdztp1obl/HNsn8cqHJyaCGcmn+1Qn2DfVGwuwg
	 fNGx94AItjJAzUjHXLiY0Yve5ROnw02JEb0HoCccgONP5qZctp9L7lZxG8JDSW6a8BLqQ
	 q/Jmscz5TFM7QmiTHI8Ba09cQHiDzS0KjjCtCA07Kl4Y+ekgrdvdoBUYR9e5tbM4Z+XPc
	 2ifEy95M89N6Pz10gmbjcG4e9TPj3TXa8WdS3am0sPV552TD/Fq8GjSO9bFS1Kua0P3TH
	 4Hl8KYzqwLUc4HF/bpQ0G/5r1ykL9DB5kqYnlY3Hj8AKcqbcYqmeRa807xuU7i3XbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ygCz5N+IY+kGpNWQdwoeTLPQE3Xx1J62O1dFNpRMiPo=;
	b=PnJx2A5gWFWz8l+sZbvigapMBlatejD2RJPBNTo/RPVnjBaP71xiHq+PtbgY76U5IRPe
	 oNPwIqmhHv8Z1vSyXsYd3CpPGwLxRYxE32uMz2YyPluQIXuIIA4AM7A6vmWpSdFG8UjQi
	 M4Md2LElCg2FBVOGM0SUCsARWOUvUAPMmuFPUDYHEbNwScxYPjn8vJ8cLYbQdnyPuM/Dk
	 FbOeOGft2LjEka1tknr6vj/PwzSJpzAx5t6twPwpUDu3h2uTZyPWlPekNvPliKcZ5C94K
	 dqAOc2xEBHev7vAZQvjQqcrb8HEXytdrvgdPtI+gcIKK1W/sXZECTXpSMmL6YnG82MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IINM60Pz;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFE0606A31F
	for <linux-nilfs@vger.kernel.org>; Mon, 28 Dec 2026 20:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IINM60Pz
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b95772f672so15923937b3.3
        for <linux-nilfs@vger.kernel.org>; Mon, 28 Dec 2026 12:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798489432; x=1799094232; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygCz5N+IY+kGpNWQdwoeTLPQE3Xx1J62O1dFNpRMiPo=;
        b=IINM60Pz+YrrQ7o4sN/nXNcBKJLhUsxD8Kd+ABrZIoKIkII5mTGftzHKkRc6XLve2M
         YVznAXWqTF3VT1pp8w9lFWX6TBUHCA4qDWoNOO/GqXiH9P3jFxTIefvSd8ltulCEOCh8
         4GQdLnzDZv+GJCnbF2qcTZcZir3j0sY91TkowvW8ruRudlsEd+yseBnzXiV/nD26M0C4
         AQWv58jMkLmcmduhQeB/iVsEeCP2gGs5OBIqa3vGh6ycunMgbykk7v1OiB8vPlwI0wIx
         Gh8sBcclwbFUeDcU+W41pAv4jkkVQbxRiIwra9enDzWnCEuDojNrZ0YBqsILdWzh4TLT
         kuRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489432; x=1799094232;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ygCz5N+IY+kGpNWQdwoeTLPQE3Xx1J62O1dFNpRMiPo=;
        b=uNBUeoYbNgQab8ktIgne7nK6eaVMOkFq6jWQP6PRjgNCO5LOIUfmtGniUzsWdODwbR
         ++j8bbK4me++Ln08b7zi6g85FPkNWtJ4cPguxVv67HwOpmqFxuywylEf5CkxfV6gOkJC
         23ry8qVsADDKn+5UavGSI/m0jWzwcJ99SY0fX3CDv1WP5nO3N5jBnGUG1HZVhkl+uMPu
         F/kOpSEEckAoDYJ5BjaFlTuF5Dhr8m/MUuusIgwbSQK8LFHHluojc9oN5k06KAaXRE3T
         H/7ddwAo5mRadzQPn0YiWGW+nppknxbxaPXpwKy416Fpm2GayJExxrq6znT32JQEVim0
         OLVQ==
X-Gm-Message-State: AB4q+uFNOVoDkH7ZxIOAJpUQatD4gCTVMsoEnTIqir80LdUOZDVrxC2N
	L5J1qVwlLPWQEzqSWTkKUKQFxoVkvxmXDi1BaO5L0mPqT3f30OHASTyOt1i/5Z9pQmo=
X-Gm-Gg: AZFdTZd40LAE/bk/K2FfzIFaPzQoPW5zxfWNVgL5Bp7U60KPauVFErAHz2md3zstcpi
	+ARxBEnFb+Q0+QMmf8lmmkm4RFlWq3nvC/YRrH1fU1mPGtIw402Zsx0ttqzvEfNzDoINsdK/E0j
	imQl6+hrRLnlnUgTlR62k2lueXASZdm0UvKjye9FH97/wuIH+N6FvUd5iS+vVWTQmP4RWsr+rJ9
	YUMADuHaWqbU9BW1hCbZKpZt9gE52T0wRg7CvcJNZGm9arlBBZ8VYB0CAD6UfkgQ8xna+yKWTS9
	eF98+Ez2h+6X5r7BII1I76mcOFJztBawQz6lpxhXWe6iUZUW4T3FH8ADYAOBFYrc+Akxfjk/+Uq
	upoz+M4p4AX8UO4EByXUg6FZ29udmjmcpdz5VhKDc7updlD1FDQJbWtWt33DWn/qTE/YmDhJdMs
	0q/9vqBq1s65QQf9jZm+RSK44CTC69OtO9g+670qydhU6PD2xsBbl3Zfj6OJiwukJRvy8UVqTPF
	Z6gqcBAfArzpMgKBtr7B42+BJ3HXk5ApbtgD4ooZuOJLGfRj09BA5SB2B/DiKLzTs2byzq3fpkt
	I49W+qrT0n6muxjRxztJ41KbJpBIsjL/FLed36KLH7O+FP9j+rCCINFvTuyeFL/C/IZF/UTLZNg
	7QQ33luxbR4W/6O7UMysLBlIOrVtlgsBw5Rd1goHYqf3duD3YHbgh7T2ag3YsEX1trUkpE3RLqU
	b+5FgPkt3e95X3EQbrYTy8+QQOsdu5/Gg+J0ZjDDGHmF6+TKD3mEPzxponhtLJnQ==
X-Received: by 2002:a05:690c:a212:10b0:8b8:fbc0:2ac7 with SMTP id 00721157ae682-8b91929722amr41494367b3.42.1798489432345;
        Mon, 28 Dec 2026 12:23:52 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:7dd1:a88f:852b:30dc? ([2600:1700:6476:1430:7dd1:a88f:852b:30dc])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b92603ade3sm78733717b3.14.2026.12.28.12.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:23:51 -0800 (PST)
Message-ID: <ee59c1a82171a1c2ee269d0cc7c8091b0da7eb61.camel@dubeyko.com>
Subject: Re: [PATCH] nilfs2: fix link count warning in nilfs_rename()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Cole Zill <coleazill@gmail.com>, Ryusuke Konishi
 <konishi.ryusuke@gmail.com>
Cc: linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Date: Mon, 28 Dec 2026 12:23:49 -0800
In-Reply-To: <20261226210502.37797-1-coleazill@gmail.com>
References: <20261226210502.37797-1-coleazill@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 15:05 -0600, Cole Zill wrote:
> When nilfs_rename() overwrites an existing empty directory, it calls
> drop_nlink(new_inode) twice without checking new_inode->i_nlink. On a
> corrupted filesystem image where an empty directory inode has a link
> count less than 2, the second drop_nlink() triggers
> WARN_ON(inode->i_nlink =3D=3D 0) and underflows i_nlink.

Thanks for the patch. But I don't think that this is what the syzbot
reproducer does. The image has no empty directory with a link count
below 2. file1 and file2 in the root directory are regular files:
file1 has i_nlink 1, and file2 and file3 are hard links of one inode
with i_nlink 2. So renameat2(file2, file1) renames a regular file over
a regular file, and the warning at namei.c:424 comes from the
unconditional drop_nlink(), not from the directory branch.

The link count of file1 is already zero because the previous
rename(".\x02", "./file1") failed. The image is mounted with
MS_SYNCHRONOUS | MS_DIRSYNC, so nilfs_transaction_commit() at the end
of nilfs_rename() waits for the log write. The reproducer runs the
calls in threads. When the process exits, the thread in rename gets a
fatal signal, and nilfs_segctor_sync() returns -EINTR (see commit
7131aaa74bcc ("nilfs2: ignore non-fatal signals during synchronous log
write wait")). At this point, nilfs_rename() has already dropped the
link count of file1 to zero in memory. But vfs_rename() doesn't call
d_move() for a failed rename, so the dentry of file1 still points to
this inode. The second rename thread waits for the directory lock and
then calls nilfs_rename() with new_inode->i_nlink =3D=3D 0.

I can reproduce it without any corrupted image. A fresh nilfs2 volume
is mounted with -o sync, and it has three files a, b and c. One thread
renames a over b, the second thread renames c over b, and the process
calls exit_group() after a delay of 0-6 ms:

base 204d9a62039b, regular files:      WARNING in drop_nlink()
base 204d9a62039b, directories:        WARNING in drop_nlink()
your patch, regular files:             WARNING in drop_nlink()
your patch, directories:               no warning, "inconsistent empty
                                       directory link count 0"

>=20
> Follow the same pattern as nilfs_rmdir(): warn with nilfs_warn() when
> new_inode->i_nlink !=3D 2 and use clear_nlink(new_inode) instead of
> calling drop_nlink(new_inode) twice, keeping a single drop_nlink()
> for non-directory targets.

The directory part is correct, and it is consistent with nilfs_rmdir().
But the non-directory branch is not changed, and the reported warning
stays there. Could you check the link count for non-directory targets
too? For example, like this (on top of your patch):

--- a/fs/nilfs2/namei.c
+++ b/fs/nilfs2/namei.c
@@ -426,6 +426,10 @@ static int nilfs_rename(const struct mnt_idmap
*idmap,
                                           new_inode->i_nlink,
                                           (unsigned long
long)new_inode->i_ino);
                        clear_nlink(new_inode);
+               } else if (unlikely(!new_inode->i_nlink)) {
+                       nilfs_warn(new_dir->i_sb,
+                                  "renaming over nonexistent file
(ino=3D%llu)",
+                                  new_inode->i_ino);
                } else {
                        drop_nlink(new_inode);
                }

With this change, the regular file test hits the race 13 times in 87
runs, every time it prints "renaming over nonexistent file", and there
is no warning.

Please, also rework the commit message. It should describe the real
trigger: a failed synchronous commit leaves the in-memory link count
dropped, while the dentry still points to the inode. A corrupted image
is the second way to get there. Also, it would be good to say that
this is hardening. It removes the warning and the underflow, but the
in-memory state after the failed rename is still inconsistent with the
dentry cache. A complete fix of that is a larger change.

>=20
> Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Ddab3cb93879bd14d4b65

Without the non-directory part, the patch doesn't close this report.

> Fixes: d25006523d0b ("nilfs2: pathname operations")
> Signed-off-by: Cole Zill <coleazill@gmail.com>
> ---
> =C2=A0fs/nilfs2/namei.c | 11 +++++++++--
> =C2=A01 file changed, 9 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
> index 4a65f37533..2aa850e60c 100644
> --- a/fs/nilfs2/namei.c
> +++ b/fs/nilfs2/namei.c
> @@ -419,9 +419,16 @@ static int nilfs_rename(const struct mnt_idmap
> *idmap,
> =C2=A0			goto out_dir;
> =C2=A0		nilfs_mark_inode_dirty(new_dir);
> =C2=A0		inode_set_ctime_current(new_inode);
> -		if (old_is_dir)
> +		if (old_is_dir) {
> +			if (unlikely(new_inode->i_nlink !=3D 2))
> +				nilfs_warn(new_dir->i_sb,
> +					=C2=A0=C2=A0 "inconsistent empty
> directory link count %u (ino=3D%llu)",
> +					=C2=A0=C2=A0 new_inode->i_nlink,
> +					=C2=A0=C2=A0 (unsigned long
> long)new_inode->i_ino);
> +			clear_nlink(new_inode);
> +		} else {
> =C2=A0			drop_nlink(new_inode);
> -		drop_nlink(new_inode);
> +		}
> =C2=A0		nilfs_mark_inode_dirty(new_inode);
> =C2=A0	} else {
> =C2=A0		err =3D nilfs_add_link(new_dentry, old_inode);

I tested your patch with the change above in a KASAN/lockdep VM on
top of 204d9a62039b. xfstests -g quick on nilfs2 has no new failures
and no kernel warnings.

Thanks,
Slava.
