module sub(input logic [8:0] a, output logic o);
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
  logic [pt.hi:pt.lo] v;
  assign v = a;
  assign o = v[4];
endmodule
module top(output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.a('0), .o(o[i]));
  end
endmodule
