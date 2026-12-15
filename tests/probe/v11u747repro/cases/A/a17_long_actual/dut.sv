`define TG(Q, I) Q``.value[I]
module top(input logic [1:0] i, output logic y);
  struct packed { logic [3:0] value; } request_queue;
  assign request_queue = 4'h5;
  assign y = `TG(request_queue, i) & 1'b1;
endmodule
