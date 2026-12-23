package mp;
  typedef struct packed { logic [7:0] k1; int unsigned k2; } z_t;
endpackage
module kid #(parameter mp::z_t Q = '{k1: 8'd7, k2: 21}) (output logic [7:0] o);
  assign o = Q.k1;
endmodule
module top(output logic [7:0] a, output logic [7:0] b);
  localparam mp::z_t QQ = '{k1: 8'd9, k2: 2};
  kid #(.Q(QQ)) u1(.o(a));
  kid u2(.o(b));
endmodule
