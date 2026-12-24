module top #(parameter int N = 2, parameter W = 2, parameter int signed S = -2)
  (output logic [63:0] o);
  typedef enum logic [2:0] {E0, E1, E2} e_t;
  localparam logic [5:0] L = 6'd5;
  if (1) begin : g
    logic [63:0] v;
    assign v = L << 3;
  end
endmodule
