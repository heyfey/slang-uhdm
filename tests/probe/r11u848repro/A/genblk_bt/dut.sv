// task 848 grid A: kind genblk, escaped name \`x
module top(input logic i, output logic o);
  if (1) begin : \`x 
    logic w;
    assign w = i;
  end
  assign o = \`x .w;
endmodule
