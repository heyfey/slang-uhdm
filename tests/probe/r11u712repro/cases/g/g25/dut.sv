package q;
  localparam int P = 5;
endpackage
module dut (output int a);
  function int f();
    f = q::P;
  endfunction
  assign a = f();
endmodule
