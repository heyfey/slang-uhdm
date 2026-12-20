module child #(parameter int A = 1) (output logic [1:0] o);
  localparam bit W = A != 0;
  localparam bit U = (A != 1) && (A != 2);
  assign o[1] = W;
  assign o[0] = U;
endmodule
module top (output logic [1:0] o);
  child  u_c (.o(o));
endmodule
