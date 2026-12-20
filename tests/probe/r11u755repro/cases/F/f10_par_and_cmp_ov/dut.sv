module child #(parameter int A = 1) (output logic [1:0] o);
  localparam bit W = A != 0;
  localparam bit U = W && (A != 1);
  assign o[1] = W;
  assign o[0] = U;
endmodule
module top (output logic [1:0] o);
  child #(.A(2)) u_c (.o(o));
endmodule
