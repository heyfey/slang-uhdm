package p;
class c #(type T = int);
  T qq[$][$];
  int r;
  virtual function int f(int j, int k);
    if (qq[j].size() == 0) r = 1;
    return 0;
  endfunction
endclass
endpackage
module top;
  p::c #(byte) o;
endmodule
