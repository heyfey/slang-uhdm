typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  always_comb begin
    sh_t t [2];
    t[0] = r;
    t[1] = t[0];
    o = t[1];
  end
endmodule
