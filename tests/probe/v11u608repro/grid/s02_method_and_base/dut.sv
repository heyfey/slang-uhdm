class b;
  virtual function int f(); return 1; endfunction
endclass
class d extends b;
  virtual function int f(); return super.f() + 1; endfunction
endclass
module top;
  d x; int r;
  initial begin x = new; r = x.f(); end
endmodule
