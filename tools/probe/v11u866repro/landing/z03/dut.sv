module top(input logic c, output logic y);
  parameter P = 7;
  ghost #(.A(5), .B(P), .C({4'h3, 4'hc}),
          .D(68'b10101010101010101010101010101010101010101010101010101010101010101010))
    u(.c(c), .y(y));
endmodule
