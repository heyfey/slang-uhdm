package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
module dut #(parameter bit E = 1'b1) (input logic [3:0] a, output logic [3:0] b, output logic [3:0] c);
  if (E) begin : g
    leaf u (.a(a), .b(b));
    leaf v (.a(a), .b(c));
  end
endmodule
