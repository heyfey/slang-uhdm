module top(input logic a, output logic y);
  (* k = "v" *) logic v;
  assign v = a;
  assign y = v;
endmodule
