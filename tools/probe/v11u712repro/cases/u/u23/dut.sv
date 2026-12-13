package q;
  localparam int P = 5;
endpackage
package t;
  function int f(); f = q::P; endfunction
endpackage
module dut (output int a, output int b [2]);
  assign a = t::f();
  for (genvar i = 0; i < 2; i++) begin : g
    assign b[i] = t::f();
  end
endmodule
