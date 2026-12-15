`define TG(Q, I) Q``.value[I]
module sub(input logic [1:0] i, output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG(rq, i) & 1'b1;
endmodule
module top(input logic [1:0] i, output logic [2:0] y);
  for (genvar g = 0; g < 3; g++) begin : gb
    sub u(.i(i), .y(y[g]));
  end
endmodule
