typedef struct packed { logic [1:0] a; logic b; } s3_t;
module top(input logic [2:0] d, output logic [5:0] o);
  always_comb begin : blk
    s3_t [1:0] t [2];
    t[0][0] = d; t[0][1] = ~d; t[1] = t[0];
    o = t[1];
  end
endmodule
