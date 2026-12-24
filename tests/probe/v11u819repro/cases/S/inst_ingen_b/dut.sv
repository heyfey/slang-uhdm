module sub #(parameter int PN = 2) (output logic o);
  if (1) begin : g
    logic [63:0] w;
    assign w = PN << 1;
  end
  assign o = 1'b0;
endmodule
module top (output logic o1, o2);
  sub s0 (o1);
  if (1) begin : h
    sub #(.PN(5)) s1 (o2);
  end
endmodule
