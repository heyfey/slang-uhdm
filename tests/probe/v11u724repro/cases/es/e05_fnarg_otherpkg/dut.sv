package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  typedef logic [7:0] v_t;
  typedef enum logic [7:0] { A, B } e_t;
endpackage
package q;
  function automatic logic [7:0] f(pk::e_t x); return x; endfunction
endpackage
module sub (input logic [31:0] a, output logic [7:0] y);
  import pk::*;
  for (genvar i = 0; i < 1; i++) begin : g
    assign y = pk::e_t'(a);
  end
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0, y1);
  sub u0(.a(a), .y(y0));
endmodule
