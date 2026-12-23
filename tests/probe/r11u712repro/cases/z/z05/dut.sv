module dut (output int a);
  parameter int R = 5;
  function int f();
    f = R;
  endfunction
  assign a = f();
endmodule
