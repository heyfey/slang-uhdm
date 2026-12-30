module bar(input logic x); endmodule
module top(input logic a, input logic [3:0] v, output logic b);
  if (1) begin : g
    localparam GL = 2;
    bar u1(.x(v[GL]));
  end
endmodule
