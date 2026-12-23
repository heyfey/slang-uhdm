class Base;
  virtual function int vf(int a); return a + 1; endfunction
endclass
class Der extends Base;
  virtual function int vf(int a); return Base::vf(a) + 10; endfunction
endclass
module top(output int r);
  initial begin
    Der d = new;
    r = d.vf(1);
  end
endmodule
