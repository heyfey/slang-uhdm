// r11u495 grid SI, cell si02: the same port with a parameter OVERRIDE `.R(2)`
// (the Surelog #4255 IfaceArrayPortParamSize shape) and a generate loop
// binding every element.
interface si02_if ();
  logic v;
  modport mp (output v);
endinterface
module si02_leaf #(parameter int R = 1) (si02_if.mp arr [R]);
  for (genvar i = 0; i < R; i++) begin : g
    assign arr[i].v = 1'b1;
  end
endmodule
module si02_port_ovr;
  si02_if bus [2] ();
  si02_leaf #(.R(2)) u (.arr(bus));
endmodule
// Grid README and residue cells: tools/probe/r11u495repro/ (README.md, cases/).
