package q;
  localparam int P = 5;
endpackage
package t;
  function automatic int f();
    int x;
    x = q::P;
    return x;
  endfunction
endpackage
module dut (output int a);
  assign a = 1;
endmodule
