package p;
class outer;
  class c;
    int qq[$][$];
    int r;
    virtual function int f(int j, int k);
      if (qq[j].size() == 0) r = 1;
      return 0;
    endfunction
  endclass
endclass
endpackage
module top; endmodule
