// task 848 grid A: kind genblk, escaped name \abc
module top(input logic i, output logic o);
  if (1) begin : \abc 
    logic w;
    assign w = i;
  end
  assign o = \abc .w;
endmodule
