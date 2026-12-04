module dut #(parameter bit C = 1)(input logic [15:0] v, output logic [7:0] y);
  localparam int W [3] = '{4, 8, 2};
  assign y = v[11:(C ? W[0] : W[2])];
endmodule
