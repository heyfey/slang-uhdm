class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    for (int i = 0; gate; i++) case (a) 1: gate = 0; endcase
  endtask
endclass
module top; endmodule
