module top #(parameter int A = 3)(output logic o);
  if ((A ^ 1) == 2) begin : g
    assign o = 1'b1;
  end else begin : h
    assign o = 1'b0;
  end
endmodule
