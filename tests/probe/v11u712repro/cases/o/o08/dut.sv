module m #(parameter int R = 5) (output int a);
  function int f(); f = R + 1; endfunction
  assign a = f();
endmodule
module dut (output int a);
  m u1 (.a(a));
endmodule
