module tC7a (input logic [P:0] a, output logic [7:0] o);
  parameter P = 3'b101;
  assign o = 8'(a);
endmodule
module tC7b (input logic [P:0] a, output logic [7:0] o);
  parameter P = 'h3;
  logic [P:0] q;
  assign o = 8'(a);
endmodule
