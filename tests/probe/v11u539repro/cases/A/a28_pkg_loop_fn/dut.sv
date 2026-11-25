// package function with a loop, two instances of the module
package p;
  function automatic logic [7:0] f(input logic [7:0] d);
    logic [7:0] r;
    r = 8'd0;
    for (int i = 0; i < 5; i++) r = r + 8'd3;
    return r;
  endfunction
endpackage
module m (output [7:0] y);
  assign y = p::f(8'd1);
endmodule
module dut (output [7:0] y0, output [7:0] y1);
  m u0 (.y(y0));
  m u1 (.y(y1));
endmodule
