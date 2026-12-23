module child #(parameter bit A = 1'b0, parameter int K = 2) ();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam s_t P = '{ E: 1'b1, M: {A && 1'b1, K > 3, 1'b0, 1'b1, 1'b1} };
endmodule
module top #(parameter bit C = 1'b1) ();
if (C) begin : gi
  child #(.A(C), .K(4)) u ();
end
endmodule
