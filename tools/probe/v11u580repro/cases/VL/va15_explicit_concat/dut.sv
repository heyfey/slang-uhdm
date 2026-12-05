// § defPortLowConnRepNet580 — RESIDUE (another rule): explicit concatenation port, wrong with a direct instance only too
module leaf(.a({a1, a2}), .b(b));
  input logic a1, a2;
  output logic b;
  assign b = a1 ^ a2;
endmodule
module top(input logic [1:0] x, output logic y, z);
  if (1) begin : g
    leaf u(.a(x), .b(y));
  end
  leaf u2(.a(x), .b(z));
endmodule
