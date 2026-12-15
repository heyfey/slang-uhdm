package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  typedef t_t u_t;
  typedef logic [1:0] [3:0] pk_t;
  typedef logic [3:0] uk_t [2];
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  generate
    if ($bits(p::t_t) == 4) begin : g
      assign b = a;
    end
  endgenerate
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
