module child #(parameter int A = 1) (output logic [1:0] o);
  localparam bit W = A != 0;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam bit U = W && (A != i);
    assign o[i] = U;
  end
endmodule
module top (output logic [1:0] o);
  child u_c (.o(o));
endmodule
