typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  if (1) begin : g
    sh_t q;
    assign q = r;
  end
  sh_t a;
  assign a = g.q;
  assign o = a;
endmodule
