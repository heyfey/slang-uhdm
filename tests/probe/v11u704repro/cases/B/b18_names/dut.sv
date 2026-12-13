module top #(parameter logic [3:0][15:0] TBL = '{default: 16'h12}) (output logic [63:0] q);
  for (genvar i = 0; i < 4; i++) begin : lane
    localparam int unsigned CNT = TBL[i];
    assign q[i*16 +: 16] = 16'(CNT);
  end
endmodule
