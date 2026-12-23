package q;
  localparam int P = 5;
endpackage
module dut (output int a, output int b);
  function int f();
    f = q::P;
  endfunction
  assign a = f();
  assign b = f();
endmodule
