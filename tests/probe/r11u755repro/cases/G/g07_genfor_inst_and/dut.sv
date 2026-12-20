module child #(parameter int A = 1) (output logic [1:0] o);
  localparam bit W = A != 0;
  localparam bit U = W && (A != 1);
  assign o[1] = W;
  assign o[0] = U;
endmodule
module top (output logic [5:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.A(i)) u_c (.o(o[2*i+1:2*i]));
  end
endmodule
