**FREE
ctl-opt dftactgrp(*no) actgrp('DFBS') option(*srcstmt:*nodebugio);

dcl-f MENUDSPF workstn indDs(Inds);

dcl-pr QCMDEXC extpgm('QSYS/QCMDEXC');
  cmd char(3000) const options(*varsize);
  len packed(15:5) const;
end-pr;

dcl-ds Inds qualified;
  F3  ind pos(3);
  F12 ind pos(12);
end-ds;

dcl-s choice char(2);
dcl-s v_cmd  varchar(100);

dou Inds.F12 or Inds.F3;
  clear choice;
  exfmt MENU;

  if Inds.F3 or Inds.F12;
    leave;
  endif;

  v_cmd = '';
  select;
    when %trim(choice) = '1';
      v_cmd = 'CALL PGM(NIKHIL8871/SRCHPGM)';
    when %trim(choice) = '2';
      v_cmd = 'CALL PGM(NIKHIL8871/BOOKPGM)';
    when %trim(choice) = '3';
      v_cmd = 'CALL PGM(NIKHIL8871/PAYPGM)';
    other;
      if %trim(choice) <> '';
        dsply 'Invalid Choice';
      endif;
      iter;
  endsl;

  if v_cmd <> '';
    monitor;
      QCMDEXC(v_cmd : %len(v_cmd));
    on-error;
      dsply 'Menu program call failed!';
    endmon;
  endif;
enddo;

*inlr = *on;
return;

