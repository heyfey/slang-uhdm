package cfg;
  parameter bit [1:0] SL = 2'd2;
  localparam bit [1:0] LS = 2'd1;
  parameter USZ = 2'd3;
  parameter UNS = 2;
  parameter int unsigned IU = 1;
  typedef struct packed { logic [1:0] k; logic [3:0] d; } rec_t;
  typedef struct packed { logic v; rec_t r; } nrec_t;
  parameter nrec_t T [2] = '{ '{ v: 1'b1, r: '{ k: SL, d: 4'd1 } }, '{ v: 1'b0, r: '{ k: 2'd1, d: 4'd2 } } };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
