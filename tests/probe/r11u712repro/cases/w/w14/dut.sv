package q;
  localparam int P = 5;
endpackage
package t;
  function automatic int f(int b);
    for (int i = 0; i < q::P; i++) b = b + 1;
    return b;
  endfunction
endpackage
module dut (output int a);
  assign a = 1;
endmodule
