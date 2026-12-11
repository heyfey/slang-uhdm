module sub (input logic a, output logic y);
  assign y = a;
endmodule
module top #(parameter int K = 2) (input logic [1:0] s, output logic y);
  if (K > 1) begin : g
    sub u (.a(s == K[1:0]), .y(y));
  end
endmodule
