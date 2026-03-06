**FREE
ctl-opt dftactgrp(*no) actgrp('DFBS') option(*srcstmt:*nodebugio);

dcl-f MENUDSPF workstn indDs(Inds);

// QCMDEXC    (Zaruri)
dcl-pr QCMDEXC extpgm('QSYS/QCMDEXC');
  cmd char(3000) const options(*varsize);
  len packed(15:5) const;
end-pr;

dcl-ds Inds qualified;
  F3  ind pos(3);  // Position theek ki gayi
  F12 ind pos(12); // Position theek ki gayi
end-ds;

dcl-s choice char(2);
dcl-s cmd char(3000); // callp ke liye fixed length char behtar hai
dcl-s cmdLen packed(15:5);

dou Inds.F12 or Inds.F3;

  clear choice;
  exfmt MENU;

  if Inds.F3 or Inds.F12;
    leave;
  endif;

  select;
    when choice = '1';
      cmd = 'CALL PGM(NIKHIL8871/SRCHPGM)';
    when choice = '2';
      cmd = 'CALL PGM(NIKHIL8871/BOOKPGM)';
    when choice = '3';
      cmd = 'CALL PGM(NIKHIL8871/PAYPGM)';
    other;
      if %trim(choice) <> '';
        dsply 'Invalid Choice';
      endif;
      iter;
  endsl;

  cmdLen = %len(%trim(cmd));
  QCMDEXC(%trim(cmd): cmdLen); // Prototype use karke call karein

enddo;

*inlr = *on;
return;

