package pk;
  parameter P = 3'h0;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
module child #(parameter bit [6:0] RV = '0) (output logic [6:0] o);
  assign o = RV;
endmodule
module dut import pk::*; (output logic [6:0] o);
  child #(.RV(V)) u (.o(o));
endmodule
