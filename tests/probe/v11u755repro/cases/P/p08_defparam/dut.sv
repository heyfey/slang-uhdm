module child #(parameter int A = 1, parameter bit B = 1, parameter bit X = A && B) (output logic o);
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
  defparam u_c.X = 0;
endmodule
