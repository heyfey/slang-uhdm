module dut (output logic [127:0] w);
  assign w = {$bits(w), 1'b0};
endmodule
