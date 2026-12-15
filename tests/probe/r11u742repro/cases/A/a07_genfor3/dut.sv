package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
module dut (input logic [3:0] a, output logic [11:0] b);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (.a(a), .b(b[i*4+:4]));
  end
endmodule
