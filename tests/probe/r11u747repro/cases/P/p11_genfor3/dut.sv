`define TG(Q, I) Q``.value[I]
module top(output logic [2:0] y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  for (genvar g = 0; g < 3; g++) begin : gb
    assign y[g] = `TG(rq, g) & 1'b1;
  end
endmodule
