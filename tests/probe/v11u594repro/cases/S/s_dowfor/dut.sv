class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    do for (int i = 0; i < 2; i++) sink(a); while (gate);
  endtask
endclass
module top; endmodule
