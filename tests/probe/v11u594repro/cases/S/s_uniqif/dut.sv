class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    unique if (gate) sink(a);
  endtask
endclass
module top; endmodule
