// Module scope, a select target.
module dut(input logic [15:0] x, input logic [1:0] k, output logic [3:0] y [2]);
  assign y[0] = 4'(x[k*4 +: 4]);
  assign y[1] = '0;
endmodule
