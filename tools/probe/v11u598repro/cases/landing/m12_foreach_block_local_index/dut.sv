package p;
class c;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    foreach (qq[i]) begin
      int t;
      t = i;
      r = r + qq[t].size();
    end
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
