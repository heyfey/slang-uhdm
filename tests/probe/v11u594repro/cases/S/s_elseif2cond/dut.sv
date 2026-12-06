class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    if (gate) sink(0); else if (a > 0) sink(0);
  endtask
endclass
module top; endmodule
