module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter string S = "ab") (output logic o);
  leaf #(.U(S == "ab")) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.S("cd")) m1 (.o(b));
endmodule
