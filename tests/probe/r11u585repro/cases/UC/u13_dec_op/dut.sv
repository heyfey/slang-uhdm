module dut (output logic [15:0] o);
  assign o = $unsigned({4'd5, 4'd3});
endmodule
