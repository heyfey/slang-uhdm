`define TG(Q, I) Q``.value[I]
module top #(parameter P = 1) (input logic [1:0] i, output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  if (P == 1) begin : gi
    assign y = `TG(rq, i) & 1'b1;
  end
endmodule
