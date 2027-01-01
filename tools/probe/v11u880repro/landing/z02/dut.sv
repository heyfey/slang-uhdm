// landing 880 z02: a port declared in the header list and again in the body; a net declared after its port
module dut (a, b, y, z, q);
  input a;
  input [3:0] b;
  output y;
  output [3:0] z;
  output q;
  wire a;
  wire [3:0] b;
  reg y;
  wire [3:0] z;
  reg q;
  always @* y = a;
  assign z = b;
  always @* q = ~a;
endmodule
module sub (input wire i, output reg o);
  always @* o = i;
endmodule
