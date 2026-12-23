module child #(parameter real R = 1.5) (output logic [31:0] o);
  assign o = 0;
endmodule
module dut(output logic [31:0] o);
  child u(.o(o));
  defparam u.R = 1.0e10;
endmodule
