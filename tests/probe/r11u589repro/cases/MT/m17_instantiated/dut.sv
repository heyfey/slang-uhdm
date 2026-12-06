module prg (input logic [3:0] a, output logic b);
endmodule
module top;
  logic [3:0] x;
  logic y;
  prg u (.a(x), .b(y));
endmodule
