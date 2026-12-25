module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a, output logic y);
  if (1) begin : g
    (* k1 *) (* k2 = 2 *) sub u(.a(a), .y(y));
  end
endmodule
