class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    repeat (gate) sink(a);
  endtask
endclass
module top; endmodule
