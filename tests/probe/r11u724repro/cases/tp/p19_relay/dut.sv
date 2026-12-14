package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  typedef logic [7:0] v_t;
  typedef enum logic [7:0] { A, B } e_t;
endpackage
module sub #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    assign y = T'(a);
  end
endmodule
module mid #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [7:0] y);
  sub #(.T(T)) s0(.a(a), .y(y));
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0, y1, y2);
  import pk::*;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } ls_t;
  mid #(.T(pk::s_t)) u0(.a(a), .y(y0));
endmodule
