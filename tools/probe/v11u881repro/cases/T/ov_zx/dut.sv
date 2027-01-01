module top;
  localparam L = 5;
  sub_u #(.P('x)) u_u();
  sub_w8 #(.P('x)) u_w8();
  sub_w64 #(.P('x)) u_w64();
  sub_w72 #(.P('x)) u_w72();
  sub_w256 #(.P('x)) u_w256();
  sub_integer #(.P('x)) u_integer();
  sub_int #(.P('x)) u_int();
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
