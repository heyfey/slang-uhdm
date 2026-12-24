module dut #(parameter int PN = 2) (output logic o);
  logic [7:0] u [(PN << 1)];
  assign o = u[0][0];
endmodule
