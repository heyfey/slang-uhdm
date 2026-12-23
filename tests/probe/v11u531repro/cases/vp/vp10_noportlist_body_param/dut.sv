module ip (output logic [15:0] o);
  parameter logic [7:0] A = 8'h11;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: 8'h1};
  assign o = S;
endmodule
module top (output logic [15:0] o);
  ip #(.A(8'h81)) u (.o);
endmodule
