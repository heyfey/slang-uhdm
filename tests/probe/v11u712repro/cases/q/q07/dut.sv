package q;
  localparam int P = 5;
endpackage
package t;
  function int f(input int x);
    f = 0;
    while (x < q::P) begin x = x + 1; f = f + 1; end
  endfunction
endpackage
module dut (input int x, output int a);
  assign a = t::f(x);
endmodule
