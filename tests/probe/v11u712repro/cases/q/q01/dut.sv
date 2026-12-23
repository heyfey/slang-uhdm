package q;
  localparam int P = 5;
endpackage
package t;
  function int f(input int x);
    case (x)
      q::P: f = 1;
      default: f = 0;
    endcase
  endfunction
endpackage
module dut (input int x, output int a);
  assign a = t::f(x);
endmodule
