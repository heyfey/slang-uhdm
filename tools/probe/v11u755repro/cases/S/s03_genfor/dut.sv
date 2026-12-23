module child #(parameter int A = 1, parameter bit B = 1) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam bit X = (i > 0) && B;
    assign o[i] = B;
  end
endmodule
module top (output logic [2:0] o);
  child u_c (.o(o));
endmodule
