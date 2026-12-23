package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input t_t a, output t_t b);
  function automatic t_t f(t_t x);
    return x;
  endfunction
  assign b = f(a);
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
