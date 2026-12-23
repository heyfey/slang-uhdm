module m #(parameter A = 8'd3) (output [63:0] o);
  localparam P = A << 4;
  assign o = P;
endmodule
module top(output [63:0] o[3]);
  for (genvar i = 0; i < 3; i++) begin : g
    m #(.A(4'(i))) u(.o(o[i]));
  end
endmodule
