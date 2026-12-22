module top (output logic [31:0] o);
  if (1) begin : gq
    logic [31:0] w;
    assign w = 'h9 ^ 'h5;
    assign o = w;
  end
endmodule
