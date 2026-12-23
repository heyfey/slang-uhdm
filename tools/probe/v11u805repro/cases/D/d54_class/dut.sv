module dut(output longint a);
  class C #(parameter real G = 3.25);
    localparam int K = int'(G * 4.0);
  endclass
  assign a = C#(3.4)::K;
endmodule
