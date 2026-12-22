Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936531;
	b=rQMOCDTyPtvB2Fwv4GBcC1xY/sypgRlWVyuTqOnrKnJPjtNGwDoPkWMKHt1v79659eu0
	 dzmr4wpL/umxhFR9WjX4tsZUXNKMII8OkjwpZ1ipb+UjXaxTgtj4y+RPG5VRtWs46ADTc
	 mTvv6TIBmQLJmKmtrNTtl3Qy6eMUn8+Ksa4CT4QGGLmo/hJ+lHQ39tuB1YnTtyi1vaEA8
	 sCNnpoYHzqz7hLNTJ6l0c6flitlyt90crWtJAuy62wykhp9WzSDBT1Eoqpktbyb4U869e
	 oaUnz0zVLAo3NW+hwmgkVVS6+3jIjFp9K+XyMsWZ/l+RDCIxFVG1xcKfy+d71QzSu8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=wlIqT9l9pQG9nuFQXvNlxaD9Bgri/N+Od2e5UBz4/fY=;
	b=s19PT9zHQjNQz7f2RKowm4f/b8z67khj4xRD+rzpVDpJ+P3z001UzkgrXxsEZnDcelI6
	 0zeV+l62M2J268ejHVIlN6iB+LEOAIjoVKX1oTeRRompIUTYgMZ+7qH7viuPhphH9m335
	 2EzLYdhrvAfxd072LthUwUQaqcIczErYVmifH+fH9ogCCkq+/qlOFDjClgLSLtDWN0BoF
	 b1BUs6jDlFdj84vs4Mxk0juSzPyENtcfG8IAU6fzJ6iqd6v2SO7PgP8FrPWacbyH/HOag
	 62duIGq5COmtsJ0HGzW4rxS/SxmwO+FZduP6bvDGi/0n06XK+tdgL395xs69G5UpwdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCE3606A333
	for <linux-nilfs@vger.kernel.org>; Tue, 22 Dec 2026 10:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCE3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-4f61e12e8e0so40402b6e.0
        for <linux-nilfs@vger.kernel.org>; Tue, 22 Dec 2026 02:48:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936530; x=1798541330;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlIqT9l9pQG9nuFQXvNlxaD9Bgri/N+Od2e5UBz4/fY=;
        b=h3M7obLoxFRFb/A9N46MNY8jgtm7FGNcsAF6ZpbNm94nicofi1No8qiSjDb4KYne6C
         Ci2Ywrs+qYZ6oqV+i4Rq67y1MyMYkPWcLf7RbhjBAXkPSZxhJYyfRdOO9S5ftarO8l5e
         7REFxGc6E6UyaAt7hbprojQqha9a4MPCUsfJ1CTFqMKThnOVh/NweGfPljXccORfhzxV
         vNeH9IcMDpWsOUL+V/SBaHVUbxOEGYpJTq3kHnFTJnoLU2MRK0aO92LWHDkrvM6sPDhX
         zPznU60Hz1jhZa+8lBmuFZvd7uNlaLjOL7Iy18/qyQzfFjdKX8m9zE1TEEXDZZa/ohQY
         92Fw==
X-Forwarded-Encrypted: i=1; AL+hErEYEipQvQH/FDo7JwYceHoHx+izibbsogdhgmLl3/ILxCGr6BZ6qDsA+h1BR3ou0v7zxWzK9gztcEOpRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlG/Y0YWquULoF0DQEmwCAiIEmNyHKbfUqrYC9zQuseYTLYebb
	LDYLHw5/b79C0dKW3c+XlQPvBeI+ypEzkpnEtS5KnNpXjNtg4q7OB6FFHXFFGgopEzVeDkbY6N8
	18dMJlL/5SF/5BzpkrjuFuAuyGtJ6gUvg/BwB1C2E1miBwHAMVBf+D7G18E8=
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:178f:b0:580:36ec:ef68 with SMTP id
 5614622812f47-5899d9c154emr1201665b6e.24.1797936530265; Tue, 22 Dec 2026
 02:48:50 -0800 (PST)
Date: Tue, 22 Dec 2026 02:48:50 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2a5592.2b5b5d80.356c7.0a15.GAE@google.com>
Subject: [syzbot] [nilfs?] WARNING in nilfs_rename (3)
From: syzbot <syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, konishi.ryusuke@gmail.com, 
	konishi.ryusuke@lab.ntt.co.jp, linux-kernel@vger.kernel.org, 
	linux-nilfs@vger.kernel.org, slava@dubeyko.com, 
	syzkaller-bugs@googlegroups.com, torvalds@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    f0457033b41d Merge tag 'wq-for-7.5' of git://git.kernel.or..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=117227b5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=2d601ddc426e88da
dashboard link: https://syzkaller.appspot.com/bug?extid=dab3cb93879bd14d4b65
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=107a5a87580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=147a5a87580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-f0457033.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/6b13c115c068/vmlinux-f0457033.xz
kernel image: https://storage.googleapis.com/syzbot-assets/29ba5c3deb6b/bzImage-f0457033.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/29573cbeb998/mount_0.gz

The issue was bisected by AI to:

commit d25006523d0b9e49fd097b2e974e7c8c05bd7f54
Author: Ryusuke Konishi <konishi.ryusuke@lab.ntt.co.jp>
Date:   Tue Apr 7 02:01:34 2009 +0000

    nilfs2: pathname operations

reasoning:      https://syzkaller.appspot.com/ai_job?id=0b5b95c1-9084-4af8-b6ae-b3c6d11a11b6

AI-generated root cause summary:
In NILFS2, nilfs_read_inode_common() only rejects on-disk inodes with
i_links_count == 0 and fails to validate that directory inodes have i_nlink >=
2. When nilfs_rename() replaces an existing directory entry (new_inode), it
checks nilfs_empty_dir(new_inode) but does not validate new_inode->i_nlink
before calling drop_nlink(new_inode) twice when old_is_dir is true (lines
422-424). On a corrupted NILFS2 image containing an empty directory with i_nlink
== 1, the first drop_nlink() drops i_nlink to 0 (and increments
sb->s_remove_count), and the second drop_nlink() triggers WARN_ON(inode->i_nlink
== 0) at fs/inode.c:408 and underflows i_nlink to UINT_MAX.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=dab3cb93879bd14d4b65

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d25006523d0b ("nilfs2: pathname operations")

------------[ cut here ]------------
inode->i_nlink == 0
WARNING: fs/inode.c:408 at drop_nlink+0xc5/0x110 fs/inode.c:408, CPU#0: syz.0.18/5814
Modules linked in:
CPU: 0 UID: 0 PID: 5814 Comm: syz.0.18 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:drop_nlink+0xc5/0x110 fs/inode.c:408
Code: c0 07 00 00 be 08 00 00 00 e8 87 a5 e3 ff f0 48 ff 83 c0 07 00 00 5b 41 5c 41 5e 41 5f 5d c3 cc cc cc cc cc e8 3c e8 68 ff 90 <0f> 0b 90 eb 81 44 89 f1 80 e1 07 80 c1 03 38 c1 0f 8c 5b ff ff ff
RSP: 0018:ffffc9000650f9f0 EFLAGS: 00010293
RAX: ffffffff82617104 RBX: ffff888044d9cd70 RCX: ffff888034c7a580
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: ffffffff91bec57f R09: 1ffffffff237d8af
R10: dffffc0000000000 R11: fffffbfff237d8b0 R12: 1ffff110089b39b7
R13: ffff888044d9d990 R14: ffff888044d9cdb8 R15: dffffc0000000000
FS:  00007fc400bda6c0(0000) GS:ffff88808a9bf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fe38eb40286 CR3: 000000005718b000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 nilfs_rename+0x4b0/0x8a0 fs/nilfs2/namei.c:424
 vfs_rename+0xdcd/0x1130 fs/namei.c:6333
 filename_renameat2+0x54e/0x9f0 fs/namei.c:6451
 __do_sys_renameat2 fs/namei.c:6480 [inline]
 __se_sys_renameat2+0x5a/0x2c0 fs/namei.c:6475
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fc3ffda9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fc400bda028 EFLAGS: 00000246 ORIG_RAX: 000000000000013c
RAX: ffffffffffffffda RBX: 00007fc400036190 RCX: 00007fc3ffda9c99
RDX: 0000000000000004 RSI: 00002000000000c0 RDI: 0000000000000005
RBP: 00007fc3ffe3d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000200000000100 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fc400036228 R14: 00007fc400036190 R15: 00007fff4f162a38
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
