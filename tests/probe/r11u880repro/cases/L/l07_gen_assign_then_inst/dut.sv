module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : gb
    assign y[i] = g & sel;
  end
  sub u (.S(sel));
endmodule
