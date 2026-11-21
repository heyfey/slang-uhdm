// v11u500 attack: package type parameter read in an interface instance next to the interface's own.
package pt3;
  parameter type pw_t = logic [4:0];
endpackage
interface ifx #(parameter type d_t = logic [2:0]);
  localparam int A = $bits(pt3::pw_t) * 2;
  localparam int B = $bits(d_t) + $bits(pt3::pw_t);
  logic v;
endinterface
module dut(output logic o);
  ifx i0 ();
  ifx #(.d_t(logic [9:0])) i1 ();
  assign o = i0.v | i1.v;
endmodule
