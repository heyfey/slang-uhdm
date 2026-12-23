module top (output logic [15:0] o);
  if (1) begin : gq
    logic [15:0] w;
    assign w = {8'h0f ^ 8'h33, 8'h01};
    assign o = w;
  end
endmodule
