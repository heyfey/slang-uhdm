module child #(parameter bit P = 1'b1) (output logic o);
  assign o = P;
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  if (1) begin : g
    child #(.P(Q)) u_c (.o(o));
  end
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
