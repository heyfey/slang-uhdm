module dm #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (output T [N-1:0] p);
  assign p = '1;
endmodule
module dut (output logic [3:0] d);
  dm #(.N(2)) u (.p(d));
endmodule
