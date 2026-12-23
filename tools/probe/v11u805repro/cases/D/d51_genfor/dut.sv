module sub #(parameter real G = 3.25) (output longint o [3]);
  for (genvar i = 0; i < 3; i++) begin : gl
    localparam int K = int'(G * (i + 1.0));
    assign o[i] = K;
  end
endmodule
module dut(output longint a [3], b [3]);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
