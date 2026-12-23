typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top #(parameter int P = 1) (input logic [63:0] r, output logic [63:0] o);
  if (P == 1) begin : g
    sh_t q [2];
    assign q[0] = r;
    assign o = q[0];
  end
endmodule
