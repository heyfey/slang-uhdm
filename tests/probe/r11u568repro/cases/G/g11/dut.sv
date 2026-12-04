module dut #(parameter bit EnMask = 1'b0) (input logic [3:0] m [2], output logic [4:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = {m[i][0], (EnMask) ? m[i] : {4{1'b1}}};
  end
endmodule
