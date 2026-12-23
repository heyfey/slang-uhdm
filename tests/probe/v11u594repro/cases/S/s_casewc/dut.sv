class c;
  static bit gate;
  int arr[2];
  event e;
  int pr;
  static int sp;
  function void sink(int v); endfunction
  task f(int a);
    case (gate) 1'b1: while (a > 0) gate = 0; default: ; endcase
  endtask
endclass
module top; endmodule
