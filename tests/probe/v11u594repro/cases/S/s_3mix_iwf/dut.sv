class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    if (gate) while (gate) for (int i = 0; i < 2; i++) sink(a);
  endtask
endclass
module top; endmodule
