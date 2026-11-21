package p1;
  parameter logic [1:0] C0 = 2'b01;
  function automatic logic [3:0] f(logic [3:0] a); return a + 4'h1; endfunction
  parameter int unsigned X = {C0, 30'h0};
endpackage
module dut (input logic [31:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
