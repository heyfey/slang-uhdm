class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    forever if (gate) begin sink(a); break; end
  endtask
endclass
module top; endmodule
