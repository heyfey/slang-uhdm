package p;
  typedef enum logic [2:0] {A, B} e_t;
endpackage
module leaf import p::*; (input logic [3:0] a, output logic [3:0] b);
  if ($bits(e_t) == 3) begin : g
    assign b = a;
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
