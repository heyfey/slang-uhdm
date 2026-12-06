class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    randcase 1: sink(a); 2: sink(0); endcase
  endtask
endclass
module top; endmodule
