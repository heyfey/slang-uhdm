module dut(output logic [7:0] o);
  parameter byte P = 2'b11;
  assign o = P + 2'b01;
endmodule
