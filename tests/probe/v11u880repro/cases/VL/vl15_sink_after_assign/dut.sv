module sink (input I);
endmodule
module m (input g, output y);
  assign y = g & sel;
  sink k (.I(sel));
endmodule
