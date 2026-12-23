package p;
  localparam int W = 8;
  function automatic logic [W-1:0] f(input logic [W-1:0] x);
    f = 0;
    f = f ^ x;
  endfunction
endpackage
module dut(input logic [7:0] a, output logic [7:0] o);
  assign o = p::f(a);
endmodule
