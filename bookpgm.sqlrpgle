**FREE
ctl-opt dftactgrp(*no) actgrp('DFBS') option(*srcstmt:*nodebugio);

dcl-f BOOKDSPF workstn indDs(Inds);

dcl-ds Inds qualified;
  F3  ind pos(3);
  F12 ind pos(12);
end-ds;

// Host Variables for SQL (DSPF fields se alag define kiye hain)
dcl-s s_usrId   char(5);
dcl-s s_fltId   char(5);
dcl-s s_depDate date;
dcl-s maxBk     char(5);
dcl-s s_bkId    char(5);
dcl-s num       int(10);

// Pad5 Prototype

exec sql set option commit=*none, closqlcsr=*endmod;

dou Inds.F12 or Inds.F3;
  // Clear DSPF Fields (Jo aapke DDS mein hain)
  USRID = '';
  FLTID = '';
  DEPDATE = '';

  exfmt BOOK;

  if Inds.F3 or Inds.F12;
    leave;
  endif;

  // Validation: Check if fields are empty
  if %trim(USRID) = '' or %trim(FLTID) = '' or %trim(DEPDATE) = '';
    dsply 'All fields are required!';
    iter;
  endif;

  // Date Conversion (DSPF Char to RPG Date)
  monitor;
    s_depDate = %date(%xlate('/' : '-' : DEPDATE) : *ISO);
  on-error;
    dsply 'Invalid Date! Use YYYY/MM/DD';
    iter;
  endmon;

  // Get Next Booking ID from Table
  maxBk = '00000';
  exec sql
    select coalesce(max(bkId), '00000')
    into :maxBk
    from BOOKINGPF;

  num = %int(maxBk) + 1;
  s_bkId = Pad5(num);

  // Map DSPF values to SQL Host Variables
  s_usrId = USRID;
  s_fltId = FLTID;

  // Insert Record
  exec sql
    insert into BOOKINGPF
      (bkId, usrId, fltId, bkDate, bkDepDate, bkStatus, bkRemark)
    values
      (:s_bkId, :s_usrId, :s_fltId, current date, :s_depDate, 'U', 'Success');

  if SQLCODE <> 0;
    dsply ('SQL Error: ' + %char(SQLCODE));
  else;
    dsply ('Success! BKID=' + s_bkId);
  endif;

enddo;

*inlr = *on;
return;

// Procedure to pad zeros (e.g., 1 -> 00001)
dcl-proc Pad5;
  dcl-pi *n char(5);
    n int(10) const;
  end-pi;
  dcl-s s varchar(20);
  s = %char(n);
  return %subst('00000' + s : %len('00000' + s) - 4 : 5);
end-proc;

