module child #(parameter logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C}) (output logic [7:0] o);
  assign o = P[1];
endmodule
module dut (output logic [7:0] o);
  child u (.o(o));
  defparam u.P = 32'h01020304;
endmodule
