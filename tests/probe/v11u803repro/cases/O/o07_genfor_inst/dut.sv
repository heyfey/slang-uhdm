`define TG(Q, I) Q``.value[I]
module leaf(input logic [3:0] d, output logic o);
  struct packed { logic [3:0] value; } rq;
  assign rq = d;
  assign o = `TG(rq, 2);
endmodule
module top(output logic [2:0] y);
  for (genvar g = 0; g < 3; g++) begin : gb
    leaf u(.d(4'(g)), .o(y[g]));
  end
endmodule
