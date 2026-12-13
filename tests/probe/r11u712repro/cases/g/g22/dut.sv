module dut (output int a);
  localparam int R = 5;
  function int f();
    return R;
  endfunction
  assign a = f();
endmodule
