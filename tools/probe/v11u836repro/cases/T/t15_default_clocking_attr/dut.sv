module top(input logic c, a);
  (* k = "v" *) default clocking cb @(posedge c);
    input a;
  endclocking
endmodule
