module sink (input I);
endmodule
module m (input g, output y);
  assign y = n;
  assign n = g;
  sink k (.I(n));
endmodule
