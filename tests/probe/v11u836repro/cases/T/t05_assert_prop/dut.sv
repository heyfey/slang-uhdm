module top(input logic c, a);
  (* k = "v" *) assert property (@(posedge c) a);
endmodule
