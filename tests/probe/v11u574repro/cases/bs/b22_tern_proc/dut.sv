module dut #(parameter bit C = 1)(input logic [15:0] v, output logic [7:0] y);
  localparam int W [3] = '{4, 8, 2};
  always_comb y = v[(C ? W[1] : W[0])-1:0];
endmodule
