package p;
  typedef struct packed { logic [31:0] lo; logic [31:0] hi; } st_t;
  function automatic logic [31:0] f(logic [31:0] state_in);
    logic [31:0] state_out;
    for (int k = 0; k < 8; k++) begin
      state_out[k*4  +: 4] = state_in[k*4  +: 4];
    end
    return state_out;
  endfunction : f
  function automatic logic [31:0] f2(logic [31:0] x, logic [31:0] state_in);
    logic [31:0] state_out;
    for (int k = 0; k < 8; k++) begin
      state_out[k*4  +: 4] = state_in[k*4  +: 4] ^ x[k*4 +: 4];
    end
    return state_out;
  endfunction : f2
endpackage
module mm (input logic [31:0] a, input logic s, output logic [31:0] y);
  logic [2:0][31:0] d;
  p::st_t sv;
  assign d[0] = a;
  assign sv = {a, a};
  assign y = p::f(d[0][31:0]);
endmodule
module top (input logic [31:0] a, input logic s, output logic [31:0] y, output logic [31:0] y2);
  mm u (.a(a), .s(s), .y(y));
  mm u2 (.a(~a), .s(s), .y(y2));
endmodule
