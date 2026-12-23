parameter int U = 1'b1;
module dut(output logic [7:0] o);
  assign o = U + 1'b1;
endmodule
