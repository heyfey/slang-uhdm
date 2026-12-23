module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = A && B;
  assign o = B;
endmodule
module top (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.A(i)) u_c (.o(o[i]));
  end
endmodule
