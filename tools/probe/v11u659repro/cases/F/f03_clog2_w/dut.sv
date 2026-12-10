package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  function automatic logic f(logic [7:0] x);
    return x == 8'd0;
  endfunction
  function automatic logic g2(logic [7:0] x, logic [7:0] z);
    return x == z;
  endfunction
  task automatic t(logic [7:0] x);
    $display("%d", x);
  endtask
  assign y = $clog2(U) == 5;
endmodule
