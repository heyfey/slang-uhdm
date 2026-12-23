module dut (output int a [3]);
  localparam int R = 5;
  function int f(); f = R; endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign a[i] = f();
  end
endmodule
