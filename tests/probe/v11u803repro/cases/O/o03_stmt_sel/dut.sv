`define TG(Q, I) Q``.value[I]
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  initial rq = 4'h5;
  always_comb begin
    y = `TG(rq, 2);
  end
endmodule
