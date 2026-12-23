package zp;
  typedef struct packed { logic [7:0] k1; int unsigned k2; } z_t;
endpackage
module kid #(parameter zp::z_t Q = '{k1: 8'd7, k2: 21}) (output logic [31:0] o);
  assign o = Q.k2;
endmodule
module top(output logic [31:0] a, output logic [31:0] b);
  kid u1(.o(a));
  kid #(.Q('0)) u2(.o(b));
endmodule
