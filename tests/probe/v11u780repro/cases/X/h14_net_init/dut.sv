module top (output logic [31:0] o);
  if (1) begin : gq
    wire [31:0] w = 32'd9 ^ 32'd5;
    assign o = w;
  end
endmodule
