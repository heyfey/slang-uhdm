module m #(parameter bit [2:0] P = 3'b101)
  (output logic [1:0] r);
  if (P[0]) begin : g
    localparam L = P[0] + P[1] + P[2];
    assign r = L;
  end
  else begin : h
    assign r = '0;
  end
endmodule
module top(output logic [1:0] a, b);
  m u (.r(a));
  m #(.P(3'b111)) v (.r(b));
endmodule
