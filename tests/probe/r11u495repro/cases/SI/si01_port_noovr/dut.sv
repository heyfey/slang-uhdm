// r11u495 grid SI (interface_array), cell si01: an interface-array PORT
// `ifc.mp arr[R]` sized by the child's DEFAULT parameter (the r10rgg4 a1 head).
interface si01_if #(parameter int W = 8) ();
  logic [W-1:0] a;
  modport host (output a);
endinterface
module si01_leaf #(parameter int R = 3) (input logic clk, si01_if.host arr [R]);
endmodule
module si01_port_noovr;
  logic clk;
  si01_if bus [3] ();
  si01_leaf u (clk, bus);
endmodule
// Grid README and residue cells: tools/probe/r11u495repro/ (README.md, cases/).
