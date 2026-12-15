package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module leaf import p::*; #(parameter bit E = 1'b0) (input logic [3:0] a, output logic [3:0] b);
  if (E) begin : f
    assign b = ~a;
  end else if ($bits(t_t) == 4) begin : g
    assign b = a;
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
