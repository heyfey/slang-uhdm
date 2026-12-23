module child #(parameter int A = 1) (output logic [1:0] o);
  localparam logic W = A != 0;
  localparam logic U = W || (A != 1);
  assign o[1] = W;
  assign o[0] = U;
endmodule
module top (output logic [1:0] o);
  child u_c (.o(o));
endmodule
