class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    foreach (arr[i]) sink(a);
  endtask
endclass
module top; endmodule
