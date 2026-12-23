package p;
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endpackage
module dut(input logic [7:0] a, output logic [31:0] o, output logic signed [31:0] q);
  import p::*;
  assign o = f(a);
  assign q = f(a);
endmodule
