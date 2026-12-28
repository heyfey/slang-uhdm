module sub #(parameter p = 16'h1234) (output logic [31:0] n);
  if (1) begin : G
    assign n = $bits(p);
  end
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
