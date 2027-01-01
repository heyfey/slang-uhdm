module m (input g, input h, output y);
  assign y = g & sel;
  and a1 (sel, g, h);
endmodule
