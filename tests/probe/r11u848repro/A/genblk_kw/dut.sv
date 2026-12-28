// task 848 grid A: kind genblk, escaped name \int
module top(input logic i, output logic o);
  if (1) begin : \int 
    logic w;
    assign w = i;
  end
  assign o = \int .w;
endmodule
