class c;
  static bit gate;
  function void sink(int v); endfunction
  task f(int a, bit [7:0] v);
    for (int i = 0; i < 2; i++) sink(v[a +: 2]);
  endtask
endclass
module top; endmodule
