class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    if (gate) sink(0); else if (gate) sink(0); else sink(a);
  endtask
endclass
module top; endmodule
