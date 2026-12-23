module dut(output logic [7:0] o);
  parameter int P = 1'b1;
  assign o = P + 1'b1;
endmodule
