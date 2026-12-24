module top (output logic [31:0] o);
  if ((4'd1 << 3) == 8) begin : g
    logic [31:0] v;
    assign v = 32'd1;
  end
endmodule
