package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  always_comb begin
    p::sh_t t;
    t = r;
    o = t;
  end
endmodule
