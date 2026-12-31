module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [15:0] v, input w, output [3:0] o);
  parameter [3:0] P = 4'bx000;
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.a(P), .o(o[i]));
  end
endmodule
