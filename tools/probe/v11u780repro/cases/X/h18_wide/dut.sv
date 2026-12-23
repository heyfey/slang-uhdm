module top (output logic [79:0] o);
  if (1) begin : gq
    logic [79:0] w;
    assign w = 80'hffff_0000_0000_0000_0001 ^ 80'h0f0f_0000_0000_0000_0003;
    assign o = w;
  end
endmodule
