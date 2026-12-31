module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  if (0) begin : g
    sub u(.a(P), .o(o));
  end
  else begin : h
    assign o = v[0];
  end
endmodule
