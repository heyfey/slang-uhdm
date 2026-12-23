interface ifc #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input T [N-1:0] p);
endinterface
module dut (input logic [3:0] p);
  ifc #(.N(2)) i (.p(p));
endmodule
