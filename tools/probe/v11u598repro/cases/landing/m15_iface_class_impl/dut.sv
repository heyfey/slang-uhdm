package p;
interface class ic;
  pure virtual function int f(int j, int k);
endclass
class c implements ic;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    if (qq[j].size() == 0) r = 1;
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
