package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  for (genvar i = 0; i < $clog2($bits(t_t)); i++) begin : g
    assign b[i] = a[i];
  end
  assign b[3:2] = a[3:2];
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
