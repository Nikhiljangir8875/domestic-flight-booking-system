**FREE
ctl-opt dftactgrp(*no) actgrp('DFBS') option(*srcstmt:*nodebugio);

// 1. File Declaration
dcl-f PAYDSPF workstn indDs(Inds);

// 2. Indicators
dcl-ds Inds qualified;
  F3  ind pos(3);
  F12 ind pos(12);
end-ds;

// 3. Variable Definitions for SQL & Calculations
dcl-s s_bkId    char(5);
dcl-s s_psgId   char(5);
dcl-s n_seatNo  packed(3:0); // Numeric seat number for SQL

dcl-s maxTkt    char(5);
dcl-s tktId     char(5);
dcl-s num       int(10);

// 4. Sub-procedure Prototype
dcl-pr Pad5 char(5);
  n int(10) const;
end-pr;

// 5. SQL Options
exec sql set option commit=*none, closqlcsr=*endmod;

// --- MAIN LOGIC START ---
dou Inds.F12 or Inds.F3;

  // Clear DSPF Screen Fields (Must match your DDS exactly)
  BKID = '';
  PSGID = '';
  SEATNO = ''; // Changed from SEATSTR to match DSPF

  exfmt PAY;

  if Inds.F3 or Inds.F12;
    leave;
  endif;

  // Validation
  if %trim(BKID) = '' or %trim(PSGID) = '' or %trim(SEATNO) = '';
    dsply 'BookingId/PassengerId/Seat required';
    iter;
  endif;

  // Numeric Validation for Seat
  monitor;
    n_seatNo = %dec(SEATNO:3:0); // Changed from SEATSTR to SEATNO
  on-error;
    dsply 'Seat must be numeric';
    iter;
  endmon;

  // Generate next Ticket ID (TKTID)
  maxTkt = '00000';
  exec sql
    select coalesce(max(tktId), '00000')
    into :maxTkt
    from TICKETPF;

  num = %int(maxTkt) + 1;
  tktId = Pad5(num);

  // Map DSPF values to Local variables for SQL
  s_bkId = BKID;
  s_psgId = PSGID;

  // Insert Record into Ticket Table
  exec sql
    insert into TICKETPF
      (tktId, bkId, psgId, TktSeatNum, tktStatus, tktRemark)
    values
      (:tktId, :s_bkId, :s_psgId, :n_seatNo, 'A', 'Issued');

  if SQLCODE <> 0;
    dsply ('SQL Error: ' + %char(SQLCODE));
  else;
    dsply ('Success! TKTID=' + tktId);
  endif;

enddo;

*inlr = *on;
return;
// --- MAIN LOGIC END ---

// --- PROCEDURES (At the bottom) ---
dcl-proc Pad5;
  dcl-pi *n char(5);
    n int(10) const;
  end-pi;
  dcl-s s varchar(20);
  s = %char(n);
  return %subst('00000' + s : %len('00000' + s) - 4 : 5);
end-proc;

