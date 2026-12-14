package pa;
  typedef struct packed { logic [1:0] hi; logic [1:0] lo; } s_t;
  typedef union packed { logic [3:0] w; logic [1:0][1:0] h; } u_t;
  typedef enum logic [3:0] { E0, E1, E2 } e_t;
  typedef logic [3:0] v_t;
  typedef v_t av_t;
  typedef s_t as_t;
  typedef struct packed { s_t in; logic [3:0] tail; } nest_t;
endpackage
package pb;
  typedef struct packed { logic [3:0] only; } s_t;
endpackage
module qual (input logic [7:0] a, output logic [3:0] o [10], output logic [7:0] n);
  for (genvar i = 0; i < 3; i++) begin : g3
    assign o[i] = pa::s_t'(a[i +: 4]);
  end
  if (1) begin : g
    assign o[3] = pa::u_t'(a[3:0]);
    assign o[4] = pa::e_t'(a[3:0]);
    assign o[5] = pa::v_t'(a[3:0]);
    assign o[6] = pa::av_t'(a[3:0]);
    assign o[7] = pa::as_t'(a[3:0]);
    assign o[8] = pb::s_t'(a[3:0]);
    assign o[9] = pa::s_t'(pb::s_t'(a[7:4]));
    assign n = pa::nest_t'(a);
  end
endmodule
module bare import pa::*; (input logic [7:0] a, output logic [3:0] o [5], output logic [7:0] n);
  if (1) begin : g
    assign o[0] = s_t'(a[3:0]);
    assign o[1] = e_t'(a[3:0]);
    assign o[2] = av_t'(a[3:0]);
    assign o[3] = s_t'(a[7:4]) ^ s_t'(a[3:0]);
    assign n = nest_t'{in: s_t'(a[3:0]), tail: v_t'(a[7:4])};
    always_comb o[4] = u_t'(a[3:0]);
  end
endmodule
module top (input logic [7:0] a, output logic [3:0] o0 [10], o1 [10], output logic [3:0] p0 [5], output logic [7:0] n0, n1, n2);
  qual q0 (.a(a), .o(o0), .n(n0));
  qual q1 (.a(a), .o(o1), .n(n1));
  bare b0 (.a(a), .o(p0), .n(n2));
endmodule
