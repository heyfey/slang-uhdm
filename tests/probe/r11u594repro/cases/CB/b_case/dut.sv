class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    case (gate) 1: sink(a); endcase
  endtask
endclass
module top; endmodule
