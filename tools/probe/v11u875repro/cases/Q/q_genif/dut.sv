module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  if (1) begin : gb
    buf g(o[0], P);
  end
endmodule
