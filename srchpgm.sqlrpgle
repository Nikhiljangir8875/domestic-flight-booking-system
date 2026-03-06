**FREE
ctl-opt dftactgrp(*no) actgrp('DFBS') option(*srcstmt:*nodebugio);

// 1. File Declaration
dcl-f SRCHDSPF workstn indDs(Inds);

// 2. Indicators
dcl-ds Inds qualified;
  F3  ind pos(3);
  F12 ind pos(12);
end-ds;

// 3. Variables to hold search results
dcl-s s_fltId   char(5);
dcl-s s_price   packed(5:0);

// 4. SQL Options
exec sql set option commit=*none, closqlcsr=*endmod;

// --- MAIN LOGIC START ---
dou Inds.F12 or Inds.F3;

  // Screen fields clear karein (As per your DDS)
  ORIGIN = '';
  DEST = '';

  exfmt SRCH;

  if Inds.F3 or Inds.F12;
    leave;
  endif;

  // --- ACTUAL SEARCH LOGIC ---
  // Table se flight dhoondhne ke liye SQL Query
  exec sql
    select fltId, fltTkPrice
    into :s_fltId, :s_price
    from FLIGHTPF
    where fltOrigin = :ORIGIN and fltDest = :DEST;

  if SQLCODE = 0;
    // Agar flight mil gayi toh details dikhayein
    dsply ('Flight Found: ' + s_fltId + ' | Price: ' + %char(s_price));
  else;
    // Agar flight nahi mili
    dsply 'No Flights Available for this route!';
  endif;

enddo;

*inlr = *on;
return;

