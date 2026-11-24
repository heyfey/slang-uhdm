typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
module ip #(parameter type T = s_t, parameter logic [7:0] A = 8'h11) (output logic [15:0] o);
  localparam T S = '{a: A, b: 8'h9};
  assign o = S;
endmodule
module top (output logic [15:0] o);
  ip #(.A(8'h81)) u (.o);
endmodule
