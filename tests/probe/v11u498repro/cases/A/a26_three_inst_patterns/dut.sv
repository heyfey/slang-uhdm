package tp;
  typedef struct packed { logic [7:0] k1; int unsigned k2; } z_t;
  localparam z_t ZA = '{k1: 8'd3, k2: 30};
  localparam z_t ZB = '{k2: 40, k1: 8'd4};
endpackage
module kid #(parameter tp::z_t Q = '{k1: 8'd7, k2: 21}) (output logic [31:0] o);
  assign o = Q.k2;
endmodule
module top(output logic [31:0] a, output logic [31:0] b, output logic [31:0] c);
  kid #(.Q(tp::ZA)) u1(.o(a));
  kid #(.Q(tp::ZB)) u2(.o(b));
  kid u3(.o(c));
endmodule
