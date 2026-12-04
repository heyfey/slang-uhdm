module dut #(parameter logic [1:0] EnMask = 2'b01) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = EnMask[0] ? m[i] : 4'hF;
  end
endmodule
