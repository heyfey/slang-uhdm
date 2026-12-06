class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    for (int i = 0; i < 2; i++) while (a > 0) gate = 0;
  endtask
endclass
module top; endmodule
