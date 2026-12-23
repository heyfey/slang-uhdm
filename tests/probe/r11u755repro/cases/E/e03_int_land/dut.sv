module child #(parameter int A = 1) (output logic [2:0] o);
  localparam bit W = A != 0;
  localparam bit U = W && (A != 1);
  assign o = {W, U, 1'b0};
endmodule
module top (output logic [2:0] o);
  child u_c (.o(o));
endmodule
