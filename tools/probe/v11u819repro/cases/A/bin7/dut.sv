module top (output logic o);
  if (1) begin : g
    logic [63:0] v;
    assign v = 2'b111 << 3;
  end
  assign o = 1'b0;
endmodule
