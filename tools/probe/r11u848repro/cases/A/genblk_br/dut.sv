// task 848 grid A: kind genblk, escaped name \a[0]
module top(input logic i, output logic o);
  if (1) begin : \a[0] 
    logic w;
    assign w = i;
  end
  assign o = \a[0] .w;
endmodule
