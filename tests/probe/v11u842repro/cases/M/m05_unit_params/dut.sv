`define LD localparam int X = 1; localparam int I = 2;
localparam int J0 = 0;
`LD
localparam int J = 3;
module top(output logic [7:0] o);
  assign o = 8'(J0 + X + I + J);
endmodule
