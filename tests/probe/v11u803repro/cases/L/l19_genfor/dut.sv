`define TG(Q, I) Q``.value[I]
module top(output logic [3:0] y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  for (genvar g = 0; g < 3; g++) begin : gb
    assign y[g] = `TG(rq, g);
  end
  assign y[3] = 1'b0;
endmodule
