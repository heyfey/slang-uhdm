module top (output logic [31:0] o);
  if (1) begin : gq
    logic [31:0] w;
    assign w = (32'd9 ^ 32'd5) & 32'd7;
    assign o = w;
  end
endmodule
