module m #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input T [N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [11:0] p, output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    m #(.N(2)) u (.p(p[4*g+:4]), .o(o[g]));
  end
endmodule
