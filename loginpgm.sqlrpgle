**FREE
ctl-opt dftactgrp(*no) actgrp('ARIANO') option(*srcstmt:*nodebugio);

dcl-f LOGINDSPF workstn indDs(Inds);

dcl-pr QCMDEXC extpgm('QSYS/QCMDEXC');
  cmd char(3000) const options(*varsize);
  len packed(15:5) const;
end-pr;

dcl-ds Inds qualified;
  F3  ind pos(3);
  F5  ind pos(5);
end-ds;

dcl-s dbPass   varchar(20);
dcl-s dbRole   varchar(10);
dcl-s dbStatus char(1);
dcl-s v_cmd    varchar(100);

exec sql set option commit = *none, closqlcsr = *endmod;

dou Inds.F3;
  exfmt SIGNON;

  if Inds.F3;
    leave;
  endif;

  if Inds.F5;
    USERID = '';
    PASSWORD = '';
    iter;
  endif;

  // 1. SQL Logic - Added UPPER to handle small/capital letters
  exec sql
    select userPass, userRole, status
      into :dbPass, :dbRole, :dbStatus
      from NIKHIL8871/LOGINPF
     where UPPER(userId) = UPPER(TRIM(:USERID));

  if sqlcod <> 0;
    dsply ('User Not Found: ' + %trim(USERID));
    iter;
  endif;

  // 2. Status Check
  if %trim(dbStatus) <> 'A';
    dsply 'User account is not Active.';
    iter;
  endif;

  // 3. Password Validation
  if %trim(dbPass) <> %trim(PASSWORD);
    dsply 'Invalid Password. Try again.';
    iter;
  endif;

  // 4. Role-Based Redirection with Error Handling
  select;
    when %upper(%trim(dbRole)) = 'ADMIN';
      v_cmd = 'CALL PGM(NIKHIL8871/ADMINPGM)';

    when %upper(%trim(dbRole)) = 'AIRLINE';
      v_cmd = 'CALL PGM(NIKHIL8871/AIRPGM)';

    when %upper(%trim(dbRole)) = 'USER' or %upper(%trim(dbRole)) = 'PASSENGER';
      v_cmd = 'CALL PGM(NIKHIL8871/USERPGM)';

    other;
      dsply ('Role Mismatch: ' + dbRole);
      iter;
  endsl;

  // Execute Call with dynamic length to avoid failure
  monitor;
    QCMDEXC(v_cmd : %len(v_cmd));
  on-error;
    dsply 'Failed to call program! Check Lib/Pgm.';
  endmon;

enddo;

*inlr = *on;
return;

