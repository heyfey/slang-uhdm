package q;
  localparam int P = 5;
endpackage
program p (output int a);
  function int f(); f = q::P; endfunction
  assign a = f();
endprogram
module dut (output int a);
  p p0 (.a(a));
endmodule
