package q;
  localparam int P = 5;
endpackage
module dut (output int a [1]);
  function int f(); f = q::P; endfunction
  assign a[0] = f();
endmodule
