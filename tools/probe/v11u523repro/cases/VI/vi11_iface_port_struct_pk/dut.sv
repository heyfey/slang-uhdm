typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface h_if(input s3_t [1:0] hin);
  s3_t [1:0] x;
  assign x = ~hin;
endinterface
module top(input logic [2:0] d, output logic [5:0] o);
  h_if f(.hin({d, d}));
  assign o = f.x;
endmodule
