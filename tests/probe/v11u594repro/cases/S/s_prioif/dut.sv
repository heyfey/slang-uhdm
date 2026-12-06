class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    priority if (gate) sink(a); else sink(a);
  endtask
endclass
module top; endmodule
