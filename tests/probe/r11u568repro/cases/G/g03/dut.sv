module dut #(parameter bit EnMask = 1'b0) (input logic [3:0] m [2], output logic [3:0] o [2]);
  assign o[0] = EnMask ? m[0] : 4'hF;
endmodule
