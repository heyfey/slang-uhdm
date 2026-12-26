// § std2023Default833 boundary: a triple-quoted string (1800-2023). slang reads it at 1800-2023; Surelog v2.3 rejects it (PP0116, PA0207).
module top(output logic o);
  string s = """ab"c""";
  assign o = 1'b1;
endmodule
