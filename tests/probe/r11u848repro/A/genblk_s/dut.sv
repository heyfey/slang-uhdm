// task 848 grid A: kind genblk, escaped name \$10
module top(input logic i, output logic o);
  if (1) begin : \$10 
    logic w;
    assign w = i;
  end
  assign o = \$10 .w;
endmodule
