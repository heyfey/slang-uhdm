module top();
  typedef enum logic [1:0] {RA, RB, RC, RD} e_t;
  function automatic e_t fe(input int x); return (x == 3) ? RC : RA; endfunction
  function automatic e_t fe2(input int x); return (x == 3) ? e_t'(2) : e_t'(1); endfunction
  function automatic int fe3(input int x); return (x == 3) ? RC : RD; endfunction
  localparam e_t A = fe(3), B = fe(1);
  localparam e_t C = fe2(3), D = fe2(0);
  localparam E = fe3(3), F = fe3(0);
endmodule
