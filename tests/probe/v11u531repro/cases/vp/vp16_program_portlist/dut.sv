program pg #(parameter logic [7:0] A = 8'h11) (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: 8'h1};
  assign o = S;
endprogram
module top (output logic [15:0] o);
  pg #(.A(8'h81)) u (.o);
endmodule
