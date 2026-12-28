// task 848 grid B: place genfor, name \9num
module top(input logic i, output logic o);
  for (genvar g = 0; g < 2; g++) begin : \9num 
    logic w;
    assign w = i;
  end
  assign o = \9num [1].w;
endmodule
