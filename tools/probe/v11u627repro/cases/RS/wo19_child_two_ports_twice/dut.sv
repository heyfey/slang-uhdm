typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module leaf #(parameter type T = d_t) (input T [3:0] i, j, output logic o);
  assign o = i[0].a[0] ^ j[1].op[0];
endmodule
module top (input d_t [3:0] a, input d_t [3:0] b, output logic o, p);
  leaf u (.i(a), .j(b), .o(o));
  leaf v (.i(b), .j(a), .o(p));
endmodule
