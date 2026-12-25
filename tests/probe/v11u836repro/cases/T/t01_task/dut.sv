module top(input logic a);
  (* k = "v" *) task automatic t(input logic x);
    $display(x);
  endtask
  initial t(a);
endmodule
