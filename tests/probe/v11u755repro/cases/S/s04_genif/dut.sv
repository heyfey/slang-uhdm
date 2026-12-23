module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  if (A > 0) begin : g
    localparam bit X = A && B;
    assign o = B;
  end else begin : h
    assign o = 1'b0;
  end
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
