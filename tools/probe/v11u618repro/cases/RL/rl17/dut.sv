module top(output logic [7:0] o);
  parameter int P = {int'(1.5), int'(2.5)};
  assign o = P;
endmodule
