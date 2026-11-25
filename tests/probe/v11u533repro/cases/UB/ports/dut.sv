module child(input wire [39:0] i, output wire [39:0] o);
  assign o = i;
endmodule
module top(output wire [39:0] o1, o2, o3, input wire [39:0] x);
  child c1(.i('b1z), .o(o1));
  child c2(.i('b10z), .o(o2));
  wire c;
  assign c = (x == 'b1z);
  wire d = (x != 'b10x);
  assign o3 = x & 'b1z;
endmodule
