// task 848 grid B: place genfor, name \abc
module top(input logic i, output logic o);
  for (genvar g = 0; g < 2; g++) begin : \abc 
    logic w;
    assign w = i;
  end
  assign o = \abc [1].w;
endmodule
