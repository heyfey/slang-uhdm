class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    if (gate) begin wait fork; sink(a); end
  endtask
endclass
module top; endmodule
