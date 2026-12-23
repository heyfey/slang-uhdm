module m #(parameter int N = 2) (output logic [7:0] o);
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t;
  d_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
module top (output logic [7:0] o, output logic [7:0] o2, output logic [7:0] o3);
  m #(.N(4)) u (.o(o));
  m #(.N(4)) v (.o(o2));
  m w (.o(o3));
endmodule
