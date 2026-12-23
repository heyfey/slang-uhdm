module dut #(parameter logic [62:0] P = 63'o777777777777777777777)(output logic [62:0] o);
  assign o = P + P;
endmodule
