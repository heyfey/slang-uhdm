module dut #(
    parameter type idx_t = logic [3:0],
    parameter type T = struct packed { struct packed { idx_t a; logic b; } in; logic c; }
) (input T i, output idx_t o);
  assign o = i.in.a;
endmodule
