module child #(parameter bit P = '0) (output logic o);
  if (P) begin : g_a
    assign o = 1'b1;
  end else begin : g_a
    assign o = 1'b0;
  end
endmodule
module mid #(parameter bit Q = '0) (output logic o);
  child #(.P(Q)) u_c (.o(o));
endmodule
module top (output logic o);
  mid u_m (.o(o));
endmodule
