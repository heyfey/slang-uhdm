module m #(parameter int R = 5) (output int a);
  localparam int LP = R + 1;
  function int f(); f = LP; endfunction
  assign a = f();
endmodule
module dut (output int a);
  m #(.R(7)) u1 (.a(a));
endmodule
