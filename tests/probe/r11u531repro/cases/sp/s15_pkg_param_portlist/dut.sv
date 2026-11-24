package q;
  parameter logic [7:0] QA = 8'h07;
endpackage
module ip import q::*; #(parameter int W = 16) (output logic [W-1:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: QA, b: 8'h06};
  assign o = S;
endmodule
module top (output logic [15:0] o);
  ip u_ip (.o);
endmodule
