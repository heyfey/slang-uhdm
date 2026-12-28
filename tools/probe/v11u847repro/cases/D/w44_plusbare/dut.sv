module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) ##[+] b;
  endproperty
  assert property (q1);
endmodule
