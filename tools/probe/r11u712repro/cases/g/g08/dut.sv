package q;
  localparam int P = 32'd5;
endpackage
package t;
  function int f();
    f = q::P;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
