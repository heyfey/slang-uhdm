module top (output logic [31:0] o);
  if (1) begin : g
    assign o = 4'd1 << 3;
  end
endmodule
