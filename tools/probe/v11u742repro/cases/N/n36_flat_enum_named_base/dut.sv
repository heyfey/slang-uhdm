package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  typedef enum t_t {A, B} e_t;
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  if ($bits(e_t) == 4) begin : g
    assign b = a;
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
