module m #(parameter int R = 5) (output int a);
  function int f(); f = R; endfunction
  assign a = f();
endmodule
module dut (output int a);
  m u1 (.a(a));
  defparam u1.R = 7;
endmodule
