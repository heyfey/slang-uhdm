module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    if (i < 5) begin : h
      assign o[i] = p;
    end
  end
endmodule
