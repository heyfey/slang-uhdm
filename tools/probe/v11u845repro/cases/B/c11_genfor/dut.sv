module sub #(parameter p = 16'h1234) (output logic [31:0] n);
  for (genvar i = 0; i < 2; i++) begin : G
    if (i == 0) begin : H
      assign n = $bits(p);
    end
  end
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
