// § unitPortDimBind580 — two $unit-sized ports, size and range form, with a two-dimension port
localparam int W = 3;
localparam int K = 2;
module top(input logic x [W][K], input logic z [W-1:0], output logic p);
  assign p = x[0][0] ^ z[0];
endmodule
