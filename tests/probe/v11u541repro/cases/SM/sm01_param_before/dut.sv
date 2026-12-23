module dut #(
    parameter int W = 3,
    parameter type T = struct packed { logic [W-1:0] a; logic b; }
) (input T i, output logic [W-1:0] o);
  assign o = i.a;
endmodule
