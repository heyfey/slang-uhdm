package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  for (genvar i = 0; i < $bits(t_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [11:0] b);
  for (genvar j = 0; j < 3; j++) begin : q
    leaf u (.a(a), .b(b[4*j+:4]));
  end
endmodule
