module leaf #(
    parameter type idx_t = logic [3:0],
    parameter type T = struct packed { idx_t idx; logic [1:0] a; }
) (input T i, output idx_t o);
  assign o = i.idx;
endmodule
module dut (input logic [6:0] i, output logic [4:0] o);
  leaf #(.idx_t(logic [4:0])) u (.i(i), .o(o));
endmodule
