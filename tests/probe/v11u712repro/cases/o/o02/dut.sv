module m #(parameter int R = 5) (output int a);
  function int f(); f = R; endfunction
  assign a = f();
endmodule
module dut (output int a);
  m #(.R(5)) u1 (.a(a));
endmodule
