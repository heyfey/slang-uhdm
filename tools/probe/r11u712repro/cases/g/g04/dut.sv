package q;
  localparam int P = 5;
endpackage
package t;
  function int f();
    f = q::P;
  endfunction
endpackage
module dut (output int a [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign a[i] = t::f();
  end
endmodule
