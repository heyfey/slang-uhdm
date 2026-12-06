class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    do gate = 0; while (a > 0);
  endtask
endclass
module top; endmodule
