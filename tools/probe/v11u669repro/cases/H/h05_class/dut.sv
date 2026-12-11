class base #(type T = int);
  T v;
  function new(T x); v = x; endfunction
  virtual function T get(); return v; endfunction
endclass
class der extends base #(logic [7:0]);
  function new(); super.new(8'h5); endfunction
  function logic [7:0] get(); return v + 1; endfunction
endclass
module dut;
  der d;
  initial begin d = new(); $display(d.get()); end
endmodule
