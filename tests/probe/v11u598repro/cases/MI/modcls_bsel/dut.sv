module top;
class c;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    if (qq[j][0] == 0) r = 1;
    return 0;
  endfunction
endclass
endmodule
