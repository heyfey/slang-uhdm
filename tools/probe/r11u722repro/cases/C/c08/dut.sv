module m #(parameter int W = 32) (output logic [W-1:0] o);
  if (1) begin : g
    assign o = {{(W-1){1'b1}}, 1'b0};
  end
endmodule
module dut (output logic [31:0] o);
  m u (.o(o));
endmodule
