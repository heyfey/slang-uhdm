module ip #(parameter logic [7:0] A = 8'h11) (output logic [31:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t [1:0] S = '{'{a: A, b: 8'h1}, '{a: 8'h2, b: A}};
  assign o = S;
endmodule
module top (output logic [31:0] o);
  ip #(.A(8'h81)) u (.o);
endmodule
