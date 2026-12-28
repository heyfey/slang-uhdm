module top(output logic [31:0] n);
  parameter p = 16'h1234;
  if (1) begin : g
    assign n = $bits(p);
  end
endmodule
