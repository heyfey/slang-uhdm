module m #(parameter type T = logic [4:0]) (output logic [1:0] q);
  localparam T C = 3;
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
