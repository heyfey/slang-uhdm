package q;
  localparam int P = 5;
endpackage
package t;
  function int f();
    f = q::P + 1;
  endfunction
endpackage
module dut (output int a);
  for (genvar i = 0; i < 2; i++) begin : g
    int b;
    assign b = t::f();
  end
  assign a = t::f();
endmodule
