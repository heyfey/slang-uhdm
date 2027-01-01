module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  if (1) begin : gb
    assign y = g & sel;
  end
  sub u (.S(sel));
endmodule
