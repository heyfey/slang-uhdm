module top;
  if (1) begin : g
    if (1) begin : h
      assign x = 1'b0;
    end
    and a1(y, p, q);
    assign z = y;
  end
endmodule
