`define PA localparam int X = 1;
`define PB localparam int I = 2;
module top(output logic [7:0] o);
  localparam int J0 = 0;
  localparam int I = 2; localparam int X = 1;
  localparam int J = 3;
  assign o = 8'(J0 + X + I + J);
endmodule
