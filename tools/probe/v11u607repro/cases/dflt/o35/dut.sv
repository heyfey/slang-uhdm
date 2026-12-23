package pk;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
endpackage
package p2;
  localparam int X = pk::g(1);
endpackage
module top(output int y);
  assign y = p2::X;
endmodule
