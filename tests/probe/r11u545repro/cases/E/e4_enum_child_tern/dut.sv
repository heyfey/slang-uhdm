package p;
  typedef enum logic [1:0] { A = 2'd0, B = 2'd1 } e_t;
endpackage
module alu #(parameter p::e_t P = p::A) (input logic [1:0] x, output logic o);
  assign o = (P != p::A) ? (x == 2'd1) : 1'b0;
endmodule
module top (input logic [1:0] x, output logic o);
  alu u (.x(x), .o(o));
endmodule
