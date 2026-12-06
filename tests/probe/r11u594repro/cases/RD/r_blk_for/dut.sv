class c;
  static bit gate;
  int arr[2];
  event e;
  function void sink(int v); endfunction
  task f(int a);
    if (gate) begin
      int q;
      for (int i = 0; gate; i++) sink(q);
    end
  endtask
endclass
module top; endmodule
