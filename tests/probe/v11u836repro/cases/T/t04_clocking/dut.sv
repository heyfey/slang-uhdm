module top(input logic c, a);
  (* k = "v" *) clocking cb @(posedge c);
    input a;
  endclocking
endmodule
