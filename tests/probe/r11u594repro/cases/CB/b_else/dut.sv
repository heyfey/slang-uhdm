class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    if (gate) gate = 0; else sink(a);
  endtask
endclass
module top; endmodule
