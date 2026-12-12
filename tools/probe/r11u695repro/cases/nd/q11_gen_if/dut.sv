package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  if (1) begin : g
    p::sh_t src;
    assign src = r;
    assign o = src;
  end
endmodule
