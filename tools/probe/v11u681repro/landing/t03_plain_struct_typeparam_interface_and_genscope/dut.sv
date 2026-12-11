interface ifc #(parameter type T = struct packed { logic [1:0] a; logic b; })
  (input logic [2:0] i);
  T s;
  assign s = i;
endinterface
module dut #(parameter type T = struct packed { logic [1:0] a; logic b; },
             parameter type U = T)
  (input logic [2:0] i, output logic [3:0] o);
  T s;
  U u;
  T [1:0] sa;
  assign s = i;
  assign u = s;
  assign sa = {s, s};
  if (1) begin : g
    T gs;
    assign gs = i;
    assign o[3] = gs.b;
  end
  assign o[2:0] = {s.b, u.b, sa[1].b};
endmodule
module top(input logic [2:0] i, output logic [3:0] o, output logic p);
  ifc f(.i(i));
  dut d(.i(i), .o(o));
  assign p = f.s.b;
endmodule
