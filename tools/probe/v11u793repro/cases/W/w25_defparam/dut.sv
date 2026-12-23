module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  child u (.o(o));
  defparam u.P = $unsigned(-3);
endmodule
