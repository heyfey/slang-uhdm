module child #(parameter int A = 1) (output logic [1:0] o);
  localparam bit W = A != 0;
  localparam bit [3:0] U = W && (A != 1);
  assign o[1] = W;
  assign o[0] = U[0];
endmodule
module top (output logic [1:0] o);
  child u_c (.o(o));
endmodule
