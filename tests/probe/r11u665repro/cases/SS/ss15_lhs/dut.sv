module dut (input logic [23:0] a, output logic [23:0] o);
  localparam int W = 6;
  always_comb {<<W{o}} = a;
endmodule
