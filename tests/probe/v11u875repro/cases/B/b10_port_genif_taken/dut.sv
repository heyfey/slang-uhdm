module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input [3:0] w, output [3:0] o);
  parameter [3:0] P = 8;
  if (1) begin : g
    sub u(.a(P), .o(o[0]));
  end
  else begin : h
    assign o[0] = v[0];
  end
endmodule
