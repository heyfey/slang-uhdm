// task 848 grid A: kind genblk, escaped name \a::b
module top(input logic i, output logic o);
  if (1) begin : \a::b 
    logic w;
    assign w = i;
  end
  assign o = \a::b .w;
endmodule
