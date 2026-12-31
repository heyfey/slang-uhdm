module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output [2:0] o);
  parameter [3:0] P = 8;
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.a(i), .o(o[i]));
  end
  assign x = v[P];
endmodule
