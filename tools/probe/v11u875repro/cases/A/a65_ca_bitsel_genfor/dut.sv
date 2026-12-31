module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = v[P];
  end
endmodule
