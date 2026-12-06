class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    case (gate) 1'b0: ; default: sink(a); endcase
  endtask
endclass
module top; endmodule
