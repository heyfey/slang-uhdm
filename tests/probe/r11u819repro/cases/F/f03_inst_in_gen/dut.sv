module sub #(parameter int A = 3) (output logic [63:0] o);
  if (1) begin : g
    logic [63:0] v;
    assign v = 4'd1 << A;
  end
endmodule
module top (output logic [63:0] o);
  if (1) begin : gi
    sub #(.A(5)) s1 (.o());
    sub s2 (.o());
  end
endmodule
