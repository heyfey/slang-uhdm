interface ifq;
  typedef struct packed { logic hi; logic [6:0] lo; } rec_t;
  function automatic logic [6:0] low7(input logic [7:0] u); return u[6:0]; endfunction
  function automatic rec_t build(input logic [7:0] s); return '{hi: s[7], lo: low7(s)}; endfunction
  rec_t m;
  logic [7:0] s;
  always_comb m = build(s);
endinterface
module dut (input logic [7:0] s, output logic [7:0] m);
  ifq u();
  assign u.s = s;
  assign m = u.m;
endmodule
