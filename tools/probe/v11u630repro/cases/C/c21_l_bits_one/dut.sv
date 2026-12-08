module dut (output logic [127:0] w);
  assign w = {$bits(w)};
endmodule
