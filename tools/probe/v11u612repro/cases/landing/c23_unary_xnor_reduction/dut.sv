module dut #(parameter logic [7:0] A8 = 8'h3c) (output logic o);
  localparam bit PAR = ~^A8;
  assign o = PAR;
endmodule
