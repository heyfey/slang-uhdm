package pk;
  typedef struct packed { logic [2:0] id; logic [1:0] resp; } wide_t;
  typedef struct packed { logic [0:0] id; logic [1:0] resp; } narrow_t;
  typedef struct packed { logic [1:0] id; logic [1:0] resp; } mid_t;
  typedef enum logic [2:0] { K0, K1, K2 } kind_e;
  typedef logic [2:0] vec_t;
endpackage
module prep #(parameter type n_t = logic, parameter type w_t = logic, parameter int unsigned N = 2)
  (input w_t [N-1:0] wide_i, input logic sel, output n_t [N-1:0] gen_o, output n_t tern_o, output n_t cat_o,
   output n_t nest_o, output n_t wire_o, output logic [7:0] wid_o);
  for (genvar i = 0; i < N; i++) begin : g_for
    assign gen_o[i] = n_t'(wide_i[i]);
  end
  if (N > 1) begin : g_if
    assign tern_o = sel ? n_t'(wide_i[1]) : n_t'(wide_i[0]);
    assign cat_o = n_t'({wide_i[0][1:0], wide_i[1][0]});
    for (genvar j = 0; j < 1; j++) begin : g_in
      assign nest_o = n_t'(w_t'(wide_i[j]));
    end
  end else begin : g_else
    assign tern_o = n_t'(wide_i[0]);
    assign cat_o = n_t'(wide_i[0]);
    assign nest_o = n_t'(wide_i[0]);
  end
  if (1) begin : g_decl
    wire n_t w = n_t'(wide_i[0]);
    localparam int unsigned LW = $bits(n_t);
    assign wire_o = w;
    assign wid_o = 8'(LW);
  end
endmodule
module top (input logic [9:0] a, input logic sel,
  output pk::narrow_t [1:0] o0, output pk::narrow_t t0, c0, n0, w0,
  output pk::mid_t [1:0] o1, output pk::mid_t t1, c1, n1, w1,
  output pk::narrow_t [1:0] o2, output pk::narrow_t t2, c2, n2, w2,
  output pk::kind_e [1:0] o3, output pk::kind_e t3, c3, n3, w3,
  output pk::vec_t [0:0] o4, output pk::vec_t t4, c4, n4, w4,
  output logic [7:0] wd [5]);
  prep #(.n_t(pk::narrow_t), .w_t(pk::wide_t), .N(2)) u0 (.wide_i(a), .sel(sel), .gen_o(o0), .tern_o(t0), .cat_o(c0), .nest_o(n0), .wire_o(w0), .wid_o(wd[0]));
  prep #(.n_t(pk::mid_t), .w_t(pk::wide_t), .N(2)) u1 (.wide_i(a), .sel(sel), .gen_o(o1), .tern_o(t1), .cat_o(c1), .nest_o(n1), .wire_o(w1), .wid_o(wd[1]));
  prep #(.n_t(pk::narrow_t), .w_t(pk::wide_t), .N(2)) u2 (.wide_i(a), .sel(sel), .gen_o(o2), .tern_o(t2), .cat_o(c2), .nest_o(n2), .wire_o(w2), .wid_o(wd[2]));
  prep #(.n_t(pk::kind_e), .w_t(pk::wide_t), .N(2)) u3 (.wide_i(a), .sel(sel), .gen_o(o3), .tern_o(t3), .cat_o(c3), .nest_o(n3), .wire_o(w3), .wid_o(wd[3]));
  prep #(.n_t(pk::vec_t), .w_t(pk::wide_t), .N(1)) u4 (.wide_i(a[4:0]), .sel(sel), .gen_o(o4), .tern_o(t4), .cat_o(c4), .nest_o(n4), .wire_o(w4), .wid_o(wd[4]));
endmodule
