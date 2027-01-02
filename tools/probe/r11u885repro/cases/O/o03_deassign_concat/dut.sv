module top(input control);
  reg a, b;
  always @(control)
    if (control)
      assign {a, b} = 2'h2;
    else
      deassign {a, b};
endmodule
