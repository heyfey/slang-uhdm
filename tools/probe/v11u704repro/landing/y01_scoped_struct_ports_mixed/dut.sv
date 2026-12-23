package p;
  typedef struct packed { logic [7:0] data; logic valid; } kd_t;
  typedef struct packed { kd_t k; logic [1:0] t; } nest_t;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef logic [3:0] v_t;
  typedef kd_t [1:0] pair_t;
  typedef union packed { logic [8:0] raw; kd_t k; } u_t;
endpackage
module sub #(parameter int N = 2)
  (input p::kd_t [N-1:0] d, input p::nest_t [N-1:0] n, input p::e_t [N-1:0] e, input p::v_t [N-1:0] v,
   input p::pair_t pr, input p::u_t [N-1:0] u, input p::kd_t single, input p::kd_t [N-1:0][1:0] two,
   output p::kd_t [N-1:0] od, output logic [N-1:0][7:0] o, inout wire p::kd_t [N-1:0] io,
   input p::kd_t [N-1:0] unread, input p::kd_t [N-1:0] modread);
  logic [7:0] acc;
  assign acc = modread[0].data;
  for (genvar k = 0; k < N; k++) begin : g
    assign o[k] = d[k].data ^ n[k].k.data ^ {6'b0, e[k]} ^ {4'b0, v[k]} ^ pr[k % 2].data ^ u[k].raw[7:0]
                  ^ single.data ^ two[k][0].data ^ io[k].data ^ acc;
    assign od[k] = d[k];
    if (k == 0) begin : first
      logic vv;
      assign vv = d[k].valid & n[k].k.valid;
    end
  end
endmodule
module top (input p::kd_t [1:0] d, input p::nest_t [1:0] n, input p::e_t [1:0] e, input p::v_t [1:0] v,
            input p::pair_t pr, input p::u_t [1:0] u, input p::kd_t single, input p::kd_t [1:0][1:0] two,
            input p::kd_t [2:0] d3, input p::nest_t [2:0] n3, input p::e_t [2:0] e3, input p::v_t [2:0] v3, input p::u_t [2:0] u3, input p::kd_t [2:0][1:0] two3,
            output p::kd_t [1:0] od, output logic [1:0][7:0] o, inout wire p::kd_t [1:0] io,
            output p::kd_t [2:0] od3, output logic [2:0][7:0] o3, inout wire p::kd_t [2:0] io3);
  sub u0 (.d(d), .n(n), .e(e), .v(v), .pr(pr), .u(u), .single(single), .two(two), .od(od), .o(o), .io(io), .unread(d), .modread(d));
  sub #(.N(3)) u1 (.d(d3), .n(n3), .e(e3), .v(v3), .pr(pr), .u(u3), .single(single), .two(two3), .od(od3), .o(o3), .io(io3), .unread(d3), .modread(d3));
endmodule
