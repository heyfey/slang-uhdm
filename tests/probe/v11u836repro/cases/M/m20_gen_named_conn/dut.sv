`define I sub u(.a(a), .y(y));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a, output logic y);
  if (1) begin : g
    `I
  end
endmodule
