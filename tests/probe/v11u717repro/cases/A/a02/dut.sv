package p;
  parameter int W = 8;
  localparam int LW = W * 2;
  typedef logic [$clog2(W)-1:0] t_t;
  task automatic tk(input t_t s, output logic o);
    o = s[0];
  endtask
endpackage
module top (input logic [2:0] s, output logic b);
  always_comb p::tk(s, b);
endmodule
