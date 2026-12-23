class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    if (gate) while (a > 0) gate = 0;
  endtask
endclass
module top; endmodule
