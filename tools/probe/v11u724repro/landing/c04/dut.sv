package pk;
  typedef struct packed { logic [2:0] id; logic [1:0] resp; } wide_t;
  typedef struct packed { logic [0:0] id; logic [1:0] resp; } narrow_t;
endpackage
module leaf #(parameter type n_t = logic, parameter type w_t = logic) (input w_t wide_i, output n_t o, output logic [2:0] k);
  if (1) begin : g
    assign o = n_t'(wide_i);
    assign k = pk::narrow_t'(wide_i);
  end
endmodule
module relay #(parameter type rn_t = logic, parameter type rw_t = logic) (input rw_t wide_i, output rn_t o, output logic [2:0] k);
  if (1) begin : gr
    leaf #(.n_t(rn_t), .w_t(rw_t)) l (.wide_i(wide_i), .o(o), .k(k));
  end
endmodule
module top (input logic [4:0] a, output pk::narrow_t o [4], output logic [2:0] k [4], output pk::narrow_t ro [2], output logic [2:0] rk [2], output logic [2:0] dk, output logic dflt);
  for (genvar i = 0; i < 2; i++) begin : g_inst
    leaf #(.n_t(pk::narrow_t), .w_t(pk::wide_t)) u (.wide_i(a), .o(o[i]), .k(k[i]));
  end
  if (1) begin : g_one
    leaf #(pk::narrow_t, pk::wide_t) u (.wide_i(a), .o(o[2]), .k(k[2]));
  end
  leaf #(.n_t(pk::narrow_t), .w_t(pk::wide_t)) flat (.wide_i(a), .o(o[3]), .k(k[3]));
  relay #(.rn_t(pk::narrow_t), .rw_t(pk::wide_t)) r0 (.wide_i(a), .o(ro[0]), .k(rk[0]));
  for (genvar j = 0; j < 1; j++) begin : g_rel
    relay #(.rn_t(pk::narrow_t), .rw_t(pk::wide_t)) r1 (.wide_i(a), .o(ro[1]), .k(rk[1]));
  end
  leaf d0 (.wide_i(a[0]), .o(dflt), .k(dk));
endmodule
