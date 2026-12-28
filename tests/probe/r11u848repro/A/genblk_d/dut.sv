// task 848 grid A: kind genblk, escaped name \9num
module top(input logic i, output logic o);
  if (1) begin : \9num 
    logic w;
    assign w = i;
  end
  assign o = \9num .w;
endmodule
