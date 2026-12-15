package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
program leaf import p::*; (input logic [3:0] a);
  if ($bits(t_t) == 4) begin : g
    logic z;
  end
endprogram
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a));
  assign b = a;
endmodule
