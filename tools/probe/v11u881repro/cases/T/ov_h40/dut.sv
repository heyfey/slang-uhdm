module top;
  localparam L = 5;
  sub_u #(.P(40'h1_0000_0001)) u_u();
  sub_w8 #(.P(40'h1_0000_0001)) u_w8();
  sub_w64 #(.P(40'h1_0000_0001)) u_w64();
  sub_w72 #(.P(40'h1_0000_0001)) u_w72();
  sub_w256 #(.P(40'h1_0000_0001)) u_w256();
  sub_integer #(.P(40'h1_0000_0001)) u_integer();
  sub_int #(.P(40'h1_0000_0001)) u_int();
endmodule

module sub_u;
  parameter P = 0;
endmodule

module sub_w8;
  parameter [7:0] P = 0;
endmodule

module sub_w64;
  parameter [63:0] P = 0;
endmodule

module sub_w72;
  parameter [71:0] P = 0;
endmodule

module sub_w256;
  parameter [255:0] P = 0;
endmodule

module sub_integer;
  parameter integer P = 0;
endmodule

module sub_int;
  parameter int P = 0;
endmodule
