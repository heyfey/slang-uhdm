primitive buf2 (output o, input a, input b);
  table
    0 0 : 0;
    0 1 : 1;
    1 0 : 1;
    1 1 : 1;
  endtable
endprimitive
module sink (input logic [1:0] i, output logic [1:0] o);
  assign o = i;
endmodule
module src (output logic [1:0] o, output logic t);
  assign o = 2'b10;
  assign t = 1'b1;
endmodule
module y02(input logic a, b, output logic [1:0] x, y, v, output logic z, w);
  logic c, d;
  sink s0 ({a, 1'b0}, x);
  sink s1 ({a, b}, y);
  sink s3 ({a, {b, 1'b1}}, v);
  src  s2 ({c, d}, z);
  buf2 g0 (w, c, d);
endmodule
