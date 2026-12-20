module child #(parameter int A = 1, parameter bit U = (A != 0) && (A != 1)) (output logic o);
  assign o = U;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
