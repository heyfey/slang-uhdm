module top(output logic [7:0] f);
  if (1) begin : gi
    logic [1:0][3:0] hv = '{0: 4'h7, default: 4'h8};
    assign f = hv;
  end
endmodule
