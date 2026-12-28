// task 848 grid B: place genfor, name \a.b
module top(input logic i, output logic o);
  for (genvar g = 0; g < 2; g++) begin : \a.b 
    logic w;
    assign w = i;
  end
  assign o = \a.b [1].w;
endmodule
