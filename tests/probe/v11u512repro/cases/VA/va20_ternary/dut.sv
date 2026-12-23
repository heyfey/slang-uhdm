module top();
  int a, b, c;
  initial c = b ? (a += 2) : (a -= 2);
endmodule
