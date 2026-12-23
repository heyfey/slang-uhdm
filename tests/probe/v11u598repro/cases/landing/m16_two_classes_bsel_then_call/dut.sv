package p;
class c1;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    if (qq[j][0] == 0) r = 1;
    return 0;
  endfunction
endclass
class c2;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    if (qq[j].size() == 0) r = 1;
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
