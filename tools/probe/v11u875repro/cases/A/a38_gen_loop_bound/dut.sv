module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  for (genvar i = 0; i < P; i++) begin : g
  end
  assign o = v[3:0];
endmodule
