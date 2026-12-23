module kid #(parameter int W = 1) (output logic [4:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { logic [1:0] x; e_t m; logic y; } s_t;
  localparam s_t P = '{x: 2'd1, m: B, y: 1'b0};
  assign o = P;
endmodule
module top(output logic [4:0] o, output logic [4:0] p);
  kid #(.W(2)) u(.o(o));
  kid #(.W(3)) w(.o(p));
endmodule
