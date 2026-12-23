`define TG(Q, I) Q``.value[I]
module top(input logic [1:0] s, output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  always_comb case (s)
    2'd0: y = `TG(rq, 0);
    default: y = `TG(rq, 3);
  endcase
endmodule
