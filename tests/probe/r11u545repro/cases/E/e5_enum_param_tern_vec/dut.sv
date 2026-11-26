package p;
  typedef enum logic [1:0] { A = 2'd0, B = 2'd1 } e_t;
endpackage
module top #(parameter p::e_t P = p::A) (input logic [4:0] x, output logic [31:0] o);
  assign o = (P != p::A) ? ~(32'hffff_ffff << x) : '0;
endmodule
