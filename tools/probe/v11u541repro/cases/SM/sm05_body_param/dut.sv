module dut (i, o);
  parameter type idx_t = logic [3:0];
  parameter type T = struct packed { idx_t idx; logic [1:0] a; };
  input T i;
  output idx_t o;
  assign o = i.idx;
endmodule
