module m(input [3:0] a, output [3:0] y);
  (* keep *) wire [3:0] a;
  assign y = a;
endmodule
