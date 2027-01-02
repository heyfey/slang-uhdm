// landing 888 z01: variables of the built-in data types declared with an initializer in a module body
module dut (input clk, output [7:0] o);
  time      t0 = 5;
  realtime  rt0 = 1.5;
  real      r0 = 2.25;
  shortreal sr0 = 0.5;
  integer   i0 = 8;
  int       n0 = 9;
  shortint  s0 = 3;
  longint   l0 = 4;
  byte      b0 = 8'd7;
  bit       k0 = 1'b1;
  logic [7:0] v0 = 8'h5a;
  reg   [7:0] g0 = 8'ha5;
  string    str0 = "abc";
  time      t1;
  real      r1;
  assign o = v0 ^ g0;
endmodule
