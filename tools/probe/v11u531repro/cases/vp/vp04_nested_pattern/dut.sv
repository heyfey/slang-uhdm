module ip #(parameter logic [7:0] A = 8'h11, parameter logic [7:0] B = 8'h22) (output logic [23:0] o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } in_t;
  typedef struct packed { in_t a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: '{x: A, y: B}, b: B};
  assign o = S;
endmodule
module top (output logic [23:0] o);
  ip #(.A(8'h81)) u (.o);
endmodule
