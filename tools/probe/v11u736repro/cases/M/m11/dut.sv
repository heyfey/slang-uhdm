package cfg;
  parameter bit [1:0] SL = 2'd2;
  localparam bit [1:0] LS = 2'd1;
  parameter USZ = 2'd3;
  parameter UNS = 2;
  parameter int unsigned IU = 1;
  typedef struct packed { logic [1:0] k; logic [3:0] d; } rec_t;
  typedef struct packed { logic v; rec_t r; } nrec_t;
  parameter rec_t T [2] = '{ '{ k: SL, d: 4'd1 }, '{ k: 2'd1, d: 4'd2 } };
endpackage
module sub import cfg::*; #(parameter rec_t X [2] = T) (output logic [5:0] o);
  assign o = X[1];
endmodule
module top(output logic [5:0] o, output logic [5:0] o2);
  sub u(.o(o));
  sub #(.X('{ '{ k: 2'd3, d: 4'd3 }, '{ k: 2'd2, d: 4'd2 } })) u2(.o(o2));
endmodule
