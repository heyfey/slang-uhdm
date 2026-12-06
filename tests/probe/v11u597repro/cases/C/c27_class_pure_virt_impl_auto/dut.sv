virtual class B;
  pure virtual function int f(int x);
endclass
class C extends B;
  virtual function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
endclass
module dut(input int a, output int y);
  C c;
  initial begin c = new; end
  assign y = a;
endmodule
