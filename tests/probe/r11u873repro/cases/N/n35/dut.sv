module m(input a, input en);
  wire (weak0, weak1) v = a;
  buf (highz0, strong1) g1(v, en);
  initial $display(v);
endmodule
