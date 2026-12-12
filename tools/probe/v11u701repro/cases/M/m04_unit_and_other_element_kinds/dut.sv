typedef logic [3:0] u_t;
typedef bit [3:0] ub_t;
typedef reg [3:0] ur_t;
typedef int ui_t;
typedef enum logic [1:0] {E0, E1, E2} ue_t;
typedef struct packed { logic [1:0] h; logic [1:0] l; } us_t;
package pk;
  typedef logic [3:0] p_t;
  typedef logic [3:0] arr_t [2];
endpackage
module sub (input u_t a, output u_t y);
  u_t t [2];
  ub_t tb [2];
  ur_t tr [2];
  ui_t ti [2];
  ue_t te [2];
  us_t ts [2];
  var u_t tv [2];
  wire u_t tw [2];
  pk::p_t tq [2];
  pk::arr_t ta;
  u_t dyn [];
  u_t que [$];
  u_t init [2] = '{4'h1, 4'h2};
  assign tw[0] = a;
  assign tw[1] = ~a;
  always_comb begin
    t[0] = tw[0];
    t[1] = tw[1];
    tb[0] = t[0];
    tr[0] = t[1];
    ti[0] = int'(t[0]);
    te[0] = ue_t'(t[0][1:0]);
    ts[0] = us_t'(t[1]);
    tv[0] = t[0];
    tq[0] = t[1];
    ta[0] = t[0];
  end
  assign y = t[0] ^ tb[0] ^ tr[0] ^ ti[0][3:0] ^ {2'b0, te[0]} ^ ts[0] ^ tv[0] ^ tq[0] ^ ta[0] ^ init[1];
endmodule
module top (input u_t a, input u_t b, output u_t y, output u_t z);
  sub s0 (.a(a), .y(y));
  if (1) begin : g
    u_t loc [2];
    assign loc[0] = b;
    sub s1 (.a(loc[0]), .y(z));
  end
endmodule
