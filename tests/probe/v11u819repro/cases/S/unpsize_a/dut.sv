module dut #(parameter int PN = 2) (output logic o);
  logic [7:0] u [(4'd1 << 3)];
  assign o = u[0][0];
endmodule
