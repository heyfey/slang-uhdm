module m #(parameter logic [7:0] R = 8'd5) (output int a);
  function int f(); f = R; endfunction
  assign a = f();
endmodule
module dut (output int a);
  m u1 (.a(a));
endmodule
