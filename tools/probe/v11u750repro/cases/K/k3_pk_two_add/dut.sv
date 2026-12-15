package p;
  function automatic logic [31:0] f2(logic [31:0] y, logic [11:0] x); return x + y; endfunction
endpackage
module dut (input logic [31:0] n, output logic [31:0] o);
  localparam logic [11:0] K = 12'h0F0;
  localparam logic [11:0] J = 12'h003;
  assign o = p::f2(n, K + 1);
endmodule
