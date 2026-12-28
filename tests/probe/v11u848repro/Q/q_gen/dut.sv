// v848 grid Q: a generate block named \\g  read through its name
module top(input logic i, output logic o);
  if (1) begin : \\g 
    logic w;
    assign w = i;
  end
  assign o = \\g .w;
endmodule
