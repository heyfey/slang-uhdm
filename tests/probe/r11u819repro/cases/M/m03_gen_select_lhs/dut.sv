module top (output logic [31:0] o);
  if (1) begin : g
    logic [31:0] v;
    assign v[7:0] = 4'd1 << 3;
  end
endmodule
