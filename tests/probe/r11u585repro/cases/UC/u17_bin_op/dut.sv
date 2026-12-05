module dut (output logic [15:0] o);
  assign o = $unsigned({4'b0101, 4'b0011});
endmodule
