package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter logic [7:0] PA = 8'h7;
endpackage
module ip import p::*; #(parameter logic [7:0] A = 8'h11) (output logic [15:0] o);
  localparam s_t S = '{a: A, b: PA};
  assign o = S;
endmodule
module top (output logic [15:0] o);
  ip #(.A(8'h81)) u (.o);
endmodule
