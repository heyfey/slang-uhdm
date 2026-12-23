package q;
  localparam int P = 5;
endpackage
package t;
  localparam int R = q::P;
  function int f();
    f = R;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
