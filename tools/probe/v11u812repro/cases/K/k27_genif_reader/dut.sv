module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    if (p) begin : t
      assign o[i] = 1;
    end
    else begin : f
      assign o[i] = 2;
    end
  end
endmodule
