module m #(parameter int R = 5) (output int a);
  function int f(); f = R; endfunction
  if (R > 2) begin : gi
    assign a = f();
  end
endmodule
module dut (output int a);
  m u1 (.a(a));
endmodule
