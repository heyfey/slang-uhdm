module top(input logic a, output logic y);
  (* k = "v" *) wire w;
  assign w = a;
  assign y = w;
endmodule
