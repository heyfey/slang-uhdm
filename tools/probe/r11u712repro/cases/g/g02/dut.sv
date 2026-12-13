package t;
  localparam int R = 5;
  function int f();
    f = R;
  endfunction
endpackage
module dut (output int a [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign a[i] = t::f();
  end
endmodule
