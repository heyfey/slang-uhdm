module cell2 #(parameter P = 0) (output o, input i);
  assign o = i;
endmodule
module top(input a, output y);
  pullup p1(w1);
  tran t1(w1, w2);
  cell2 #(1) c1(w3, a);
  cell2 c2(y, w3);
  initial $display(c1.o, w2);
endmodule
