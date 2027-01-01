module top(input logic a, output logic o1);
  if (1) begin : gb
    sub u(.a(a));
  end
  assign o1 = gb.u.s;
endmodule
