package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  parameter t_t On = 4'b0101;
endpackage
module leaf import p::*; (input t_t a, output logic [3:0] b);
  for (genvar i = 0; i < $bits(t_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut import p::*; (input t_t a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
