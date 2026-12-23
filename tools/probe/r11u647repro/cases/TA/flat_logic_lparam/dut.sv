package p;
  typedef logic [1:0] v_t;
  typedef logic [1:0][1:0] u_t;
endpackage

module top (input logic [3:0] i, output logic o);
  localparam p::u_t P = 4'b1010;
  assign o = P[0];
endmodule
