module top #(parameter bit Lockstep = 1'b1) (input logic [3:0] x, output logic [3:0] o);
  logic [1:0] a_local;
  logic [1:0] b_local;
  assign {
    a_local,
    b_local
  } = x;
  assign o = {b_local, a_local};
endmodule
