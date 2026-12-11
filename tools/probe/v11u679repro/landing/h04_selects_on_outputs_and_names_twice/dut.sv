module top #(parameter K = 1)(input wire a, input wire b, input wire [3:0] d,
           output wire [3:0] o, output wire z);
  wire [1:0] m [1:0];
  assign m[0] = d[1:0];
  assign m[1] = d[3:2];
  buf b0(o[0], a & a);
  buf b1(o[K], d[K] | d[K]);
  not b2(o[2], m[a][b]);
  and b3(o[3], m[1][0] & m[0][1], d[a ? 2 : 3]);
  cmos c1(z, a & b, b, ~b);
endmodule
