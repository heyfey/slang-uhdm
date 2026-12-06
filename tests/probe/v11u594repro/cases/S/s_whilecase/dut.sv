class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    while (gate) case (gate) 1'b1: sink(a); default: ; endcase
  endtask
endclass
module top; endmodule
