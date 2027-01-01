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
  localparam Q = 5;
  parameter P = Q;
endmodule

module sub_w8;
  localparam Q = 5;
  parameter [7:0] P = Q;
endmodule

module sub_w64;
  localparam Q = 5;
  parameter [63:0] P = Q;
endmodule

module sub_w72;
  localparam Q = 5;
  parameter [71:0] P = Q;
endmodule

module sub_w256;
  localparam Q = 5;
  parameter [255:0] P = Q;
endmodule

module sub_integer;
  localparam Q = 5;
  parameter integer P = Q;
endmodule

module sub_int;
  localparam Q = 5;
  parameter int P = Q;
endmodule
