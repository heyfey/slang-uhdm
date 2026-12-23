module dut #(parameter integer A = -1) (output logic o);
  localparam integer K = (-1 === A);
  assign o = K[0];
endmodule
