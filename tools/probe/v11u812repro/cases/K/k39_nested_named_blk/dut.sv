module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    begin : inner
      localparam p = 1'b1 + 1'b1;
      assign o[i] = p;
    end
  end
endmodule
