
module ch #(parameter P = 1)(input wire x, input wire z, input wire en, output wire o);
  and #(P) g(o, x & z, en);
endmodule
module dut(input wire a, b, en, output wire y0, output wire y1);
  ch c0(.x(a), .z(b), .en(en), .o(y0));
  ch #(.P(2)) c1(.x(b), .z(a), .en(~en), .o(y1));
endmodule
