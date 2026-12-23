package pk;
  typedef struct packed { logic [31:0] SIZE; } cfg_t;
endpackage
module c import pk::*; #(parameter cfg_t P = '{SIZE: 32'd22}) (output logic [3:0] o);
  assign o = P.SIZE[3:0];
endmodule
module dut (output logic [3:0] o1, o2);
  c u1 (.o(o1));
  c #(.P('{SIZE: 32'd9})) u2 (.o(o2));
endmodule
