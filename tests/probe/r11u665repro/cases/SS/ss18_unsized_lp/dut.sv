module dut (input logic [23:0] a, output logic [23:0] o);
  localparam W = 'h6;
  assign o = {<<W{a}};
endmodule
