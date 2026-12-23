package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  task automatic t(input logic [3:0] p, output logic [4:0] r);
    r = sum2(p, 4'd2);
  endtask
  always_comb t(a, o);
  initial begin logic [4:0] z; t(b, z); end
endmodule
