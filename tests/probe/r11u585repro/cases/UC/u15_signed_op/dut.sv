module dut (output logic [15:0] o);
  assign o = $unsigned({4'sh5, 4'h3});
endmodule
