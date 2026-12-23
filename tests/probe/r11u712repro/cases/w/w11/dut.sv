package q;
  localparam logic [7:0] P = 8'hA5;
endpackage
package t;
  function logic [7:0] f();
    f = q::P;
  endfunction
endpackage
module dut (output int a);
  assign a = 1;
endmodule
