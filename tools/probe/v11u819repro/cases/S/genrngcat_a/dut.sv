module dut #(parameter int PN = 2) (output logic o);
  logic [{4'd0, (4'd1 << 3)}:0] r;
  assign o = r[0];
endmodule
