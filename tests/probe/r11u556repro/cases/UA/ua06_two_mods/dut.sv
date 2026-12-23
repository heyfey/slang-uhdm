// two modules use it; one declares its own
int cnt = 4;
module sub;
  initial $display(cnt);
endmodule
module own;
  int cnt = 7;
  initial $display(cnt);
endmodule
module top;
  sub u1();
  sub u2();
  own o();
  initial $display(cnt);
endmodule
