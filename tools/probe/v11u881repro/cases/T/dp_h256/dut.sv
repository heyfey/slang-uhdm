module top;
  localparam L = 5;
  defparam u_u.P = 256'h8000000000000000000000000000000000000000000000000000000000000001;
  defparam u_w8.P = 256'h8000000000000000000000000000000000000000000000000000000000000001;
  defparam u_w64.P = 256'h8000000000000000000000000000000000000000000000000000000000000001;
  defparam u_w72.P = 256'h8000000000000000000000000000000000000000000000000000000000000001;
  defparam u_w256.P = 256'h8000000000000000000000000000000000000000000000000000000000000001;
  defparam u_integer.P = 256'h8000000000000000000000000000000000000000000000000000000000000001;
  defparam u_int.P = 256'h8000000000000000000000000000000000000000000000000000000000000001;
  sub_u u_u();
  sub_w8 u_w8();
  sub_w64 u_w64();
  sub_w72 u_w72();
  sub_w256 u_w256();
  sub_integer u_integer();
  sub_int u_int();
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
