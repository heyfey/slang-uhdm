module top #(parameter type T = logic [7:0]) ();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam s_t P = '{ E: 1'b1, M: {$bits(T) > 4, 1'b1, 1'b0, 1'b1, 1'b1} };
endmodule
