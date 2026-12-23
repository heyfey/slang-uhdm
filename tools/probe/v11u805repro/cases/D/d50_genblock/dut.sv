module sub #(parameter real G = 3.25) (output longint o);
  if (1) begin : gb
    localparam int K = int'(G * 4.0);
    assign o = K;
  end
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
