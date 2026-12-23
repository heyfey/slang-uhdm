// r11u500 TB: interface body localparam over the interface's type parameter.
interface ifc #(parameter type T = logic [2:0]) ();
  localparam int W = $bits(T);
  logic [W-1:0] d;
endinterface
module dut(output logic o);
  ifc #(.T(logic [5:0])) i0 ();
  ifc i1 ();
  assign o = ^i0.d ^ ^i1.d;
endmodule
