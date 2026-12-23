module child #(parameter [3:0] A = 1) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
module dut(output logic [127:0] w);
  child u(.w(w));
  defparam u.A = 6;
endmodule
