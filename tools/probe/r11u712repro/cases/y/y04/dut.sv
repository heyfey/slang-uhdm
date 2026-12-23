package q;
  localparam int P = 5;
endpackage
package t;
  function int f();
    return q::P;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
