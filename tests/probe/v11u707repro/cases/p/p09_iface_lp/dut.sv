interface ifc #(parameter bit A = 1'b0) ();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam s_t P = '{ E: 1'b1, M: {A || 1'b0, !A, 1'b0, 1'b1, 1'b1} };
endinterface
module top();
ifc #(.A(1'b1)) i0 ();
endmodule
