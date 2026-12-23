module m #(parameter type A = logic, parameter type T = struct packed { A a; logic b; }) (input T [1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] p, output logic o);
  m u (.p(p), .o);
endmodule
