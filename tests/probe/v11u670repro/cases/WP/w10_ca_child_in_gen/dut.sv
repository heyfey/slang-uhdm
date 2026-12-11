module m(output logic [71:0] a);
  assign a = '{default: 1'b1};
endmodule
module top(output logic [71:0] a);
  if (1) begin : gi
    m u(.a(a));
  end
endmodule
