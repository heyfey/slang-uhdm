parameter int U = 1'b1;
module dut(output logic [7:0] o);
  parameter P = 1'b1;
  assign o = U + P;
endmodule
