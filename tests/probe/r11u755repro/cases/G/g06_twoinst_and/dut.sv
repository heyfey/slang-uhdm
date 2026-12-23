module child #(parameter int A = 1) (output logic [1:0] o);
  localparam bit W = A != 0;
  localparam bit U = W && (A != 1);
  assign o[1] = W;
  assign o[0] = U;
endmodule
module top (output logic [5:0] o);
  child u_c0 (.o(o[1:0]));
  child #(.A(2)) u_c1 (.o(o[3:2]));
  child #(.A(0)) u_c2 (.o(o[5:4]));
endmodule
