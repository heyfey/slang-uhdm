interface class I;
  pure virtual function int f();
endclass
class C implements I;
  virtual function int f(); return 3; endfunction
endclass
module top;
  I h;
  C c;
  int r;
  initial begin
    c = new;
    h = c;
    r = h.f();
  end
endmodule
