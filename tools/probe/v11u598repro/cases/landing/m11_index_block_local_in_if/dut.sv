package p;
class c;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    if (k > 0) begin
      int t;
      t = j;
      if (qq[t].size() == 0) r = 1;
    end
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
