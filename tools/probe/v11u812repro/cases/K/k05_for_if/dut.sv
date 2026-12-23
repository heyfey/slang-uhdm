module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    if (i != 1) begin : h
      localparam p = 1'b1 + 1'b1;
      assign o[i] = p;
    end
    else begin : e
      assign o[i] = 7;
    end
  end
endmodule
