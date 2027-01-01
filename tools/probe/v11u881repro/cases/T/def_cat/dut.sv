module top;
  localparam L = 5;
  sub_u u_u();
  sub_w8 u_w8();
  sub_w64 u_w64();
  sub_w72 u_w72();
  sub_w256 u_w256();
  sub_integer u_integer();
  sub_int u_int();
endmodule

module sub_u;
  parameter P = {4'h1, 4'h2};
endmodule

module sub_w8;
  parameter [7:0] P = {4'h1, 4'h2};
endmodule

module sub_w64;
  parameter [63:0] P = {4'h1, 4'h2};
endmodule

module sub_w72;
  parameter [71:0] P = {4'h1, 4'h2};
endmodule

module sub_w256;
  parameter [255:0] P = {4'h1, 4'h2};
endmodule

module sub_integer;
  parameter integer P = {4'h1, 4'h2};
endmodule

module sub_int;
  parameter int P = {4'h1, 4'h2};
endmodule
