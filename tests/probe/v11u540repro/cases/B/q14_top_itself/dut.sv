module dut #(parameter type T = logic [4:0]) (input T d, output logic [7:0] w);
  assign w = $bits(T);
endmodule
