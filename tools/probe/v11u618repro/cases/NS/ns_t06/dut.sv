module child (output logic [7:0] o);
  typedef struct packed { logic [3:0] a, b; } s_t;
  parameter s_t P = '0;
  assign o = P;
endmodule
module top #(parameter logic [7:0] X = '{0, 1, 0, 1, 0, 1, 0, 1}) (output logic [7:0] o);
  child #(.P(~X)) u(.o(o));
endmodule
