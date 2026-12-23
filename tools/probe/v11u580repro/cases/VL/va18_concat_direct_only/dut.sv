// § defPortLowConnRepNet580 — RESIDUE (another rule): explicit concatenation port, wrong with a direct instance only too
module leaf(.a({a1, a2}), .b(b));
  input logic a1, a2;
  output logic b;
  assign b = a1 ^ a2;
endmodule
module top(input logic [1:0] x, output logic z);
  leaf u2(.a(x), .b(z));
endmodule
