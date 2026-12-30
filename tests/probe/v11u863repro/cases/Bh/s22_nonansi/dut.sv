module mB_hn (a, o);
  parameter P = 'h5;
  input [P:0] a;
  output [7:0] o;
  wire [P:0] a;
  assign o = 8'(a);
endmodule
