module top(input logic a, input logic [3:0] v, output logic b);
  if (1) begin : g
    localparam GL = 2;
    foo u1(.x({GL{a}}));
  end
endmodule
