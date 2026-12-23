module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  assign o = S;
endmodule
module dut(output [31:0] o0, o1, o2);
  wire [31:0] t [3];
  for (genvar i = 0; i < 3; i++) begin : g
    c u(t[i]);
  end
  defparam g[1].u.W = 6;
  assign o0 = t[0];
  assign o1 = t[1];
  assign o2 = t[2];
endmodule
