module sub #(parameter W = 1) (output [W-1:0] S);
  assign S = '1;
endmodule
module m (input g, output y);
  assign y = g & sel;
  sub #(.W(1)) u (.S(sel));
endmodule
