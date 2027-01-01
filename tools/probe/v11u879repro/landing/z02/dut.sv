// landing 879 z02: a parameter read as a reference or a select: bit, part, indexed part, a struct member, a real
module dut (input [7:0] a, output [7:0] y, output [3:0] z, output w, output real q);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } s_t;
  parameter [7:0] P = 8'hA5;
  parameter s_t S = '{hi: 4'h3, lo: 4'hC};
  parameter real R = 1.5;
  localparam real R2 = R;
  localparam [3:0] N = P[7:4];
  localparam B = P[0];
  assign y = a & P;
  assign z = P[3:0] | S.lo;
  assign w = P[2] ^ S.hi[1];
  assign q = R2 * 2.0;
  wire [3:0] v = P[4 +: 4];
endmodule
