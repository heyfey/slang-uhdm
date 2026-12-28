// task 848 grid B: place always, name \a.b
module top(input logic i, output logic o);
  logic \a.b ;
  always @(i) begin
    \a.b = i;
  end
  assign o = \a.b ;
endmodule
