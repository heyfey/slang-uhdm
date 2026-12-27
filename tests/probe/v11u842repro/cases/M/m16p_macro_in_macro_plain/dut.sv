`define IN localparam int I = 2;
`define OUT localparam int X = 1; `IN localparam int Z = 4;
module top(output logic [7:0] o);
  localparam int J0 = 0;
  localparam int X = 1; localparam int I = 2; localparam int Z = 4;
  localparam int J = 3;
  assign o = 8'(J0 + X + I + Z + J);
endmodule
