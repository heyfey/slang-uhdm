// the control: ANSI ports with attributes, attributes on nets and
// variables, an instance and a process without attributes, an interface
// with an attributed signal, no macro
interface ifc;
  (* sig *) logic s;
  modport m(input s);
endinterface
module sub((* a_in *) input logic a, (* y_out = 1 *) output logic y);
  assign y = a;
endmodule
module top(input logic clk, (* d_in *) input logic [3:0] d, output logic [3:0] q, output logic z);
  (* kept *) logic w;
  (* n1 *) (* n2 = 2 *) wire x;
  ifc u_if();
  sub u0(.a(d[0]), .y(w));
  always_ff @(posedge clk) q <= d;
  assign x = w;
  assign z = x & u_if.s;
endmodule
