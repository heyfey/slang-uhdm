// instance array of three
module child(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [2:0] a, output logic [2:0] y);
  child u [2:0] (.a(a), .y(y));
endmodule
