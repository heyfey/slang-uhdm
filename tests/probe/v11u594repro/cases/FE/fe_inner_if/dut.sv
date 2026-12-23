class c;
  static bit gate;
  int arr[2];
  function void sink(int v); endfunction
  task f(int a);
    foreach (arr[i]) if (gate) sink(i);
  endtask
endclass
module top; endmodule
