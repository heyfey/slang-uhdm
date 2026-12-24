module top #(parameter int N = 2, parameter W = 2, parameter int signed S = -2)
  (output logic [63:0] o);
  typedef enum logic [2:0] {E0, E1, E2} e_t;
  if (1) begin : g
    logic [63:0] v;
    assign v = 1'b1 ? (4'd1 << 3) : 64'd0;
  end
endmodule
