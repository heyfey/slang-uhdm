package p;
class c;
  int r;
  virtual function int f(int j, int k);
    begin int cur; case (k) 0: r = 1; default: cur++; endcase end
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
