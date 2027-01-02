module t(output logic [63:0] o);
  time x = 5;
  if (1) begin : g
    assign o = x;
  end
endmodule
