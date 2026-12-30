module leaf (input logic [P:0] a, output logic [7:0] o);
  parameter P = 3'b101;
  logic [P:0] q;
  assign o = 8'(a);
endmodule
module tC5 (output logic [7:0] o1, o2);
  leaf u1 (.a('0), .o(o1));
  leaf u2 (.a('0), .o(o2));
endmodule
