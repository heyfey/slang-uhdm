module a #(parameter P = 1)();
  localparam L = P;
endmodule
module a #(parameter Q = 1)();
endmodule
module top;
  a i();
  defparam i.P = 3;
endmodule
