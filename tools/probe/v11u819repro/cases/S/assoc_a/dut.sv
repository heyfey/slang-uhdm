module dut #(parameter int PN = 2) (output logic o);
  int aa [logic [(4'd1 << 3):0]];
  assign o = 1'b0;
endmodule
