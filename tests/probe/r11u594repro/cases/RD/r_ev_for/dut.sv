class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    event le;
    for (int i = 0; gate; i++) @(le);
  endtask
endclass
module top; endmodule
