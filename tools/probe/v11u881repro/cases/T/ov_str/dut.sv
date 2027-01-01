module top;
  localparam L = 5;
  sub_u #(.P("AB")) u_u();
  sub_w8 #(.P("AB")) u_w8();
  sub_w64 #(.P("AB")) u_w64();
  sub_w72 #(.P("AB")) u_w72();
  sub_w256 #(.P("AB")) u_w256();
  sub_integer #(.P("AB")) u_integer();
  sub_int #(.P("AB")) u_int();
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
