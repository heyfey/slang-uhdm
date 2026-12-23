interface ifc #(parameter type T = logic [7:0], parameter T X = 8'h5);
  logic [7:0] d;
  assign d = X;
endinterface
module dut (output logic [7:0] o);
  ifc i ();
  assign o = i.d;
endmodule
