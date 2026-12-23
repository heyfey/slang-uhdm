interface ifc #(parameter type T = logic) ();
  logic [7:0] w;
  assign w = $bits(T);
endinterface
module dut(output logic [7:0] w);
  ifc #(logic [9:0]) u ();
  assign w = u.w;
endmodule
