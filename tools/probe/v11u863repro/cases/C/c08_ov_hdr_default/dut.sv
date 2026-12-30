module leaf8 #(parameter P = 'h5) (input logic [P:0] a, output logic [7:0] o);
  logic [P:0] q;
  assign o = 8'(a);
endmodule
module tC8 (output logic [7:0] o1, o2);
  leaf8 u1 (.a('0), .o(o1));
  leaf8 #(5) u2 (.a('0), .o(o2));
endmodule
