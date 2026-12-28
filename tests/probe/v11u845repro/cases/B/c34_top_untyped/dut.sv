module sub(output logic [31:0] n);
  localparam LX = 1;
  assign n = LX;
endmodule
module top2 #(parameter p = 16'h1234) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
