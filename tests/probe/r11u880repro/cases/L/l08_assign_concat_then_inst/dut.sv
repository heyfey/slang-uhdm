module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output [1:0] y);
  assign y = {g, sel};
  sub u (.S(sel));
endmodule
