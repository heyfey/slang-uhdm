package p;
  typedef enum logic [1:0] { A = 2'd0, B = 2'd1 } e_t;
endpackage
module top #(parameter p::e_t P = p::B) (input logic [1:0] x, output logic o);
  assign o = (P != p::A) ? (x == 2'd1) : 1'b0;
endmodule
