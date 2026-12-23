module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    if (1) begin : h
      localparam p = 1'b1 + 1'b0;
      assign o[i] = p;
    end
  end
endmodule
