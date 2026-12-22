module top (output logic o);
  if (1) begin : gq
    logic w;
    assign w = (32'd9 ^ 32'd5) == 32'd12;
    assign o = w;
  end
endmodule
