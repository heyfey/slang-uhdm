class c;
  static bit gate;
  int arr[2];
  function void sink(int v); endfunction
  task f(int a);
    if (gate) foreach (arr[i]) sink(arr[i]);
  endtask
endclass
module top; endmodule
